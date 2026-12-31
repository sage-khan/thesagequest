# 0.13 WSL 2 and a virtual machine

*For those who cannot install Linux on their computer*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Two ways

This lesson is for those who cannot install Linux on their computer. You can still learn everything in this course.

> **With an office laptop, a shared family computer or no spare disk, Linux can still run inside Windows**  
> There are two ways, WSL 2 from Microsoft or a virtual machine, and both leave your disk as it is.

There are two ways. Compare them.

**Which one?**

|   | WSL 2 | A virtual machine |
|---|---|---|
| what you get | a Linux terminal in Windows | a whole Linux computer in a window, desktop included |
| setup | one command | install a program, then Linux |
| memory | light | needs a few gigabytes for itself |
| best for | Parts 1 to 3: commands and scripts | everything, including the desktop and networks |

## WSL 2

First, WSL. Check your Windows version.

> **WSL needs Windows 10 version 2004 or later, or Windows 11**  
> Microsoft's requirement. Older builds follow Microsoft's manual install page.

Then install it.

**Installing WSL**

1. Open PowerShell as administrator.
2. Type wsl --install, and press Enter.
3. Restart the computer when it asks.
4. When Ubuntu opens, choose a user name and a password for Linux.

What you get is real Linux.

> **WSL 2 runs a real Linux kernel, in a small virtual machine Windows manages for you**  
> Built by Microsoft from the kernel.org sources, per Microsoft's comparison page.

One habit matters from the start.

> **Keep your work in your Linux home folder, not on C:**  
> Microsoft advises this for speed. From Linux, the C: drive is at /mnt/c; from Windows, Linux files show under \\wsl$.

## A virtual machine

The second way is a virtual machine.

**A virtual machine instead**

1. Install VirtualBox, or GNOME Boxes on Linux.
2. Give the machine 2 processors, 4 GB of memory and a 25 GB disk.
3. Start it from the Ubuntu file you checked in lesson 0.2.
4. Install as in lesson 0.7. Only the virtual disk is changed.

A word on the licence.

> **VirtualBox itself is free software; its Extension Pack has its own licence**  
> The base package is GPLv3. The Extension Pack is free for personal and educational use only; you do not need it for this course.

And one more habit.

> **Take a snapshot before every risky exercise. One click takes you back**  
> As lesson 0.1 put it, first try it, then break it, then install it.

No spare computer needed. Next, Part 1.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Pick WSL 2 or a virtual machine, and set it up.
2. Open a terminal and type uname -r to see the kernel.
3. Make a file in your Linux home folder, and find it from Windows.

## Check yourself

1. Where should your course files live in WSL?

   - on C:
   - in your Linux home folder
   - on the desktop
   - anywhere

   <details><summary>Answer</summary>in your Linux home folder. It is faster, by Microsoft's own advice.</details>

2. What does a snapshot give you?

   - a faster machine
   - a way back to an earlier state
   - more memory
   - a backup of Windows

   <details><summary>Answer</summary>a way back to an earlier state. Break it, then return.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Microsoft Learn: Install WSL; Comparing WSL versions; Working across file systems; Basic commands
- VirtualBox Licensing FAQ

---

Previous: [0.12 When it does not start](../../module-0-before-the-first-class/0-12-when-it-does-not-start/) · Next: [1.1 What Linux is](../../module-1-meeting-linux/1-01-what-linux-is/)
