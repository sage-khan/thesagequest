# 1.1 What Linux is

*Where it comes from, who may change it, and the part that is really called Linux*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Two ideas about software

Every program starts as source code, text that a person writes. The question is who may read it. In the world of computers there are two camps. One says the source code belongs to the company that wrote it. You get the program, but not the recipe.

**Two ideas about software**

|   | The source code is |
|---|---|
| Closed | the property of the company. You get the program, not the recipe |
| Open | readable by anyone, who may study it, change it and pass it on |
| And money? | open code can still be sold, supported and built into products |

The other camp says that anyone should be able to read the code, change it and pass it on. This is open source. The usual worry is money. If I give my code away, how do I earn a living? The answer of the open source camp is that open code can still be sold, supported and built into products. Linux is the proof.

## Where it comes from

The story starts with Unix, written at Bell Labs in nineteen sixty-nine. Computers then filled a whole room.

**Fifty years in four steps**

1. 1969: Unix at Bell Labs, used through teletypes
2. 1983: the GNU project sets out to write a free Unix-like system
3. 1991: Linus Torvalds, a student in Helsinki, posts a free kernel for 386 PCs
4. Today: GNU tools and the Linux kernel run together as one system

There were no screens as we know them. You typed on a teletype, and the computer's answer was printed on a roll of paper.

Remember this machine. To this day Linux names a terminal T T Y, short for teletype. We will see one on our own screen in a minute. In nineteen eighty-three the GNU project set out to write a complete Unix-like system that everybody could use freely. In August nineteen ninety-one, Linus Torvalds, a student in Helsinki, wrote to a newsgroup that he was making a free operating system for 386 computers. He called it just a hobby, and said it would not be as big and professional as the GNU project. Thousands of people have worked on it since.

The GNU tools and his kernel fitted together. Today they run as one system, and most people call the whole of it Linux.

## The kernel

The word kernel will come back again and again in this course.

**The kernel is the heart**

| Layer | What it does |
|---|---|
| Your programs | the browser, the editor, the commands you type |
| Shell and desktop | take what you type or click and ask the kernel for it |
| Kernel | runs every process, hands out memory, speaks to the hardware |
| Hardware | processor, memory, disk, network card |

When you run a program, the kernel starts a process for it, gives it memory, and talks to the disk and the network for it. It is the heart of the operating system. Everything you see sits on top of it. The shell, the file manager, the desktop. They all ask the kernel to do the real work. Strictly speaking, Linux is only this kernel. A distribution such as Ubuntu, Debian or Fedora is the kernel plus everything around it.

The kernel is under the GNU General Public License, version two. Whoever passes on a changed kernel must pass on the changed source as well. That is what keeps it open.

It is not only on computers like ours. Every phone that runs Android has a Linux kernel inside it too.

## Hands on, ask your machine

Now let us ask our own machine. Open a terminal. First, which kernel is running? uname, minus s. It says Linux. Now the version of the kernel, uname -r. And which distribution is built around it? That is written in a small text file, slash etc slash os release. That is Ubuntu, with its version. Same kernel family, its own name and its own choices. And the teletype from nineteen sixty-nine? Type T T Y. Slash dev slash pts, and a number. P T S stands for pseudo terminal, a terminal made by software. The paper is gone, but the idea stayed.

**Four questions for your machine**

| You type | It answers |
|---|---|
| uname -s | the name of the kernel: Linux |
| uname -r | the version of the kernel |
| cat /etc/os-release | the distribution and its version |
| tty | the terminal you are typing in |

## The first lines of a case

One habit to take from today. When you meet a machine you have to investigate, these questions come first.

## Your turn

Now it is up to you. Open a terminal, find your kernel version and your distribution, and write both down. Then open a second terminal and ask T T Y again, and you will see a different number this time.

A short check before we go on. Strictly speaking, which part is Linux?

The kernel. Ubuntu, Debian and Fedora are distributions built around it. And which command tells you the name of your distribution?

The file slash etc slash os release. Uname -r only gives the version of the kernel. Every command you type ends up as a request to the kernel. In the next lesson we meet the one who carries those requests, the shell.

## Your turn

1. Open a terminal.
2. Find the version of your kernel and write it down.
3. Find the name and version of your distribution.
4. Ask which terminal you are typing in. Open a second terminal and ask again.

## Check yourself

1. Strictly speaking, which part is Linux?

   - the desktop
   - the kernel
   - the whole distribution
   - the terminal

   <details><summary>Answer</summary>the kernel. Linux is the kernel. Ubuntu, Debian and Fedora are distributions built around it.</details>

2. Which command tells you the distribution you run?

   - uname -r
   - tty
   - cat /etc/os-release
   - pwd

   <details><summary>Answer</summary>cat /etc/os-release. uname -r gives the version of the kernel. The file /etc/os-release names the distribution.</details>

## Sources

- GNU Project, initial announcement, 27 September 1983, gnu.org/gnu/initial-announcement.html
- GNU Project, Linux and GNU, gnu.org/gnu/linux-and-gnu.html
- Linus Torvalds, comp.os.minix, 25 August 1991 (UTC)
- The Linux kernel licensing rules, kernel.org/doc/html/latest/process/license-rules.html
- Android kernel overview, source.android.com/docs/core/architecture/kernel
- man uname, man os-release, man tty
