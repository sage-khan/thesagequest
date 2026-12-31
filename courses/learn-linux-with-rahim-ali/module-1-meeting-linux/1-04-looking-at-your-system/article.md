# When You Are Lost, Ask the Machine

*An article to go with lesson 1.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Most of the panic in a terminal comes from not knowing where you are, who you are, or what the machine is doing. Rahim's answer was a handful of short commands, each a question with a one-line reply. Learn them in the first week and you will type them for the rest of your career.

## Who Draws the Screen?

One word first about what you see. The windows on a Linux desktop are drawn by a display server. For many years that was the X server, Xorg, built as a server that hands input events to its client programs (Wayland project, wayland.freedesktop.org) [1]. Its successor is Wayland, which its own FAQ describes as "a protocol between a compositor and its clients" [2].

Our lab desktop runs Wayland. For the commands in this course it makes no difference which one yours uses.

## How Busy Is It?

```
uptime
nproc
```

`uptime` prints the time, how long the machine has been up, how many users are logged in, and then three numbers called the load average. Its manual says they cover "the past 1, 5, and 15 minutes" (procps-ng, manpages.ubuntu.com) [3]. Rahim told his class two, five and fifteen, and the manual corrects the first number to one.

His way of reading them was simple and it works. If the first number is smaller than the last, the load is going down. If it is bigger, the load is going up.

How much load is a lot? That depends on the number of processor cores, and `nproc` gives it. The manual is clear that load averages "are not normalized for the number of CPUs", so a load of 1 keeps a single-core machine busy all the time but leaves a four-core one "idle 75% of the time" [3]. Our lab machine has six cores, so a load of about two leaves most of them free, and a load above six means work is queueing.

## Where Am I, Who Am I?

```
pwd
whoami
hostname
uname -a
uname -r
lsb_release -a
```

`pwd` prints the folder you stand in, `/home/student` on our machine. `whoami` gives the name you work under, and `hostname` the name of the machine. Your prompt often shows both already, but scripts need them as plain answers.

`uname -a` prints the kernel, the machine name, the version, the date of the build and the processor in one line. `uname -r` gives only the kernel release, 7.0 on our machine, and `uname -v` the build Ubuntu made and when it was made. `lsb_release -a` names the distribution, Ubuntu 26.04, and on its last line the code name, resolute. You met that word in the output of `apt update` in lesson 1.3. Now you know where it comes from.

## Memory and Disks

`free` on its own counts memory in kibibytes, long numbers nobody reads comfortably. Add `-h` and you get units a human reads, 5.3 GiB in all and 4.1 available on our machine. The column to trust is the one the manual defines as an "estimation of how much memory is available for starting new applications, without swapping" (procps-ng, manpages.ubuntu.com) [4]. Lesson 0.11 explained why the free column looks so alarmingly small.

A short rule on the way. One dash goes before a single letter, and two dashes before a whole word, so `free -h` and `free --human` mean the same.

For the disks the command is `df -h`. Read its last column, mounted on. The main part of our disk sits at `/`, the top of the whole tree. A second partition of the same disk sits at `/boot/efi`, inside that tree. It is no shortcut. The whole partition is hung into that folder, and even a drive on the network can be mounted the same way.

## Three Habits

Three habits make you quick.

1. Ctrl+C stops whatever runs in front of you. Start `sleep 100`, press Ctrl+C, and it ends. The terminal shows it as `^C`.
2. Tab completes. Type the first letters of a command and press Tab, and the shell writes the rest. When you see an administrator type very fast, half of it is the Tab key.
3. `history` lists what you typed, with a number in front. An exclamation mark and the number, with no space, runs that line again. The bash manual defines `!n` as "refer to history list entry n" (GNU Project, bash(1)) [5].

## Read the Manual

When you forget what a command does, you do not need a search engine. `man uname` opens its manual page. First the name and what it does, then every option in its short form with one dash and its long form with two. The arrow keys read on, and q leaves. Every manual page has the same shape, so once you can read one, you can read them all.

That shape is not an accident. `man` itself has a manual, and it lists the conventional section names a page is built from, NAME and SYNOPSIS among them (man-db, man(1)) [6].

## Write Down the Machine

The same questions serve an investigator, with one more added. Before touching anything, an examiner records the hardware, so the notes can later prove which machine was examined. NIST's forensic guide asks the analyst to document "the hard drive model and serial number" along with the imaging details (Kent et al. 2006) [7].

```
sudo dmidecode -t system
```

`dmidecode` reads the firmware's own table, which its manual says holds "a description of the system's hardware components, as well as other useful pieces of information such as serial numbers and BIOS revision" (dmidecode project, manpages.ubuntu.com) [8]. The same manual adds a caveat that belongs in the case notes too. Because the values are read from that table without probing the hardware itself, the information is "possibly unreliable" [8]. Record what it says, and say where it came from.

## Exercises

Allow fifteen minutes.

1. Run `uptime` and `nproc`. Is your machine busy?
2. Find your kernel version with `uname -r` and the code name of your distribution with `lsb_release -a`.
3. Check how much memory is available with `free -h`, and how full the partition mounted on `/` is with `df -h`.
4. Start `sleep 100` and stop it with Ctrl+C.
5. Run `history`, pick a number, and run that command again with `!` and the number.
6. Run `sudo dmidecode -t system` and copy the manufacturer and product name into a note.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. `uptime` shows a load average of 0.50, 1.20, 2.40. What is happening?
   <details><summary>Answer</summary>The load is going down. The first number covers the last minute and is the smallest.</details>
2. Which command shows the free space on the disks, `free -h` or `df -h`?
   <details><summary>Answer</summary>`df -h`. `free` shows memory.</details>
3. Why does an examiner run `dmidecode` before anything else?
   <details><summary>Answer</summary>To record which machine this is, with its maker and serial number, so the notes can prove it later. The value comes from the firmware, so the note says so.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. When you are lost, ask the machine, and read the manual. In the next lesson we walk through the folders of Linux.

## References

1. Wayland project, "Wayland architecture," https://wayland.freedesktop.org/architecture.html. Accessed 21 December 2026.
2. Wayland project, "Wayland FAQ," https://wayland.freedesktop.org/faq.html. Accessed 21 December 2026.
3. procps-ng, "uptime(1): tell how long the system has been running," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/noble/man1/uptime.1.html. Accessed 21 December 2026.
4. procps-ng, "free(1): display amount of free and used memory in the system," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/noble/man1/free.1.html. Accessed 21 December 2026.
5. GNU Project, "bash(1): GNU Bourne-Again SHell," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man1/bash.1.html. Accessed 22 December 2026.
6. man-db, "man(1): an interface to the system reference manuals," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
7. Kent, K., Chevalier, S., Grance, T. and Dang, H., August 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST Special Publication 800-86, section 4.2.1, https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-86.pdf. Accessed 22 December 2026.
8. dmidecode project, "dmidecode(8): DMI table decoder," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man8/dmidecode.8.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
