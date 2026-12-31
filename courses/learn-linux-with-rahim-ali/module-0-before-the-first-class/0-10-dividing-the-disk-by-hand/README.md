# 0.10 Dividing the disk by hand

*Manual installation, Windows beside Linux, and the mistakes that cost people their files*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Before you begin

In this lesson you decide about every partition yourself. You need it when there are files on the disk that must stay, or when Windows lives there too. First, copy your files to another disk. And open a few of them there, because a copy that you have never opened is only a hope.

**Before you touch a partition**

1. Copy your files to another disk, and open two or three of them there.
2. Unplug every other USB disk and stick that you do not need.
3. Write down the size of the disk that you want to use.

Unplug every disk and every stick that you do not need. What is not connected cannot be erased.

And write down the size of the disk that you want to use.

## The list of disks

On the page about the disk, choose manual installation.

![Manual installation. You say what happens to every partition.](images/man-10-disk.png)

*Manual installation. You say what happens to every partition.*

You see all disks in one list.

![All disks in one list. The size tells you which one is yours. sda is the installer stick. It stands first, and it is already selected. Do not touch it. nvme0n1 is the disk inside the computer. Below it you see free space. Plus adds a partition, minus removes one. New partition table empties the whole disk.](images/man-11-partitions.png)

*All disks in one list. The size tells you which one is yours. sda is the installer stick. It stands first, and it is already selected. Do not touch it. nvme0n1 is the disk inside the computer. Below it you see free space. Plus adds a partition, minus removes one. New partition table empties the whole disk.*

Now look carefully. The first line is sda. In our computer this is not the disk. It is the installer stick, and it is already selected. The real disk stands below it. We know it by its size. There it is, with free space. Under the list there are some buttons. Plus adds a partition, minus removes one. And this one, new partition table, sounds harmless. It empties the whole disk.

## Making the partitions

Start at the bottom, with the device for the boot loader. The list begins with the stick again, so choose the disk inside the computer.

![Device for the boot loader. The list begins with the stick again. Choose the disk inside the computer. The small EFI partition has appeared by itself. You do not have to make it.](images/man-14-boot-device.png)

*Device for the boot loader. The list begins with the stick again. Choose the disk inside the computer. The small EFI partition has appeared by itself. You do not have to make it.*

And look what happens. The small EFI partition has appeared by itself. Now select the free space and press plus. Give it a size, take the type ext4, and the mount point slash. This is where the system will live.

![The partition for the system. A size, the type ext4, and the mount point slash. Now the slash is in the list, and Next can be pressed.](images/man-17-root-filled.png)

*The partition for the system. A size, the type ext4, and the mount point slash. Now the slash is in the list, and Next can be pressed.*

The slash is the only partition that you must make yourself. As soon as it is there, you can go on. If you like, add a swap partition, and one for home with the rest of the disk.

![EFI, slash, swap and home. The last one takes the rest of the disk.](images/man-21-all-partitions.png)

*EFI, slash, swap and home. The last one takes the rest of the disk.*

One small tick needs your full attention. Format erases the partition. A new partition needs it. But an old home, or a Windows partition, must never have it.

> **The tick under Format erases the partition**  
> A new partition needs it. An old /home or a Windows partition must never have it.

Then comes the last page. Read every line. The partition with your files must say unchanged.

![Read every line. Your own files must be on a line that says Unchanged.](images/man-22-review-end.png)

*Read every line. Your own files must be on a line that says Unchanged.*

## Beside Windows

Do you want to keep Windows? Make a backup, and start Windows once more, to see that it is well.

**Windows on the same computer**

1. Back up, and start Windows once more to see that it is well.
2. Turn BitLocker off, wait until the disk is fully decrypted, and keep the recovery key.
3. Turn off fast startup, then shut Windows down completely.
4. Choose Install alongside, and look which partition it wants to shrink.

Turn BitLocker off and wait until the disk is fully decrypted. Keep the recovery key on paper. Turn off fast startup. With it, Windows does not shut down fully. It saves part of itself to the disk, and keeps the disk marked as in use. Then the installer offers to install alongside Windows. It takes the largest partition, and that can be the one with your photos. So look first. And if there is room for a second disk, give Linux its own. It is the calmest way.

> **One disk for Windows, one for Linux**  
> If your computer has room for a second disk, this is the calmest way. Neither system stands on the other one's floor.

## The mistakes

These are the mistakes that cost people their files. Erase disk does not remove only the old Ubuntu. It removes everything.

**Where people lose their files**

| What they did | What they thought | What to do instead |
|---|---|---|
| Erase disk | It removes only the old Ubuntu | It removes everything. Use Manual to keep a part |
| Took the first disk in the list | The first one is mine | Compare the size. Unplug the others |
| New partition table | It shows a new table | It empties the disk. Only for an empty disk |
| Ticked Format on /home | It is needed to use it | Leave the tick away. Set only the mount point |
| Pressed Install quickly | I can go back later | Back is free only before Install |

The first disk in the list is not always yours. Compare the size. A new partition table is only for an empty disk. To use your old home again, set its mount point and leave format empty. And after install, there is no way back.

## The wrong disk

Investigators fear the same mistake. If they mix up the two disks during a copy, the copy goes onto the evidence, and the evidence is gone. So before anything is written, they ask lsblk for the model and the serial number of each disk, and they write both into their notes.

![Model and serial number. They go into the notes before anything is written.](images/thread-01-ident.png)

*Model and serial number. They go into the notes before anything is written.*

The size first, then the tick, then the last page. Three looks, and your files are safe.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. In a virtual machine, choose Manual installation.
2. Set the boot loader device and watch the EFI partition appear.
3. Make a partition of 30 GB with ext4 and the mount point /.
4. Make a second one with the mount point /home from the rest.
5. Go to the last page, and read it. Then press Back.

## Check yourself

1. You reinstall and want to keep the files in /home. What do you do with that partition?

   - Delete it and make it again
   - Set the mount point /home, and leave Format empty
   - Set the mount point /home, and tick Format
   - Nothing, the installer knows it

   <details><summary>Answer</summary>Set the mount point /home, and leave Format empty. Format erases. Without the mount point the new system would not use it.</details>

2. The list shows sda with 32 GB and nvme0n1 with 500 GB. Your laptop has 500 GB. What is sda?

   - The laptop's disk
   - A copy of the disk
   - Most likely your USB stick
   - The memory

   <details><summary>Answer</summary>Most likely your USB stick. The size tells you. This is why you write it down before you start.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu documentation: Install Ubuntu Desktop
- Ubuntu documentation: Advanced disk setup
- Microsoft: Fast startup, BitLocker
- the installer itself, version 26.04.1
- NIST SP 800-86, section 4.2.2
- man lsblk

---

Previous: [0.9 Normal, LVM, encrypted or ZFS](../../module-0-before-the-first-class/0-09-normal-lvm-encrypted-or-zfs/) · Next: [0.11 The first ten minutes](../../module-0-before-the-first-class/0-11-the-first-ten-minutes/)
