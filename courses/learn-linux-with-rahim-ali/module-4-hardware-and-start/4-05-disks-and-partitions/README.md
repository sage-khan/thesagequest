# 4.5 Disks and partitions

*Partition a USB stick, format it, and mount it*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Names and sizes

In this class, Rahim had everyone remake their USB stick. First, the names.

Every disk gets a name under slash dev.

**What the disk names mean**

| Name | What it is |
|---|---|
| sda, sdb, sdc | SATA and USB disks, in the order found |
| sda1, sda2 | partitions on the first one |
| nvme0n1 | the first NVMe disk |
| nvme0n1p1 | its first partition |
| hda, hdb | old IDE names, no longer used |

His notes said s d means the USB stick. In fact it means any disk the kernel drives as SCSI, including SATA and USB. NVMe disks have names of their own, and the old h d names are gone. We plugged a stick into our lab machine.

![The stick we just plugged in. USB, and still it is called sda. The system disk is NVMe.](images/usb-02-after.png)

*The stick we just plugged in. USB, and still it is called sda. The system disk is NVMe.*

And the main disk shows its other name. Then he asked the class how big a sector is.

![2 GiB in 4,194,304 sectors. Each sector is 512 bytes.](images/usb-03-empty.png)

*2 GiB in 4,194,304 sectors. Each sector is 512 bytes.*

Read it off the screen. Multiply the sectors by the bytes, and divide by one thousand and twenty-four three times. He also asked why a disk carries an EFI partition.

## Partitions with fdisk

Now the stick. Make sure you have the right name first.

![fdisk changes nothing until you write.](images/usb-05-first.png)

*fdisk changes nothing until you write.*

We start with an empty table.

![o starts a new, empty MBR table.](images/usb-05-first.png)

*o starts a new, empty MBR table.*

Then the first partition. Rahim did the arithmetic in sectors. Writing plus one G is simpler.

![Primary, number 1, start at sector 2048, size +1G. 1 GiB, type Linux.](images/usb-05-first.png)

*Primary, number 1, start at sector 2048, size +1G. 1 GiB, type Linux.*

The fdisk listing confirms it. A second partition, for the rest.

![The second one takes the rest. Enter twice keeps the defaults.](images/usb-07-print.png)

*The second one takes the rest. Enter twice keeps the defaults.*

And a look at the table.

![p prints the table. Both are type 83, Linux.](images/usb-07-print.png)

*p prints the table. Both are type 83, Linux.*

To change a type, fdisk wants a code in hex. In class he gave 07. For FAT32 the code is c.

![Type 7 is NTFS or exFAT. Type c is FAT32. 83 is Linux, the default.](images/usb-16-types.png)

*Type 7 is NTFS or exFAT. Type c is FAT32. 83 is Linux, the default.*

Linux partitions get eighty-three. So we change the first partition.

![t, partition 1, type c. a sets the boot flag on partition 1.](images/usb-10-final.png)

*t, partition 1, type c. a sets the boot flag on partition 1.*

Then the boot flag, as he showed. Print again to check.

![The star under Boot, and the new type.](images/usb-10-final.png)

*The star under Boot, and the new type.*

And write.

![w writes the table to the stick. Only now has anything changed.](images/usb-11-write.png)

*w writes the table to the stick. Only now has anything changed.*

A word on that flag.

## File systems

The partitions exist, but they are still empty.

We make FAT32 on the first and ext4 on the second, both with sudo. Then lsblk shows both of them.

![vfat, version FAT32, with the label we gave it. ext4 on the second partition.](images/usb-14-lsblkf.png)

*vfat, version FAT32, with the label we gave it. ext4 on the second partition.*

And the second. Mount it, and it is ready to use.

![Mounted on /mnt: 989 MB of room, almost all free.](images/usb-15-mount.png)

*Mounted on /mnt: 989 MB of room, almost all free.*

Two things from his class need an update.

## A disk as evidence

In forensics, the disk you investigate is evidence. Nothing may be written to it.

First, write down which disk it is, by its model and its serial number.

![Model and serial: this exact disk goes into the notes.](images/thread-01-ident.png)

*Model and serial: this exact disk goes into the notes.*

Then tell the kernel to make it read-only, and check.

![Read-only, set in the kernel. 1 means read-only.](images/thread-02-setro.png)

*Read-only, set in the kernel. 1 means read-only.*

One means read-only. Now even root cannot write to it.

![Even root cannot write now.](images/thread-03-refused.png)

*Even root cannot write now.*

And lsblk shows the same.

![lsblk shows it too: RO 1.](images/thread-04-ro.png)

*lsblk shows it too: RO 1.*

Do this before mounting. Rahim's forensics kit also asked for a working hardware write blocker.

## Your turn

Now a spare stick of your own. One with nothing you need on it.

A short check. A disk has four million, one hundred and ninety-four thousand, three hundred and four sectors of five hundred and twelve bytes. How big is it?

Two gibibytes. You typed n, t and a in fdisk, then quit with q. What changed?

Nothing. Check the name, then write. Next, processes.

## Your turn

1. Plug it in and find its name, model and serial with lsblk.
2. Check twice that it is the stick, not your disk.
3. With sudo fdisk, make two partitions and set the first to type c.
4. Write, then make FAT32 on the first and ext4 on the second.
5. Mount the second one, copy a file in, and unmount it.

## Check yourself

1. A disk has 4,194,304 sectors of 512 bytes. How big is it?

   - 512 MiB
   - 1 GiB
   - 2 GiB
   - 4 GiB

   <details><summary>Answer</summary>2 GiB. 4,194,304 times 512 is 2,147,483,648 bytes. Divide by 1024 three times: 2 GiB.</details>

2. You typed n, t and a in fdisk, then pressed q. What changed on the disk?

   - everything
   - only the type
   - nothing
   - only the boot flag

   <details><summary>Answer</summary>nothing. fdisk keeps changes in memory. Only w writes them.</details>

## Sources

- man fdisk, mkfs.fat (Ubuntu manpages)
- docs.kernel.org: devices, ntfs3
- kernelnewbies: Linux 5.15
- GNU GRUB manual: BIOS installation
- Wikipedia: Master boot record
