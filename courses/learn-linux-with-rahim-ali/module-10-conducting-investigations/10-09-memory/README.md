# 10.9 Memory

*What is in it, and how it is read*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## What memory holds

This lesson is about memory.

Rahim had a picture for it.

Here is what it can hold.

**What a memory capture can hold**

1. Running programs and the data they hold.
2. Commands that were typed.
3. Passwords, and the keys of encrypted volumes that are open.
4. Network connections.
5. Malware, including code that was never written to disk.

But there is a cost.

## How memory works

Memory is organised in pages.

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

1. A virtual machine: from the hypervisor, without touching the guest.
2. A real Linux machine: a small capture tool run from your own drive, such as AVML.
3. Write the capture to your drive, never to the suspect's disk.
4. Hash it, and note the time in UTC.

## A capture of our own

In the lab, a program holds a note.

![A program holding a note in memory. The full text is put together while it runs, so it was never typed.](images/mem-00-proc.png)

*A program holding a note in memory. The full text is put together while it runs, so it was never typed.*

It is not in any file.

![Searching the home folder and /tmp: no file contains it.](images/mem-01-disk.png)

*Searching the home folder and /tmp: no file contains it.*

Now capture the memory, and hash it.

![On a separate analysis machine: the capture taken from the hypervisor, the size of the VM's memory. And its hash, first.](images/mem-02-dump.png)

*On a separate analysis machine: the capture taken from the hypervisor, the size of the VM's memory. And its hash, first.*

Then read it with Volatility.

The first plugin works.

![banners needs no symbols. It finds which kernel was running.](images/mem-03-banner.png)

*banners needs no symbols. It finds which kernel was running.*

The second does not.

![The process list needs the symbols, and stops.](images/mem-04-pslist.png)

*The process list needs the symbols, and stops.*

That is a lesson in itself.

The bytes still answer our question.

![The bytes are enough for this: the note is in the capture. Where it sits in the capture.](images/mem-05-grep.png)

*The bytes are enough for this: the note is in the capture. Where it sits in the capture.*

One warning from building this lab. If you type the note itself into a search on the suspect machine, your search sits in memory too, and the capture finds your own words. So on the lab machine we searched with a pattern that matches the note but never spells it out.

And the capture outlives the program.

![Stop the program, and the note is gone from the machine. Only the capture still has it.](images/mem-06-gone.png)

*Stop the program, and the note is gone from the machine. Only the capture still has it.*

## Your turn

Now capture memory yourself.

A short check. Why did the process list fail?

That exact kernel had no symbol table. Where can memory survive on a machine that is already off?

In the hibernation image, swap and crash dumps. Capture memory first, hash it, and know your tool's limits. This ends Part 10.

## Your turn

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

## Sources

- Volatility 3 documentation: Linux tutorial, symbol tables
- Ubuntu ddebs archive, kernel debug symbols, checked 2026-12-22
- Microsoft Learn: hibernation, Hiberfil.sys
- Linux kernel documentation: swsusp
- Ubuntu Server documentation: kernel crash dump
- Rahim's incident response programme, session 2.7
