# 0.12 When it does not start

*Find the step that fails, then repair only this step*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The idea

One morning you press the button, and Linux does not start. It happens to everybody who uses computers long enough. So let us practise it now, while nothing is broken. First, stay calm. A computer that does not start has not lost your files. Most of the time one small part is missing.

> **A computer that does not start has not lost your files**  
> Most of the time one small part is missing. Do not install again before you have looked.

## How far does it come

The start is a chain with three links. The firmware looks for a system on the disk.

![chain](images/chain-4.png)

Then GRUB, the boot menu, chooses the kernel. And the kernel starts the screen. So ask yourself, how far does it come? Then you know where to look.

## The boot menu

The boot menu is normally hidden. Press Escape once, while the logo of the maker is on the screen. Once, not ten times.

![The boot menu, GRUB. Normally you never see it. Advanced options. Here are the older kernels.](images/repair-02-grub-menu.png)

*The boot menu, GRUB. Normally you never see it. Advanced options. Here are the older kernels.*

The second line is called advanced options. The system keeps an older kernel. If the trouble began after an update, start this one. It changes nothing on the disk.

![The third line is the older kernel. Try it when an update broke the start. Recovery mode opens a small menu with repair tools.](images/repair-05-advanced-options.png)

*The third line is the older kernel. Try it when an update broke the start. Recovery mode opens a small menu with repair tools.*

Beside every kernel there is a recovery mode. It opens a small menu with repair tools. It can check the file system, or repair broken packages.

![The recovery menu. resume goes on with the normal start.](images/repair-07-recovery-menu.png)

*The recovery menu. resume goes on with the normal start.*

## A black screen

What if the computer starts, but the screen stays black? Often it is the graphics driver. Open the boot menu, press the letter E on the first line, and go to the line that begins with the word linux. At its end, type a space, and then the word nomodeset. Then press the key F10, and the computer starts.

![The line that begins with linux. At its end you add a space, then nomodeset.](images/repair-09-nomodeset-typed.png)

*The line that begins with linux. At its end you add a space, then nomodeset.*

Now the kernel leaves the picture as the firmware made it. It is slow, but you can see. And it holds for one start only. The next start is as it was before.

> **nomodeset holds for one start only**  
> When you see a picture again, install the right driver. That was lesson 0.11.

## No system found

Now the bad case. We took a copy of our test computer, and we hid its boot loader on purpose. This is what came. The firmware finds nothing to start.

![No system found. A laptop often says "No bootable device".](images/repair-13-firmware-finds-nothing.png)

*No system found. A laptop often says "No bootable device".*

The files are still there. Only the way to them is missing. We repair it from the stick, in five steps.

**The repair in five steps**

1. Start the Ubuntu stick and choose Try Ubuntu.
2. Find the two partitions of your system.
3. Hang them into the tree, under /mnt.
4. Go inside your own system.
5. Put the boot loader back, and restart without the stick.

## The repair

Start the stick, choose Try Ubuntu, and open a terminal. First we look. sda is the stick, so we leave it alone.

![sda is the stick. Leave it alone. nvme0n1 is the computer. The small vfat partition and the big ext4 one.](images/repair-20-lsblk.png)

*sda is the stick. Leave it alone. nvme0n1 is the computer. The small vfat partition and the big ext4 one.*

This is the computer. A small partition for starting, and a big one with the system. On your machine the names may be different, so write them down. Now hang both into the tree. First the big one, then the small one inside it. The order is important.

![chroot](images/chroot-3.png)

The next line lends our system four folders of the running stick. And with chroot we step inside. From now on, every command works on the system of the computer, not on the stick.

![Lend it the folders of the running stick, then step inside with chroot.](images/repair-25-chroot.png)

*Lend it the folders of the running stick, then step inside with chroot.*

And now the repair itself. One command. GRUB install. It says, installation finished, no error reported.

![Installation finished. No error reported.](images/repair-26-grub-install.png)

*Installation finished. No error reported.*

We write the menu again, go out with exit, switch off, and take out the stick. And the computer starts.

![The same computer, without the stick.](images/repair-30-starts-again.png)

*The same computer, without the stick.*

Here are all the commands on one page. Stop the video here and copy them.

**Copy these, with your own partition names**

| Command | What it does |
|---|---|
| sudo mount /dev/nvme0n1p2 /mnt | the system |
| sudo mount /dev/nvme0n1p1 /mnt/boot/efi | the EFI partition |
| for d in dev proc sys run; do sudo mount --rbind /$d /mnt/$d; done | lends four folders |
| sudo chroot /mnt | goes inside |
| grub-install | puts the boot loader back |
| update-grub | writes the menu again |
| exit | comes out. Then restart |

One limit remains. This repair is for the plain installation. An encrypted disk must be unlocked first, and ZFS needs other commands. We did not test those two.

> **This repair is for the plain installation**  
> An encrypted disk must first be unlocked, and ZFS needs other commands. We did not test those two.

## When the disk itself is failing

Our repair worked because the disk itself was healthy. If the disk clicks, or the screen fills with read errors, stop. Do not repair it, and do not run a file system check on it. Copy it first, from the stick, onto a good disk. The tool is ddrescue. It reads the good parts first, and a small map file remembers what is still missing.

![ddrescue copies the disk into an image file, and a mapfile notes what was read.](images/image-05-ddrescue.png)

*ddrescue copies the disk into an image file, and a mapfile notes what was read.*

Then you repair the copy. Investigators work the same way. They never repair the original, only a copy of it.

> **A failing disk is copied first. Only the copy is repaired**  
> Every extra hour of reading can cost a dying disk more sectors. Investigators never repair the original either.

Look first, repair one thing, and try again. In the next part we meet the computer itself, and our first commands.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Restart, and press Escape once while the maker's logo is on the screen.
2. Find the older kernel in Advanced options.
3. Go back, and start the system in the normal way.
4. Write the names of your own two partitions on the paper that lies beside your passphrase.

## Check yourself

1. After an update the system hangs at the start. What do you try first?

   - Install Ubuntu again
   - Start the older kernel from Advanced options
   - Delete the EFI partition

   <details><summary>Answer</summary>Start the older kernel from Advanced options. The older kernel is still there, and trying it changes nothing on the disk.</details>

2. The laptop says "No bootable device". What does this tell you about your files?

   - They are deleted
   - Nothing. Only the way to start was not found
   - They are encrypted

   <details><summary>Answer</summary>Nothing. Only the way to start was not found. Start from the stick and look. If the disk is listed, the files are most likely still there.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- our own test computer, Ubuntu 26.04.1
- Linux kernel documentation: kernel parameters
- Ubuntu Wiki: RecoveryMode
- man grub-install, man chroot, man lsblk
- GNU ddrescue manual, Using ddrescue safely
- NIST SP 800-86, section 4.2.1

---

Previous: [0.11 The first ten minutes](../../module-0-before-the-first-class/0-11-the-first-ten-minutes/) · Next: [0.13 WSL 2 and a virtual machine](../../module-0-before-the-first-class/0-13-wsl2-and-a-virtual-machine/)
