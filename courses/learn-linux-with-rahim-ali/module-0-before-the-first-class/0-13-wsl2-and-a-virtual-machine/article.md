# A Linux Inside Windows

*An article to go with lesson 0.13 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Some of you have read the last twelve lessons with a sinking feeling. The laptop belongs to the office, and IT will not let you touch its disk. The family shares one computer. Or there is simply no spare drive. This lesson is for you, and the good news comes first. You can still learn everything in this course.

There are two ways to run Linux without changing your disk. One is WSL 2, which Microsoft builds into Windows. The other is a virtual machine, a whole computer imitated inside a window.

## Which One Fits?

| | WSL 2 | A virtual machine |
|---|---|---|
| what you get | a Linux terminal inside Windows | a complete Linux computer in a window, desktop included |
| setup | one command | install a program, then install Linux |
| memory | light | needs a few gigabytes for itself |
| best for | Parts 1 to 3, the commands and scripts | everything, including the desktop and the network lessons |

Pick by what you want to practise. If the terminal is the goal, WSL is the shorter road. If you want to click through an installer, break a desktop and repair it, take the virtual machine.

## Check the Version Before You Start

WSL has a floor. Microsoft's install guide says you "must be running Windows 10 version 2004 and higher (Build 19041 and higher) or Windows 11" to use the simple install command (Microsoft, learn.microsoft.com, 2025) [1]. Older builds are sent to a manual install page instead.

## One Command, One Restart

The install itself is short, and Microsoft's page describes the same steps the lesson shows [1].

1. Open PowerShell as administrator.
2. Type `wsl --install` and press Enter.
3. Restart the computer when it asks.
4. Ubuntu opens. Choose a user name and a password for your Linux.

According to Microsoft, that one command enables the features WSL needs and installs "the Ubuntu distribution of Linux" by default [1]. The password you choose here is the one `sudo` will ask for in Part 1, so put it somewhere safe.

## Is It Real Linux?

People ask this every time, and the answer is yes for WSL 2. Microsoft's comparison page names "the use of an actual Linux kernel inside a managed VM" as the main difference from the older WSL 1 (Microsoft, learn.microsoft.com, 2024) [2]. The same page adds that this kernel "is built by Microsoft from the latest stable branch, based on the source available at kernel.org" [2]. Windows runs a small virtual machine for you in the background, and your Ubuntu lives inside it.

So `uname -r` in WSL really does report a Linux kernel, and almost everything in Parts 1 to 3 behaves as it would on a laptop running Ubuntu natively. Where a lesson needs the desktop or a second network card, the virtual machine is the better tool.

## Keep Your Work on the Linux Side

One habit matters from the first day. Microsoft advises that "for the fastest performance speed, store your files in the WSL file system if you are working in a Linux command line" (Microsoft, learn.microsoft.com, 2021) [3]. Its example is plain. Use `/home/<user name>/Project`, and leave `/mnt/c/Users/<user name>/Project` alone [3].

That path tells you something else. From inside Linux, your C: drive appears as `/mnt/c`, a drive hung into the tree exactly the way lesson 0.8 described mounting. The other direction works too. In File Explorer, the address `\\wsl$` shows your Linux files [3].

## The Virtual Machine Route

The second way gives you a full computer that happens to be made of software. The lesson's recipe has four steps.

1. Install VirtualBox on Windows, or GNOME Boxes if you already run Linux.
2. Give the machine 2 processors, 4 GB of memory and a 25 GB disk.
3. Start it from the Ubuntu image you checked in lesson 0.2.
4. Install as in lesson 0.7. Only the virtual disk is changed.

The 25 GB is not a guess. Ubuntu's own install tutorial asks for "at least 25GB of storage space" (Canonical, ubuntu.com, 2026) [4]. The processors and memory are the lesson's own choice for a desktop that does not crawl, and you can give more if your computer has it to spare.

## Read the Licence Once

VirtualBox comes in two parts, and they carry different licences. The licensing FAQ says the base package is under the GNU General Public License, version 3. The Extension Pack is different. It "is freely available under the VirtualBox Extension Pack Personal Use and Educational License (PUEL) for personal and educational use" (VirtualBox, virtualbox.org) [5]. Commercial use of the Extension Pack needs a paid licence [5].

You do not need the Extension Pack for this course. On an office laptop, that keeps you clear of a licence question your employer may care about more than you do.

## Doctor Strange Would Approve

A virtual machine has one feature a real laptop lacks. You can take a snapshot, a saved state of the whole machine, and return to it with one click. Doctor Strange needed a stone for that. You need a menu entry.

Take a snapshot before every risky exercise, and especially before the lessons where we break things on purpose. As lesson 0.1 put it, first try it, then break it, then install it.

## Exercises

Allow thirty minutes, most of it waiting for downloads.

1. Pick WSL 2 or a virtual machine, and set it up.
2. Open a terminal and type `uname -r` to see which kernel runs.
3. Make a file in your Linux home folder with `touch hello.txt`, then find it from Windows.
4. If you chose a virtual machine, take a snapshot now and give it a name with today's date.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Where should your course files live in WSL?
   <details><summary>Answer</summary>In your Linux home folder. Microsoft advises it for speed, and the files under /mnt/c are slower from the Linux side.</details>
2. Does WSL 2 run a real Linux kernel?
   <details><summary>Answer</summary>Yes. Microsoft builds it from the kernel.org sources and runs it in a small virtual machine that Windows manages.</details>
3. What does a snapshot give you?
   <details><summary>Answer</summary>A way back to an earlier state of the whole virtual machine. Break it, then return.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. No spare computer is needed any more, and Part 0 ends here. Part 1 opens with the oldest question of all, which part of the system is actually called Linux.

## References

1. Microsoft, 9 June 2025, "Install WSL," Microsoft Learn, https://learn.microsoft.com/en-us/windows/wsl/install. Accessed 22 December 2026.
2. Microsoft, 19 November 2024, "Comparing WSL Versions," Microsoft Learn, https://learn.microsoft.com/en-us/windows/wsl/compare-versions. Accessed 22 December 2026.
3. Microsoft, 27 September 2021, "Working across file systems," Microsoft Learn, https://learn.microsoft.com/en-us/windows/wsl/filesystems. Accessed 22 December 2026.
4. Canonical, 15 October 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.
5. VirtualBox, "Licensing: Frequently Asked Questions," https://www.virtualbox.org/wiki/Licensing_FAQ. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
