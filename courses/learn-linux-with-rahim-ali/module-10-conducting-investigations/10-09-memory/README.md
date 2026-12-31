# 10.9 Memory

*What is in it, and how it is read*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## What memory holds

This lesson is about memory. Rahim had a picture for it.

> **RAM is the computer's kitchen table, with everything in use laid out on it**  
> Rahim's picture. A disk is the cupboard; memory shows what was being done when you arrived.

Here is what it can hold.

**What a memory capture can hold**

1. Running programs and the data they hold.
2. Commands that were typed.
3. Passwords, and the keys of encrypted volumes that are open.
4. Network connections.
5. Malware, including code that was never written to disk.

But there is a cost.

> **Capturing memory changes it. No two captures are the same**  
> Rahim taught that you change evidence when you collect RAM. So write down what you ran, and when. As lesson 10.2 said, memory comes first.

## How memory works

Memory is organised in pages.

> **Memory is handed out in pages of 4 KB. Programs see virtual addresses; a capture holds physical ones**  
> A tool has to translate one into the other, which is why it must know the system.

And the processor runs in two modes.

**Two modes**

| Mode | Who runs in it |
|---|---|
| kernel mode | the operating system, trusted, sees everything |
| user mode | programs; they ask the kernel through system calls, as strace showed in 10.4 |

If the machine is already off, look here.

**When the machine is already off**

| Windows | Linux | Holds |
|---|---|---|
| hiberfil.sys | the hibernation image, in swap | most of memory, often compressed |
| pagefile.sys, swapfile.sys | the swap partition or file | pages moved out of memory |
| memory.dmp | /var/crash, with kdump | memory at a crash |

And if it is still on, capture it.

**Ways to capture**

1. A virtual machine is captured from the hypervisor, without touching the guest.
2. A real Linux machine needs a small capture tool run from your own drive, such as AVML.
3. Write the capture to your drive, never to the suspect's disk.
4. Hash it, and note the time in UTC.

## A capture of our own

In the lab, a program holds a note.

![A program holding a note in memory. The full text is put together while it runs, so it was never typed.](images/mem-00-proc.png)

*A program holding a note in memory. The full text is put together while it runs, so it was never typed.*

It is not in any file.

![Searching the home folder and /tmp finds no file that contains it.](images/mem-01-disk.png)

*Searching the home folder and /tmp finds no file that contains it.*

Now capture the memory, and hash it.

![On a separate analysis machine sits the capture taken from the hypervisor, the size of the VM's memory. And its hash, first.](images/mem-02-dump.png)

*On a separate analysis machine sits the capture taken from the hypervisor, the size of the VM's memory. And its hash, first.*

Then read it with Volatility.

> **Volatility 3 reads memory captures. Most of its Linux plugins need a symbol table for the exact kernel**  
> The table is built from the kernel's debugging symbols. On the day we checked, Ubuntu had published them only up to 7.0.0-44. Our lab runs 7.0.0-48.

The first plugin works.

![banners needs no symbols. It finds which kernel was running.](images/mem-03-banner.png)

*banners needs no symbols. It finds which kernel was running.*

The second does not.

![The process list needs the symbols, and stops.](images/mem-04-pslist.png)

*The process list needs the symbols, and stops.*

That is a lesson in itself.

> **Check that you can get the symbols before you depend on the tool**  
> With them, Volatility lists processes, bash history and connections from the capture. Without them, you still have the bytes.

The bytes still answer our question.

![The bytes are enough for this, as the note is in the capture. Where it sits in the capture.](images/mem-05-grep.png)

*The bytes are enough for this, as the note is in the capture. Where it sits in the capture.*

One warning from building this lab. If you type the note itself into a search on the suspect machine, your search sits in memory too, and the capture finds your own words. So on the lab machine we searched with a pattern that matches the note but never spells it out.

> **Search with a pattern that cannot find itself**  
> What you type on the suspect machine sits in its memory too. 47[1]1 matches 4711, but the typed command never contains it.

And the capture outlives the program.

![Stop the program, and the note is gone from the machine. Only the capture still has it.](images/mem-06-gone.png)

*Stop the program, and the note is gone from the machine. Only the capture still has it.*

Capture memory first, hash it, and know your tool's limits. This ends Part 10.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Start a program that holds a text only in memory.
2. Capture the VM's memory from the host, and hash the capture.
3. Run Volatility's banners, and find your text in the capture.

## Check yourself

1. Why did the process list fail?

   - the capture was damaged
   - no symbol table for that exact kernel
   - Volatility cannot read Linux
   - the VM was off

   <details><summary>Answer</summary>no symbol table for that exact kernel. Check for symbols first.</details>

2. Where can memory survive on a machine that is already off?

   - nowhere
   - in the hibernation image, swap and crash dumps
   - only in the BIOS
   - in the screen

   <details><summary>Answer</summary>in the hibernation image, swap and crash dumps. hiberfil.sys and pagefile.sys on Windows.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Disks, file systems and memory for the investigator](../reading/disks-files-and-memory.md) (reading)

## Sources

- Volatility 3 documentation: Linux tutorial, symbol tables
- Ubuntu ddebs archive, kernel debug symbols, checked 2026-12-22
- Microsoft Learn: hibernation, Hiberfil.sys
- Linux kernel documentation: swsusp
- Ubuntu Server documentation: kernel crash dump
- Rahim's incident response programme, session 2.7

---

Previous: [10.8 The hex exercise](../../module-10-conducting-investigations/10-08-the-hex-exercise/) · Next: [11.1 First-line response, as a role play](../../module-11-networks-and-logs/11-01-first-line-response-role-play/)
