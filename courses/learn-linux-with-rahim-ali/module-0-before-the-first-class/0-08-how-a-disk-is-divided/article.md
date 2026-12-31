# A House With Many Rooms

*An article to go with lesson 0.8 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

In the last lesson we walked past the disk page of the installer without touching it. That page uses a handful of words that nobody explains to beginners, and then asks them to make a decision that can erase their photos. Rahim's answer is to stop and learn the words first.

He starts with a picture worth borrowing. Think of the disk as a house, and of the partitions as its rooms. You can repaint one room and leave the others alone. Tear down the house, and every room goes with it.

## Three Floor Plans

A new disk is one empty space. Most disks you meet have already been divided.

| Disk | What is on it |
|---|---|
| new | one empty space |
| a typical Windows laptop | a small partition for starting, a large one you know as drive C, and one for recovery |
| Ubuntu, when you let it decide | a small partition for starting, and one large partition for everything else |

On our lab machine, the plain Ubuntu install on a 60 GB disk gave exactly two partitions. One was the starting partition of 1 GB, the other held everything else at 58.9 GB. That simplicity is a feature. There is nothing to size wrongly.

## The Map at the Front Door

At the start of every disk lies a list of its partitions, a map of the rooms. There are two kinds of map.

The older one is called MBR, for master boot record. Microsoft's own FAQ is blunt about its limit. "MBR disks support only four partition table entries", and anything beyond four needs a workaround called an extended partition (Microsoft, learn.microsoft.com, 2017) [1]. The lesson adds a second limit, disks of up to two terabytes, which was huge once and is ordinary now.

The newer one is GPT, the GUID partition table. It has room for far more partitions, and Windows alone allows 128 [1]. More useful for us, GPT keeps two copies of its map. Microsoft's FAQ notes that GPT disks "use primary and backup partition tables for redundancy", with checksums to catch damage [1]. If the map at the front is damaged, the copy at the back of the disk is still there.

Microsoft's current disk guide confirms that second limit by implication. It says most computers use GPT, which "is more robust and allows for volumes larger than 2 terabytes (TB)" (Microsoft, learn.microsoft.com, 2025) [2]. Nearly every computer you can buy today starts from it, so take GPT.

## One Tree, No Letters

Here Linux and Windows part ways. Windows gives each partition a letter, C, D, E. Linux has no drive letters at all. It hangs every partition into one tree of folders, and the place where a partition hangs is called its mount point.

- The large partition is mounted at `/`, the root. It holds the system, and most folders are simply part of it.
- The small starting partition is mounted deeper in the tree, at `/boot/efi`. Open that folder and you are on a different partition without noticing.
- `/home`, where your own files live, may sit on the large partition or on one of its own.

The list of what hangs where lives in a file called `/etc/fstab`. Its second field is, in the manual's words, "the mount point (target) for the filesystem" (util-linux, man7.org) [3].

## Which Rooms Do You Need?

The lesson gives a short list, and I add the reasons.

| Partition | Size | Why |
|---|---|---|
| EFI system partition, `/boot/efi` | about 1 GB, made by the installer | the firmware starts from here |
| root, `/` | 50 GB or more | the system and every program |
| `/home` | the rest, if you want it separate | your own files |
| swap | often none | room for memory pages when memory runs out |

The EFI system partition must be FAT32, and Microsoft's minimum is 200 MB on most disks (Microsoft, learn.microsoft.com, 2022) [4]. Ubuntu makes it larger, about 1 GB, and does it for you.

For root, Ubuntu asks for at least 25 GB (Canonical, ubuntu.com, 2026) [5]. Rahim's advice is fifty or more, because programs and updates grow. That figure is a working rule from our lab, and no document sets it.

Swap is a place where Linux parks parts of memory when memory is full. It is not a folder. The normal Ubuntu install uses a swap file instead of a partition; on our lab machine it was `/swap.img`, 4 GB. So you often have no swap partition at all, and that is fine.

## One Room or Two?

This is the one real decision on the page.

With one large partition, there is nothing to decide and no room can run out of space while another stands empty. For most people this is right.

With a separate `/home`, you can later install a new system over `/` and keep your files, provided you do not format `/home`. The price is that you must guess the sizes today.

Neither of them is a backup. A backup is on another disk, and lesson 0.11 sets one up.

## What Is Your Disk Called?

Last, the names. Linux names a disk after the kind of connection it uses.

| Name | What it is |
|---|---|
| `sda`, `sdb`, `sdc` | first, second and third disk on the SCSI layer, which covers SATA disks and USB sticks |
| `sda1`, `sda2` | partitions 1 and 2 of `sda` |
| `nvme0n1` | the first fast NVMe disk found in many new laptops |
| `nvme0n1p2` | its second partition |

The kernel's own device list gives `/dev/sda` as the "First SCSI disk whole disk", `/dev/sdb` as the second, and so on (Linux kernel documentation, docs.kernel.org) [6].

Those names can change. Plug in another stick and what was `sdb` may become `sdc`. So Linux writes a long identifier into each file system, the UUID, and uses that to find it. The `fstab` manual recommends exactly this, "as device names are often a coincidence of hardware detection order, and can change when other disks are added or removed" (util-linux, man7.org) [3].

One more trap from our lab. The installer counts in gigabytes of 1,000 megabytes, while `lsblk` counts in gibibytes of 1,024. A partition the installer called 30.00 GB showed up afterwards as 27.9G. Nothing went missing; the units differ.

## Exercises

These change nothing. Allow fifteen minutes.

1. Start Ubuntu from the stick and choose to try it. Open a terminal with Ctrl+Alt+T.
2. Type `lsblk`. It lists block devices, meaning disks and their partitions, and only looks (util-linux, man7.org) [7]. Add `-e 7` to hide the many `loop` lines of snap packages.
3. Pick out the disk of your computer by its size. Note its name.
4. On paper, draw its partitions as rooms, with their sizes.
5. Mark which one is the starting partition, which one holds Windows, and which one is recovery.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What is a mount point?
   <details><summary>Answer</summary>The folder where a partition appears in the tree. For the root partition it is `/`.</details>
2. You want to install the system again and keep your files. What helps?
   <details><summary>Answer</summary>A separate `/home` that you do not format. And a backup before you start, because one wrong tick is enough.</details>
3. Why does Linux find partitions by UUID instead of names like `sdb1`?
   <details><summary>Answer</summary>Names depend on the order in which disks are found and can change when you plug in another stick. The UUID stays with the file system.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Know your disk by its size, and your partitions by their use. The next lesson takes the choices that confuse everybody, normal, LVM, encrypted or ZFS.

## References

1. Microsoft, 7 June 2017, "Windows and GPT FAQ," Microsoft Learn, https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/windows-and-gpt-faq?view=windows-11. Accessed 20 December 2026.
2. Microsoft, 24 June 2025, "Initialize new disks," Microsoft Learn, https://learn.microsoft.com/en-us/windows-server/storage/disk-management/initialize-new-disks. Accessed 20 December 2026.
3. util-linux, "fstab(5): static information about the filesystems," Linux manual pages, https://man7.org/linux/man-pages/man5/fstab.5.html. Accessed 20 December 2026.
4. Microsoft, 1 July 2022, "UEFI/GPT-based hard drive partitions," Microsoft Learn, https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/configure-uefigpt-based-hard-drive-partitions?view=windows-11. Accessed 20 December 2026.
5. Canonical, 15 October 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.
6. Linux kernel documentation, "Linux allocated devices," docs.kernel.org, https://docs.kernel.org/admin-guide/devices.html. Accessed 21 December 2026.
7. util-linux, "lsblk(8): list block devices," Linux manual pages, https://man7.org/linux/man-pages/man8/lsblk.8.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
