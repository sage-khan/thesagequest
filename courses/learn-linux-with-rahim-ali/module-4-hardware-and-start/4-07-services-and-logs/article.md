# Status First, Then the Log

*An article to go with lesson 4.7 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

When Rahim had shown how Linux starts, he went on to the program that runs everything after the start. This lesson is about that program, systemd, and the two things you do with it most. You ask what a service is doing, and you read what it wrote down. Most problems on a Linux server are solved in that order.

## The Program That Runs the Rest

In his notes systemd sits on top of init. In fact it takes init's place. Lesson 4.3 showed that process 1 is systemd and that `/sbin/init` is only a link to it. The systemd manual says that as PID 1 "it acts as init system that brings up and maintains userspace services" (systemd, systemd(1)) [1]. The film's slide says it starts everything else, and the word userspace in that sentence is the limit. Kernel threads come from the kernel, and lesson 4.6 showed them all hanging under process 2.

systemd reads small text files called units, and `systemctl` is how we talk to it. A unit is more than a service. The manual describes "units" of "11 different types" [1], and the unit manual lists services, sockets, devices, mount points, timers and more (systemd, systemd.unit(5)) [2].

```
systemctl list-units --no-pager --no-legend | awk '{print $1}' | sed 's/.*\.//' | sort | uniq -c | sort -rn
```

On our lab machine that counted 63 services, 34 mounts, 33 devices, 28 targets, 24 sockets and 16 timers, with a few slices and paths after them. Services are only one kind.

## One Service, Read Closely

His example was a service anyway, so we took one that runs on every Ubuntu machine, cron.

```
systemctl status cron
systemctl is-active cron
systemctl is-enabled cron
```

The status gives a lot in a few lines. The Loaded line says where the unit file is and whether it is enabled, which means it starts at boot. The Active line says whether it runs now, and since when. Further down comes the main PID, the process behind the service, and at the bottom its last lines of log.

For a short answer, ask one question at a time. `is-active` and `is-enabled` are two separate questions, running now and starting at boot, and the answer to one tells you nothing about the other.

A service that waits in the background is called a daemon. Many daemon names end in d, like `sshd`. His notes said almost all of them do, and cron is the counterexample sitting right in front of us. Its program is `/usr/sbin/cron`.

## What Runs and What Starts

```
systemctl list-units --type=service --state=running
systemctl list-unit-files --type=service --state=enabled
```

The first list is what runs right now, and cron is in it. The second is what is set to start at boot. Rahim filtered such lists with grep, which works, though `systemctl` can filter them itself with `--type` and `--state`. On the lab machine the count came to 56 services.

In class he checked the SSH server the same way. On a fresh Ubuntu desktop there is none, and `systemctl status ssh` answers that the unit could not be found. The server comes with the openssh-server package, which we install in part 5.

## Stop, Start, Enable

Changing a service needs sudo.

| You type | What happens |
|---|---|
| `sudo systemctl stop cron` | stops it now |
| `sudo systemctl start cron` | starts it now |
| `sudo systemctl restart cron` | stop, then start |
| `sudo systemctl enable cron` | start it at every boot |
| `sudo systemctl disable cron` | no longer at boot |

We stopped cron on the lab machine, checked that it was inactive, and started it again. `start` and `enable` are easily confused, and the manual keeps them apart. `start` will "start (activate) one or more units", while `enable` will "create a set of symlinks, as encoded in the [Install] sections of the indicated unit files" (systemd, systemctl(1)) [3]. One is for now, the other for every boot after.

```
systemctl cat cron
```

`systemctl cat` shows the unit file behind the service. For cron on our lab machine, `ExecStart=/usr/sbin/cron -f -P $EXTRA_OPTS` is the program it runs, and `Restart=on-failure` brings it back if it crashes. At the bottom, `WantedBy=multi-user.target` is what enable uses. It hooks the service into the target for the normal start of the system.

## Reading the Journal

systemd keeps a journal, and `journalctl` reads it.

```
journalctl -u cron -n 10
journalctl -b -p err
```

`-u` gives the log of one unit, and our stop and start were there. `-b` limits it to this boot and `-p err` to errors. Our user is in the adm group, so it may read all of it. The journalctl manual says that members of the groups systemd-journal, adm and wheel "can read all journal files" (systemd, journalctl(1)) [4].

On Ubuntu the text logs still exist as well, written by rsyslog, which its manual calls the "reliable and extended syslogd" (rsyslog, rsyslogd(8)) [5].

```
ls /var/log
tail -f /var/log/syslog
```

`auth.log` holds logins and sudo, `kern.log` the kernel, and `syslog` nearly everything. `tail` shows the end of a file, and `-f` follows it as it grows. Ctrl+C leaves. The same start of cron that the journal showed appeared in syslog as plain text.

His notes also name `/var/log/messages`. That file belongs to Red Hat systems, and Ubuntu has none. On Ubuntu look in `syslog`, or ask the journal.

## Services That Should Not Be There

Services are how a machine starts its work at every boot, which makes them just as useful to someone who broke in and wants to come back. MITRE ATT&CK lists it as technique T1543.002. "Adversaries may create or modify systemd services to repeatedly execute malicious payloads as part of persistence" (MITRE ATT&CK, T1543.002, last modified 12 May 2026) [6]. The same page notes that they also change existing services, the command a unit runs or the user it runs as [6].

```
systemctl list-unit-files --state=enabled
ls -lt /etc/systemd/system/ | head
```

The first line lists everything that starts. The second sorts the local unit files by time, newest first. A unit file newer than the installation, with a name nobody on the team recognises, deserves a closer look, and so does an old unit whose ExecStart changed last week.

## Exercises

Allow twenty minutes.

1. Read `systemctl status cron` and find its main PID.
2. Ask `is-active` and `is-enabled` for three services of your choice.
3. Stop cron with sudo, check it, then start it again.
4. Show the last ten lines of its log with `journalctl -u cron`.
5. Follow `/var/log/syslog` with `tail -f` and leave with Ctrl+C.
6. List the enabled unit files and pick one you do not recognise. Read it with `systemctl cat`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You started a service with `systemctl start`. Will it run after the next restart?
   <details><summary>Answer</summary>Only if it is enabled. start is for now, enable is for every boot.</details>
2. Where would you look for sudo attempts on Ubuntu?
   <details><summary>Answer</summary>In /var/log/auth.log, or the journal. Ubuntu has no messages file.</details>
3. Does the name of every daemon end in d?
   <details><summary>Answer</summary>No. Many do, like sshd, and cron is a common one that does not.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Status first, then the log. In the next lesson we set the clock right and keep old logs from filling the disk.

## References

1. systemd, "systemd(1): systemd system and service manager," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/systemd.1.html. Accessed 21 December 2026.
2. systemd, "systemd.unit(5): Unit configuration," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/systemd.unit.5.html. Accessed 21 December 2026.
3. systemd, "systemctl(1): Control the systemd system and service manager," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/systemctl.1.html. Accessed 21 December 2026.
4. systemd, "journalctl(1): Print log entries from the systemd journal," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/journalctl.1.html. Accessed 21 December 2026.
5. rsyslog, "rsyslogd(8): reliable and extended syslogd," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/rsyslogd.8.html. Accessed 21 December 2026.
6. MITRE ATT&CK, "Create or Modify System Process: Systemd Service, T1543.002," version 1.6, https://attack.mitre.org/techniques/T1543/002/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
