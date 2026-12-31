# 0.8 How a disk is divided

*Partitions, mount points, and the words that the installer uses*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The idea

In the last lesson we skipped one page, the one about the disk. To answer it, we first need a few words. Think of the disk as a house. The partitions are its rooms. You can paint one room and leave the others alone. But if you tear down the house, every room is gone.

![house](images/house-3.png)

A new disk is one empty space.

**The same disk, three times**

| Disk | Parts, from the start of the disk |
|---|---|
| New and empty | free space (500 GB) |
| Windows | EFI; MSR; Windows, drive C:; recovery |
| Ubuntu, the normal way | EFI (about 1 GB); / (the rest, ext4) |

A computer with Windows usually has a small partition for starting, a big one that you know as drive C, and one for recovery. And this is what Ubuntu makes when you let it do the work. A small partition for starting, and one big partition for everything else. Only two.

## The list on the disk

At the start of the disk there is a list of the partitions. The old kind of list is called MBR. It knows only four main partitions, and disks up to two terabytes.

![gpt](images/gpt-3.png)

The newer kind is GPT. It has room for many partitions, and it keeps a second copy of the list at the end of the disk. If one copy is damaged, the other one is still there. Nearly every computer you can buy today starts from it. So take GPT.

**The list at the start of the disk**

|   | MBR, the old one | GPT, the newer one |
|---|---|---|
| Partitions | 4 in the list | 128 in Windows, more is possible |
| Largest disk | about 2 TB | far more than you can buy |
| Copy of the list | none | a second one at the end of the disk |
| Goes with | old BIOS machines | UEFI machines. Take this one |

## One tree

Windows gives every partition a letter. Linux has no letters. It hangs every partition into one tree of folders, and the place where it hangs is called the mount point.

> **Linux hangs every partition into one tree of folders**  
> The folder where a partition appears is its mount point. The slash is the first one, and it is always needed.

The big partition is mounted at the slash. It holds the system, and most folders are simply a part of it.

**Two partitions, one tree**

```
/    partition 2, the system
  boot/efi/    partition 1, small, read by the firmware
  etc/    still partition 2
  home/    partition 2, or a partition of its own
  usr/    still partition 2
```

The small partition is mounted deeper in the tree, at /boot/efi. When you open this folder, you are on another partition, and you do not even notice. And home may lie on the big partition, or on one of its own.

## Which partitions

You need the EFI partition, about one gigabyte. The installer makes it for you.

**Which partitions do I need?**

| Mount point | Size | What it is for |
|---|---|---|
| /boot/efi | about 1 GB | The firmware starts from here. The installer makes it for you. |
| / | 50 GB or more | The system and all programs. Ubuntu asks for 25 GB at least. |
| /home | the rest | Your own files. Useful if you often install again. |
| swap | 4 to 8 GB | Help when the memory is full. It has no folder. |

The root partition for the system. Ubuntu asks for twenty five gigabytes. Give it fifty or more, because programs and updates grow. A partition for home is a choice, not a duty. And swap is a place where Linux puts things when the memory is full. It is not a folder. The normal installation uses a file for it, so you often have no swap partition at all. With one partition there is nothing to decide, and no room can be too small. For most people this is right.

**One partition or a separate home?**

1. One partition leaves nothing to decide, and no room can be too small. Right for most people.
2. A separate /home lets you install a new system and keep your files. You have to guess the sizes.
3. In both cases you need a backup on another disk.

With a separate home you can install a new system later and keep your files. But you must guess the sizes today. And neither of them is a backup. A backup is on another disk.

## Names

One more thing, the names. Older disks and USB sticks are called sda, then sdb, and so on. The partitions get a number.

The fast disks in new laptops have a longer name. nvme0n1 is the disk, and p2 at the end is its second partition.

These names can change when you plug in another stick. So Linux writes a long number into each partition, the UUID, and it uses this number to find it.

> **Names can change. The long number does not**  
> Plug in one more stick, and sda may become sdb. Linux therefore finds a partition by its UUID, which is written into the partition itself.

## Only a few bytes

The list at the start of the disk is nothing magic. It is a few bytes, and you can read them. Here is the end of the first sector of a small test disk with an MBR.

![At byte 446 the list of partitions begins. Each entry has 16 bytes. The first sector always ends with 55 AA.](images/mbr-01-hex.png)

*At byte 446 the list of partitions begins. Each entry has 16 bytes. The first sector always ends with 55 AA.*

At byte four hundred forty-six the list of partitions begins. Each entry is sixteen bytes long, and there is room for four of them. And the sector always ends with two bytes, fifty-five and AA. Investigators read a damaged disk at this level, byte by byte, and so will we, in the part about forensics.

Know your disk by its size, and your partitions by their use. In the next lesson we look at the choices that confuse everybody. Normal, LVM, encrypted, or ZFS.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Start Ubuntu from the stick and choose Try Ubuntu.
2. Open a terminal and type lsblk.
3. Find the disk inside your computer. Which name does it have, and how large is it?
4. Draw its partitions as a bar on paper. Which one is the small EFI partition?

## Check yourself

1. What is a mount point?

   - The first sector of a disk
   - The folder where a partition appears
   - The button in the installer
   - The name of the disk

   <details><summary>Answer</summary>The folder where a partition appears. Linux has one tree. A partition becomes visible in one folder of this tree.</details>

2. You want to reinstall the system and keep your files. What helps?

   - A larger swap
   - A second EFI partition
   - A separate partition for /home, not formatted
   - MBR instead of GPT

   <details><summary>Answer</summary>A separate partition for /home, not formatted. Only the partition of the system is formatted. But a backup comes first, because a wrong tick is enough.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man fstab, man lsblk
- Ubuntu documentation: Advanced disk setup
- Microsoft: UEFI/GPT-based hard drive partitions
- Linux kernel documentation: Swap and hibernation
- util-linux, include/pt-mbr.h

---

Previous: [0.7 The installer, screen by screen](../../module-0-before-the-first-class/0-07-the-installer-screen-by-screen/) · Next: [0.9 Normal, LVM, encrypted or ZFS](../../module-0-before-the-first-class/0-09-normal-lvm-encrypted-or-zfs/)
