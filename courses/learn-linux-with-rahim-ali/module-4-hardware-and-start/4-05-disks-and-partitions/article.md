# Check the Name, Then Write

*An article to go with lesson 4.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

In this class Rahim had everyone remake their USB stick. Partitions, types, a boot flag, a file system, a mount. We did the same on our lab machine, with a 2 GB stick that existed only as a file and was thrown away afterwards, and the system disk was never touched. One habit runs through all of it, and it is the title of this article. A partition tool will wipe whichever disk you name, so name the right one.

## What the Names Mean

Every disk gets a name under `/dev`.

| Name | What it is |
|---|---|
| sda, sdb, sdc | SATA and USB disks, in the order the kernel finds them |
| sda1, sda2 | partitions on the first one |
| nvme0n1 | the first NVMe disk |
| nvme0n1p1 | its first partition |
| hda, hdb | old IDE names, not seen on a current Ubuntu machine |

His notes said `sd` means the USB stick. The kernel's own list of devices files `/dev/sda` under "SCSI disk devices", with "First SCSI disk whole disk" as its description (Linux kernel documentation, Linux allocated devices) [1]. SATA and USB disks are driven through that SCSI layer, so they share the name. The same list keeps `/dev/hda` under the old "MFM, RLL and IDE hard disk" interface [1].

```
lsblk -o NAME,SIZE,TYPE,TRAN,MODEL
```

We plugged the stick into the lab machine and it came up as `sda`, transport USB. The main disk showed its other name, `nvme0n1`.

## How Big Is a Sector

Then he asked the class how big a sector is.

```
sudo fdisk -l /dev/sda
echo $(( 4194304 * 512 ))
echo $(( 4194304 * 512 / 1024 / 1024 / 1024 ))
```

fdisk reported 4,194,304 sectors of 512 bytes. Multiply them and you get 2,147,483,648 bytes. Divide by 1024 three times and you get 2, so the stick holds 2 GiB.

He also asked why a disk carries an EFI partition at all. A UEFI machine starts from a small FAT partition, as lesson 4.3 showed, which is why the installer made one when we set up the lab. His notes added that GPT cannot start an old BIOS machine. It can. The GRUB manual describes a small "BIOS Boot Partition" on a GPT disk for exactly that case (GNU GRUB manual, BIOS installation) [2].

## Partitions with fdisk

Make sure you have the right name first. Then open the stick.

```
sudo fdisk /dev/sda
```

fdisk greets you with the most useful sentence in this lesson. "Changes will remain in memory only, until you decide to write them. Be careful before using the write command." Inside, each command is a single letter.

1. `o` starts a new, empty MBR table.
2. `n`, then `p` for primary, number 1, first sector 2048, and `+1G` for the size. Rahim did this arithmetic in sectors. `+1G` is simpler.
3. `n` again for the second partition. Enter twice keeps the defaults, so it takes the rest.
4. `p` prints the table. Both are type 83, Linux.
5. `t`, partition 1, type `c`.
6. `a`, partition 1, sets the boot flag.
7. `p` once more to check, then `w` to write.

Only at `w` has anything changed on the stick. Until then `q` leaves and the disk is as it was.

The type is a code in hex, and here the class notes were off. Rahim gave `07` for FAT32. In util-linux's own table `0x07` is "HPFS or NTFS or QNX or exFAT", and FAT32 is `0x0b`, or `0x0c` for its LBA form, both named W95 FAT32 there (util-linux, pt-mbr.h) [3]. fdisk's list shows the same, type 7 for NTFS or exFAT and type c for FAT32. So `c` is the right choice for this stick.

## A Word on That Flag

The boot flag only matters to old MBR boot code. The encyclopaedia entry on the master boot record describes that code as "instructions to identify the configured bootable partition, then load and execute its volume boot record" (Wikipedia, Master boot record) [4]. A UEFI machine ignores the flag and looks for its EFI partition instead.

## An Empty Room Needs a Floor

A partition is an empty room. `mkfs` puts a file system in it.

```
sudo mkfs.vfat -n USBSTICK /dev/sda1
sudo mkfs.ext4 /dev/sda2
lsblk -f /dev/sda
sudo mount /dev/sda2 /mnt
df -h /mnt
```

`mkfs.vfat` makes FAT, which every computer can read. Its manual says that unless told otherwise it "will automatically select between 12, 16 and 32 bit, whatever fits better for the filesystem size" (dosfstools, mkfs.fat(8)) [5]. For our 1 GiB partition it chose FAT32, with the label we gave it. `mkfs.ext4` made the Linux file system on the second. Mounted on `/mnt`, it showed 989 MB of room, almost all free.

Two things from his class need an update. vfat is FAT with long file names, a different thing from exFAT. And NTFS no longer needs an extra package. Linux 5.15, released on 31 October 2021, "adds a new NTFS read-write implementation" (Kernel Newbies, Linux 5.15) [6]. The kernel documentation calls it a "fully functional NTFS Read-Write driver", mounted as type `ntfs3` (Linux kernel documentation, NTFS3) [7].

## A Disk as Evidence

In forensics the disk you investigate is evidence, and nothing may be written to it. Rahim's forensics lectures asked for a working write blocker in every field kit. We practised the software half on the lab machine, with an empty 1 GB disk that announced itself with the serial number EVIDENCE-01 and came up as `sda`.

```
lsblk -d -o NAME,MODEL,SERIAL,SIZE
sudo blockdev --setro /dev/sda
sudo blockdev --getro /dev/sda
lsblk -d -o NAME,RO /dev/sda
```

The first line records which disk it is, by model and serial, and both go in your notes. Then the kernel is told to treat it as read-only, and `--getro` answers 1. After that a write was refused even for root, and `lsblk` showed `RO 1`.

The order matters, and the blockdev manual says why. "The currently active access to the device may not be affected by the change. For example, a filesystem already mounted in read-write mode will not be affected" (util-linux, blockdev(8)) [8]. So set it before any mount, never after. In the field a hardware write blocker sits between the disk and the computer as well. Software alone depends on the machine you trust least in the room.

## Exercises

Use a spare USB stick with nothing on it you need. Allow thirty minutes.

1. Plug it in and find its name, model and serial with `lsblk`.
2. Check twice that it is the stick, and not your own disk.
3. With `sudo fdisk`, make two partitions and set the first to type `c`.
4. Write, then make FAT32 on the first and ext4 on the second.
5. Mount the second one, copy a file in, and unmount it with `sudo umount /mnt`.
6. Set the stick read-only with `blockdev --setro`, try to write to it, then set it back with `--setrw`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A disk has 4,194,304 sectors of 512 bytes. How big is it?
   <details><summary>Answer</summary>2 GiB. 4,194,304 times 512 is 2,147,483,648 bytes, and dividing by 1024 three times gives 2.</details>
2. You typed n, t and a in fdisk, then pressed q. What changed on the disk?
   <details><summary>Answer</summary>Nothing. fdisk keeps changes in memory, and only w writes them.</details>
3. Why set an evidence disk read-only before mounting it?
   <details><summary>Answer</summary>A file system already mounted read-write is not affected by blockdev --setro.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Check the name, then write. In the next lesson we look at the programs running on the machine.

## References

1. Linux kernel documentation, "Linux allocated devices (4.x+ version)," https://docs.kernel.org/admin-guide/devices.html. Accessed 21 December 2026.
2. GNU GRUB manual, section "BIOS installation," manual source docs/grub.texi, https://github.com/rhboot/grub2. Accessed 21 December 2026.
3. util-linux, "pt-mbr.h," source file, https://raw.githubusercontent.com/util-linux/util-linux/master/include/pt-mbr.h. Accessed 21 December 2026.
4. Wikipedia, "Master boot record," https://en.wikipedia.org/wiki/Master_boot_record. Accessed 21 December 2026.
5. dosfstools, "mkfs.fat(8): create an MS-DOS FAT filesystem," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/mkfs.fat.8.html. Accessed 21 December 2026.
6. Kernel Newbies, "Linux 5.15," https://kernelnewbies.org/Linux_5.15. Accessed 21 December 2026.
7. Linux kernel documentation, "NTFS3," https://docs.kernel.org/filesystems/ntfs3.html. Accessed 21 December 2026.
8. util-linux, "blockdev(8): call block device ioctls from the command line," Linux manual page, https://man7.org/linux/man-pages/man8/blockdev.8.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
