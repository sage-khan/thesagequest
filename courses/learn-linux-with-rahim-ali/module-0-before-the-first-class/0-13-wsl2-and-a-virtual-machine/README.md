# 0.13 WSL 2 and a virtual machine

*For those who cannot install Linux on their computer*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Two ways

This lesson is for those who cannot install Linux on their computer.

You can still learn everything in this course.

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

Then install it.

**Installing WSL**

1. Open PowerShell as administrator.
2. Type wsl --install, and press Enter.
3. Restart the computer when it asks.
4. Ubuntu opens: choose a user name and a password for Linux.

What you get is real Linux.

One habit matters from the start.

## A virtual machine

The second way is a virtual machine.

**A virtual machine instead**

1. Install VirtualBox, or GNOME Boxes on Linux.
2. Give the machine 2 processors, 4 GB of memory and a 25 GB disk.
3. Start it from the Ubuntu file you checked in lesson 0.2.
4. Install as in lesson 0.7. Only the virtual disk is changed.

A word on the licence.

And one more habit.

## Your turn

Now set one up.

A short check. Where should your course files live in WSL?

In your Linux home folder. What does a snapshot give you?

A way back to an earlier state. No spare computer needed. Next, Part 1.

## Your turn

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

## Sources

- Microsoft Learn: Install WSL; Comparing WSL versions; Working across file systems; Basic commands
- VirtualBox Licensing FAQ
