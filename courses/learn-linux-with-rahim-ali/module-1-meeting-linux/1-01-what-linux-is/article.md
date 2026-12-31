# Just a Hobby, Won't Be Big

*An article to go with lesson 1.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Part 1 begins where Rahim began his first class with us, before a single command. Every program starts as source code, text that a person writes. The question that shaped the last fifty years of computing is a simple one. Who may read that text?

## Two Camps

One camp says the source code belongs to the company that wrote it. You get the program, and the recipe stays locked in the kitchen. The other camp says anyone should be able to read the code, change it and pass it on. That second idea is open source.

The usual worry, as Rahim put it, is money. If I give my code away, how do I earn a living? His answer was that open code can still be sold, supported and built into products, and that Linux is the proof. The rest of this lesson is the story behind that claim.

## Fifty Years in Four Steps

1. 1969: Unix is born at Bell Labs.
2. 1983: the GNU project sets out to write a free Unix-like system.
3. 1991: a student in Helsinki posts a free kernel for 386 PCs.
4. Today: the GNU tools and the Linux kernel run together as one system.

The first date comes from one of the two men who built Unix. Dennis Ritchie wrote that "Unix was born in 1969 not 1974", the year of its first publication, in an unsettled period when the Labs were pulling out of an earlier project called Multics (Ritchie 1979) [1]. Computers then filled rooms, and people reached them through teletypes. You typed on a keyboard and the answer came back printed on a roll of paper. Ritchie's paper recalls that his group won one of its first groups of users partly because "we supported Teletype's model 37 terminals" [1].

Remember that machine, because Linux never forgot it. The kernel's own documentation still calls its terminal layer the "Teletypewriter (TTY) layer" (Linux kernel documentation, docs.kernel.org) [2].

On 27 September 1983, Richard Stallman announced on Usenet that he would "write a complete Unix-compatible software system called GNU (for Gnu's Not Unix), and give it away free" (GNU Project, gnu.org) [3]. By its own account GNU wrote a C compiler, an editor, the Bourne Again Shell and much more on the way to a complete system [6]. One piece was still missing, the kernel.

## A Post on a Newsgroup

In August 1991 a Finnish student wrote to the newsgroup comp.os.minix. "I'm doing a (free) operating system (just a hobby, won't be big and professional like gnu) for 386(486) AT clones" (Torvalds, comp.os.minix, 25 August 1991) [4]. The University of Helsinki recalls that Linus Torvalds, "then 21 years old, was studying computer science at the university" (Ihalainen, helsinki.fi, October 2021) [5].

He was wrong about one thing only. It did become big and professional. Thousands of people have worked on it since, and the GNU tools and his kernel fitted together so well that most people now call the whole of it Linux.

## The Heart of the System

The word kernel will come back in almost every lesson, so it is worth a picture. Think of four layers.

| Layer | What it does |
|---|---|
| your programs | the browser, the editor, the commands you type |
| shell and desktop | take what you type or click and ask the kernel for it |
| kernel | runs every process, hands out memory, speaks to the hardware |
| hardware | processor, memory, disk, network card |

When you start a program, the kernel makes a process for it, gives it memory and talks to the disk and the network on its behalf. Everything above it asks the kernel to do the real work.

Strictly speaking, Linux is only this kernel. The GNU Project, which has every reason to insist on the point, puts it this way. "Linux is the kernel: the program in the system that allocates the machine's resources to the other programs that you run" (GNU Project, gnu.org) [6]. A distribution such as Ubuntu, Debian or Fedora is the kernel plus everything around it, with its own choice of tools, installer and updates.

## Who May Change It

The licence is what kept that student's hobby open for thirty-five years. The kernel's licensing rules state that it "is provided under the terms of the GNU General Public License version 2 only (GPL-2.0)" (Linux kernel documentation, kernel.org) [7]. Whoever passes on a changed kernel must pass on the changed source too.

It runs far beyond desktops. Google's documentation says the Android kernel "is based on an upstream Linux Long Term Supported (LTS) kernel" (Google, source.android.com) [8], so the phone in your pocket most likely has a Linux kernel inside it.

## Ask Your Own Machine

Now open a terminal and ask the machine directly.

```
uname -s
uname -r
cat /etc/os-release
tty
```

`uname -s` prints the kernel name, and `uname -r` the kernel release (GNU coreutils, uname(1)) [9]. The first says Linux. The second gives the version of the kernel. Then `/etc/os-release`, the file its manual describes as holding operating system identification data (systemd project, manpages.ubuntu.com) [10], names the distribution built around that kernel.

The last one closes the circle with the teletype. `tty` prints "the file name of the terminal connected to standard input" (GNU coreutils, tty(1)) [11]. In a terminal window you will see something like `/dev/pts/0`. Its manual calls these files pseudoterminal devices, which give programs "an interface that is identical to that of a real terminal" (Linux man-pages, pts(4)) [12]. The paper has gone. The name stayed.

## The First Lines of a Case

The same questions open every investigation. Before anyone looks for what happened on a machine, they write down which machine it is. Four commands cover it.

```
hostnamectl
cat /etc/os-release
uname -a
date -u
```

`hostnamectl` gives the machine's name, which its manual says it can "query and change" (systemd project, hostnamectl(1)) [13]. `uname -a` prints all the kernel details in one line [9], and `date -u` prints the time in Coordinated Universal Time (GNU coreutils, manpages.ubuntu.com) [14]. UTC matters because a case often spans machines in different time zones, and a note in local time invites confusion the first time someone compares two logs.

## Exercises

Allow ten minutes.

1. Open a terminal and run `uname -r`. Write the kernel version down.
2. Run `cat /etc/os-release` and find the name and version of your distribution.
3. Run `tty`. Open a second terminal window, run it again and compare the numbers.
4. Write a short case header for your own machine with the four commands above.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Strictly speaking, which part is Linux?
   <details><summary>Answer</summary>The kernel. Ubuntu, Debian and Fedora are distributions built around it.</details>
2. Which command tells you the distribution you run?
   <details><summary>Answer</summary>`cat /etc/os-release`. `uname -r` gives only the version of the kernel.</details>
3. Why does a case note record the time with `date -u`?
   <details><summary>Answer</summary>UTC is the same everywhere, so notes and logs from machines in different time zones can be compared without guessing.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Every command you type ends up as a request to the kernel. The next lesson meets the program that carries those requests, the shell.

## References

1. Ritchie, D.M., September 1979, "The Evolution of the Unix Time-sharing System," Language Design and Programming Methodology conference, Sydney, reprinted by Nokia Bell Labs, https://www.nokia.com/bell-labs/about/dennis-m-ritchie/hist.html. Accessed 28 December 2026.
2. The Linux kernel documentation, "TTY," https://docs.kernel.org/driver-api/tty/index.html. Accessed 28 December 2026.
3. GNU Project, 27 September 1983, "Initial Announcement," https://www.gnu.org/gnu/initial-announcement.en.html. Accessed 21 December 2026.
4. Torvalds, L., 25 August 1991, "What would you like to see most in minix?," comp.os.minix, https://groups.google.com/g/comp.os.minix/c/dlNtH7RRrGA/m/SwRavCzVE7gJ. Accessed 21 December 2026.
5. Ihalainen, P., 6 October 2021, "How did the 30-year-old Linux conquer the world?," University of Helsinki, https://www.helsinki.fi/en/news/mathematics-and-science/how-did-30-year-old-linux-conquer-world. Accessed 28 December 2026.
6. GNU Project, "Linux and the GNU System," https://www.gnu.org/gnu/linux-and-gnu.en.html. Accessed 21 December 2026.
7. The Linux kernel documentation, "Linux kernel licensing rules," https://www.kernel.org/doc/html/latest/process/license-rules.html. Accessed 21 December 2026.
8. Google, "Kernel overview," Android Open Source Project, https://source.android.com/docs/core/architecture/kernel. Accessed 21 December 2026.
9. GNU coreutils, "uname(1): print system information," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
10. systemd project, "os-release(5): operating system identification," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man5/os-release.5.html. Accessed 22 December 2026.
11. GNU coreutils, "tty(1): print the file name of the terminal connected to standard input," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
12. Linux man-pages project, "pts(4): pseudoterminal master and slave," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
13. systemd project, "hostnamectl(1): control the system hostname," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
14. GNU coreutils, "date(1): print or set the system date and time," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/noble/man1/date.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
