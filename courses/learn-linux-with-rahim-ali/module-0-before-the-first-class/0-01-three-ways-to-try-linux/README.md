# 0.1 Three ways to try Linux

*Without losing Windows, and without buying a computer*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The idea

Many people want to try Linux, and they are afraid to lose Windows. So they wait, for years. Let us end this today. You can try Linux, and have Windows back in a minute. Trying is not installing.

> **You can try Linux today, and have Windows back in a minute**  
> Trying is not installing. The difference is one button, and you will know which one.

## Three ways

The first way is the USB stick. The computer starts from the stick, and Linux runs with full hardware. Your files on the disk stay as they are. But what you write is gone after a restart.

The second is a virtual machine. Linux runs in a window beside your other programs. It is a little slower, and it needs memory.

**Three ways**

| Way | Good | Not so good |
|---|---|---|
| From a USB stick | Real speed, real Wi-Fi. Your files on the disk stay as they are | What you do is gone after a restart |
| In a virtual machine | Linux in a window beside your work. You can break it | Slower, and it needs memory |
| Installed on the disk | Full speed, and everything stays | A wrong click can erase files |

The third is the real installation. Full speed, and everything stays. This is also the only way that can cost you files, so it needs care.

## The virtual machine

A virtual machine is a program that plays the part of a computer.

![vm](images/vm-3.png)

Linux runs inside it, and believes that it has a machine of its own. Its disk is only a large file. If you delete the file, the whole computer is gone, and yours is still there. And the best part. You can save its state, do something dangerous, and go back.

## What you need

For the stick you need eight gigabytes. For a virtual machine, and for the installation, at least twenty-five gigabytes must be free.

**What your computer needs**

|   | Stick | Virtual machine | Installed |
|---|---|---|---|
| Space | a stick of 8 GB | 25 GB free or more | 25 GB, better 50 |
| Memory | 6 GB | 12 GB, better 16 | 6 GB |
| Risk for your files | very small | very small | real. Backup first |

The makers of Ubuntu ask for six gigabytes of memory. For a virtual machine you need more, because two systems share it. We recommend twelve or sixteen. With less, take a lighter edition such as Lubuntu.

And the risk for your files is small with the first two. With the third it is real, so there the backup comes first.

## The way we go

In this course we go step by step. First, start from a stick and look around.

**Our way through the course**

1. This week, start from a stick and look around.
2. For the exercises, use a virtual machine. There you can be wrong.
3. When you feel at home, install it on the disk.

Then do the exercises in a virtual machine. You will make mistakes, and this is the place for them. And when you feel at home, install it.

## A look from outside

The stick has one more use, and it matters for the rest of this course. Here we started a computer from a stick and listed its disks.

![The disk inside the computer has no mount point. The stick has not opened it.](images/repair-20-lsblk.png)

*The disk inside the computer has no mount point. The stick has not opened it.*

The disk inside has two partitions, and neither of them has a mount point. The system on that disk is not running, and the stick has not opened it. Investigators look at a computer in the same way. They do not start the system they want to examine, because every start writes new lines into its logs.

> **A system on a stick can look at a disk without starting the system on it**  
> Investigators work this way too. In the forensics lessons they add one more lock, so that nothing at all is written to the disk.

First try it, then break it, then install it. In the next lesson we download Ubuntu and check that it is the right file.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find out how much memory your computer has, and how much space is free.
2. Decide which of the three ways you take first.
3. Find a USB stick of 8 GB or more, with nothing on it that you need.
4. Write one sentence. What do you want to be able to do at the end of this course?

## Check yourself

1. You start Ubuntu from a stick, write a letter, and restart without the stick. Where is the letter?

   - On the stick
   - On the disk, in Documents
   - Gone, unless you saved it on another drive

   <details><summary>Answer</summary>Gone, unless you saved it on another drive. The system from the stick lives in the memory, and the memory is emptied.</details>

2. You want to learn what happens when you delete a system folder. Where do you try it?

   - On the computer you work with
   - In a virtual machine, after saving its state
   - On the stick of a friend

   <details><summary>Answer</summary>In a virtual machine, after saving its state. You go back to the saved state, and nothing has happened.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu 26.04 LTS release notes
- Ubuntu documentation: Install Ubuntu Desktop
- Ubuntu documentation: Create a bootable USB stick
- NIST SP 800-86, section 4.2

---

Next: [0.2 Download Ubuntu and check it](../../module-0-before-the-first-class/0-02-download-and-check/)
