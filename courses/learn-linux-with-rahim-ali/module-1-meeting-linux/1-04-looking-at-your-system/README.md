# 1.4 Looking at your own system

*Ten small commands that tell you where you are, who you are and what your machine is doing*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 1](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## What draws the screen

Before we look inside, one word about what you see. Windows on a Linux desktop are drawn by a display server. For many years that was the X server, called Xorg. It works as a client and a server, an idea from the Unix days, when the screen and the computer could stand in different rooms. Its successor is called Wayland. Ask the machine which one it runs.

![This desktop runs on Wayland, the newer way of drawing windows. Older systems used the X server, Xorg.](images/sys-01-session.png)

*This desktop runs on Wayland, the newer way of drawing windows. Older systems used the X server, Xorg.*

Wayland. For the commands in this course, it makes no difference.

## How busy is the machine

Now the first question. How long has this machine been running, and how busy is it? Type uptime.

![The time, how long the machine has run, and how many users are logged in. The load average is three numbers.](images/sys-02-uptime.png)

*The time, how long the machine has run, and how many users are logged in. The load average is three numbers.*

The time now, how long the machine has been up, and how many users are logged in. And then three numbers, the load average. Learn to read them once, and you will read them for the rest of your life. The first number covers the last minute. The second covers five minutes, and the third, fifteen minutes.

**Reading the load average**

|   | It tells you |
|---|---|
| 2.18 | how busy the machine was over the last minute |
| 2.10 | over the last 5 minutes |
| 2.01 | over the last 15 minutes |
| first above last | the load is going up. First below last, it is going down |

Rahim put it simply. If the first number is smaller than the last, the load is going down. If it is bigger, the load is going up. How much is a lot? That depends on the number of processor cores. Type n proc.

![Six processor cores. A load of about 2 leaves most of them free. A load above 6 means work is waiting.](images/sys-03-nproc.png)

*Six processor cores. A load of about 2 leaves most of them free. A load above 6 means work is waiting.*

Six. A load of about two leaves most of them free. A load above six means that work is waiting.

## Where am I, who am I

The most common problem in a terminal is not knowing where you are. pwd tells you, print working directory.

![pwd prints the folder you stand in. whoami gives the name you work under. hostname tells you the name of the machine.](images/sys-04-where-who.png)

*pwd prints the folder you stand in. whoami gives the name you work under. hostname tells you the name of the machine.*

Slash home slash student. Every user has a home folder like this. whoami gives the name you work under. And hostname gives the name of the machine. You see both in the prompt already, but some shells do not show them, and scripts need them as plain answers. One more, which you will use again and again. uname -a.

![uname -a shows everything at once. Kernel, machine name, version, date of the build, processor. uname -r gives only the version of the kernel, 7.0. uname -v tells which build Ubuntu made, and when.](images/sys-06-uname-rv.png)

*uname -a shows everything at once. Kernel, machine name, version, date of the build, processor. uname -r gives only the version of the kernel, 7.0. uname -v tells which build Ubuntu made, and when.*

Kernel, machine name, version, the date of the build and the processor, all in one line. When you only need the version, uname -r. Seven point zero. And uname minus v shows the build that Ubuntu made, and when it was made. Which distribution are we on? l s b underscore release -a.

![The distribution and its version. The code name, resolute. You met it in the lines of apt update.](images/sys-07-lsb.png)

*The distribution and its version. The code name, resolute. You met it in the lines of apt update.*

This is Ubuntu 26.04. And the last line is the code name, resolute. You met that word in the lines of apt update. Now you know where it comes from.

## Memory and disks

How much memory is there? Type free.

![free on its own counts memory in kibibytes. Hard to read. With free -h you get the same in units a human reads. 5.3 GiB in all, 4.1 available.](images/sys-09-free-h.png)

*free on its own counts memory in kibibytes. Hard to read. With free -h you get the same in units a human reads. 5.3 GiB in all, 4.1 available.*

Long numbers, counted in kibibytes. Add -h, for human-readable. Five point three in all, and four point one available. Much better. A short rule on the way. One dash goes before a single letter, two dashes before a whole word. Minus h and minus minus human mean the same.

**One dash or two**

| You type | Why |
|---|---|
| free -h | one dash before a single letter |
| free --human | two dashes before a whole word |
| df -h | the same letter means the same here: human-readable |

For the disks, use d f, with the same -h.

![The main part of the disk, 58 GB, mounted on /, the top of the whole tree. A second part of the same disk, mounted at /boot/efi inside that tree. It is not a shortcut, as the whole partition sits there.](images/sys-10-df-h.png)

*The main part of the disk, 58 GB, mounted on /, the top of the whole tree. A second part of the same disk, mounted at /boot/efi inside that tree. It is not a shortcut, as the whole partition sits there.*

Look at the last column, mounted on. The main part of the disk sits at slash, the top of the whole tree. A second part of the same disk sits at slash boot slash e f i, inside that tree. It is not a shortcut. The whole partition is there. Even a drive on the network can be mounted into a folder like this.

## Three habits

Three habits make you fast. The first is Ctrl and C. Start something long, like sleep one hundred.

![Ctrl+C stops what runs in front of you. ^C is how the terminal shows it.](images/sys-11-ctrl-c.png)

*Ctrl+C stops what runs in front of you. ^C is how the terminal shows it.*

Press Ctrl and C, and it stops. Whatever runs in front of you, Ctrl C interrupts it. The second is the Tab key. Type the first letters of a command.

![Type the first letters.](images/sys-12a-tab-before.png)

*Type the first letters.*

Press Tab, and the shell writes the rest. When you see an administrator type very fast, half of it is the Tab key.

![Press Tab, and the shell writes the rest.](images/sys-12b-tab-after.png)

*Press Tab, and the shell writes the rest.*

The third is history. It lists every command you typed, with a number in front.

![history lists what you typed, with a number in front. Number 3 was uptime.](images/sys-13-history.png)

*history lists what you typed, with a number in front. Number 3 was uptime.*

Number three was uptime. An exclamation mark and the number runs it again, with no space between them.

![!3 runs number 3 again. The shell shows the command first, then its answer.](images/sys-14-bang.png)

*!3 runs number 3 again. The shell shows the command first, then its answer.*

## The manual

And when you forget what a command does, you do not need a search engine. Type man, and the name of the command. man uname.

![man uname opens the manual. First the name and what it does. Then every option, short and long. Arrows to read on, q to leave.](images/sys-15-man.png)

*man uname opens the manual. First the name and what it does. Then every option, short and long. Arrows to read on, q to leave.*

The name and what it does. Then every option, the short form with one dash and the long form with two. Use the arrow keys to read on, and q to leave. Every manual page has the same shape, so once you can read one, you can read them all. Here are all the questions from this lesson in one place.

**Ten questions for your machine**

| You type | It answers |
|---|---|
| uptime | how long it runs, and how busy it is |
| nproc | how many processor cores |
| pwd, whoami, hostname | where you are, who you are, the machine's name |
| uname -a | the kernel, in full |
| lsb_release -a | the distribution, its version and code name |
| free -h, df -h | memory, and space on the disks |
| history, man | what you typed, and the manual of a command |

## Recording the machine

The same commands serve an investigator, who has to prove later which machine they looked at.

> **An examiner writes down the hardware before touching anything else**  
> Memory, disks, and the make and serial number of the machine. sudo dmidecode -t system reads them from the firmware, so the notes prove which machine was examined.

When you are lost, ask the machine, and read the manual. In the next lesson we walk through the folders of Linux.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Run uptime and nproc. Is your machine busy?
2. Find your kernel version and the code name of your distribution.
3. How much memory is available, and how full is the part mounted on /?
4. Start sleep 100 and stop it with Ctrl+C.
5. Run a command again from history, with ! and its number.

## Check yourself

1. uptime shows "load average: 0.50, 1.20, 2.40". What happens?

   - the load is going up
   - the load is going down
   - the machine is broken
   - three users are logged in

   <details><summary>Answer</summary>the load is going down. The first number is the last minute, the last is the last 15 minutes. The recent load is lower.</details>

2. Which command shows free space on the disks?

   - free -h
   - df -h
   - uname -a
   - pwd

   <details><summary>Answer</summary>df -h. free shows memory. df shows the disks, by the folder where each is mounted.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man uptime (load averages for the past 1, 5 and 15 minutes)
- man uname, man free, man df, man lsb_release, man bash (history, !n)
- man man

---

Previous: [1.3 Root, sudo and packages](../../module-1-meeting-linux/1-03-root-sudo-packages/) · Next: [1.5 The tree of folders](../../module-1-meeting-linux/1-05-the-tree-of-folders/)
