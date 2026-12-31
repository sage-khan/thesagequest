# From the First Look to a Clean Machine

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). Goes with lessons [10.1](../10-01-where-to-start/), [10.2](../10-02-what-disappears-first/), [10.3](../10-03-a-forensic-copy/), [10.4](../10-04-first-steps-of-malware-analysis/) and [10.5](../10-05-getting-back-to-normal/).

The second block of Rahim's programme was about the investigation itself, that is where it starts, how evidence is taken without
spoiling it, how a suspicious program is looked at, and how a system is brought back. Lessons 10.1 to 10.5 follow those
sessions. This reading collects all their points, and adds the ones the videos leave out for time.

## Scope, Impact, Root Cause, Attribution

Four questions shape an investigation. The scope asks how far the incident reaches, meaning which machines, which
accounts, which data and over what period. The impact asks what it cost or may cost, in money, in data, in work stopped and in trust. The root
cause is rarely one thing; it is a chain, for instance an unpatched web form, then a shell on the server, then a password
reused on the database. Every link is a place where the chain could have been broken, and the report should name each one.

Attribution asks who did it. It is the question management likes most and the one the evidence supports least. Addresses can
be rented, tools are shared and sold, and attackers copy each other's habits on purpose. An investigator can say that an
attack matches the known methods of a group; saying who sat at the keyboard usually needs evidence from outside the network,
and is a matter for the police, not for the incident report.

## What Disappears First

Evidence does not last equally long. RFC 3227, the guideline for evidence collection, says to collect from the most volatile
to the least, starting with the processor's registers and cache, then the routing table, the ARP cache, the process table and memory, then
temporary file systems, then the disk, then remote logs and monitoring data, then the physical layout of the network, and
last backups and archives. In practice, for a running Linux machine, that means memory and the live state (processes, network
connections, logged-in users, open files) before the disk, and the disk before the backups.

## Seizing a Machine

For a running machine the order is roughly this:

- photograph the screen and write down what is on it, with the time;
- do not start or close programs, and do not browse the files out of curiosity;
- collect the live state and memory with your own trusted tools from your own media, writing the output to that media, not to
  the suspect disk;
- decide with the coordinator whether to shut down; on most systems pulling the power keeps the disk as it was, while a clean
  shutdown runs scripts that change it, but servers and encrypted disks may call for a different choice;
- label every item, note its serial number and start the chain of custody.

A machine that is already off stays off. Switching it on to "have a quick look" writes to the disk and can trigger whatever the
attacker left behind.

A practical kit is a USB stick with two partitions, one read-only partition with static tools (programs that bring their own
libraries, so that the suspect system's libraries are never trusted) and one empty partition for the output. A second machine
reachable over the network is the other common target for output (lesson 5.7 shows the copy).

## Copies and Images

A copy of files is not an image. A logical copy takes the files a file system shows, and loses deleted files, slack space and
everything outside the file system. A forensic image takes every sector of the device, used or not, so that deleted data and
hidden areas come along. A logical image sits between the two, an image of one partition or volume.

Images are stored in a few formats. Raw, made by `dd` or `dcfldd`, is a plain byte-for-byte file that every tool can read. E01,
the Expert Witness format, compresses the data and stores the case details and hashes inside the file. AFF, the Advanced
Forensic Format, is an open format with the same aims. On Linux, `ewfacquire` writes E01, Guymager is a graphical imager
that writes raw and E01, and `ddrescue` is the tool for a failing drive, since it copies the good areas first and comes back to
the bad sectors later, keeping a map of what it could not read.

Every image gets a quality check. Hash the source and the image and compare them, keep the imaging tool's log, note any read
errors, and hash the image again whenever it is copied or used. Each image is recorded with its case number, the examiner,
the evidence number and a short description (lesson 10.3 shows these fields).

A hardware write blocker sits between the disk and the examining computer and lets read commands through while refusing writes.
On Linux the software equivalent is to set the block device read-only with `blockdev --setro` and mount any file system with
`-o ro,noload` (the `noload` stops ext4 from replaying its journal, which would write to the disk). Software blocking depends on
getting every step right, which is why a hardware blocker is preferred for anything that may go to court.

## The Chain of Custody

From the moment of seizure, every item has a form that records who took it, when and where, and every later hand-over with the
date, the time, the person and the reason. A gap in that record is the first thing the other side's lawyer looks for. Your own
notes are part of the evidence too, so write them as you work, with times, and never tidy them up afterwards.

## A First Look at Malware

Malware comes in families with different habits. A virus attaches itself to other files and spreads when they are run. A worm
spreads on its own across the network. A trojan pretends to be something useful. Ransomware encrypts files and asks for money.
A rootkit hides other malware, its files and its processes, often from inside the kernel. Spyware watches and reports what the
user does, and a keylogger is a spyware for keystrokes. Many real samples are several of these at once.

Analysis starts static, without running the sample. Take its hashes and look them up, check the file type with `file` (a
`.pdf` that is really an ELF program says a lot), read its printable text with `strings` for addresses, commands and messages,
and look at its headers for the libraries and functions it uses. Dynamic analysis runs the sample in a sandbox, an isolated
virtual machine with no route to the real network, snapshots before and after, and tools that record which files it writes,
which processes it starts and where it tries to connect. Lenny Zeltser describes the work as four stages that need more skill as
they go, from fully automated analysis to the static properties, then to watching the behaviour by hand, and only then to
reversing the code.

Never handle a sample on your own computer, never on a machine with your files, and never with a double-click. Files carved out
of an image or saved from a capture may be the malware itself, which is why lesson 10.4 mounts evidence with `noexec` and keeps
samples in password-protected archives.

On a Linux machine, the signs that lessons 10.4 and 10.9 look for include a process whose parent makes no sense (a shell started
by a web server), a running process whose program file has been deleted (`/proc/PID/exe` points to a name ending in
`(deleted)`), new services, timers and cron entries, new keys in `authorized_keys`, and kernel modules that were not there before.

## Getting Back to Normal

When the case closes, make a list of every item of evidence, where it is kept and for how long, and who may release it.

Media that is going back into use has to be cleaned first. NIST SP 800-88 names three levels. Clear overwrites the data with the
normal write commands of the device, so that ordinary tools cannot get it back. Purge uses methods that defeat laboratory
recovery, such as the drive's own sanitize command or a cryptographic erase that destroys the key of a self-encrypting disk.
Destroy means shredding, disintegrating or melting. The old Department of Defense rule of three overwriting passes, and tools
such as Eraser that offer it, belong to the age of magnetic disks; one full pass is enough to clear a modern hard disk, and for
an SSD overwriting is not reliable at all, because the drive writes the new data somewhere else and keeps the old blocks until it
recycles them. For SSDs use the drive's sanitize or secure-erase command, or encryption from the start.

Systems come back from a backup that was taken before the attack and checked to be clean, not from the most recent backup by
default, since that one may already hold the attacker's changes. Snapshots of virtual machines and of file systems that
support them, such as ZFS and Btrfs, make the roll-back after ransomware a matter of minutes, provided the attacker could not
reach the snapshots. Before the restored system goes back online, the cause found in the investigation is fixed, or the same
door will open again.

## Sources

- RFC 3227, Guidelines for Evidence Collection and Archiving, February 2002.
- NIST SP 800-86, Guide to Integrating Forensic Techniques into Incident Response, August 2006.
- NIST SP 800-88, Guidelines for Media Sanitization.
- GNU ddrescue manual; libewf `ewfacquire` manual page; Guymager documentation.
- Lenny Zeltser, "Mastering 4 Stages of Malware Analysis," https://zeltser.com/mastering-4-stages-of-malware-analysis/. Accessed 31 December 2026.
