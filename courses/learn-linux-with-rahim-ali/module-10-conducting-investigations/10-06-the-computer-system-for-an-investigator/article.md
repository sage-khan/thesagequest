# Read the First Sector Yourself

*An article to go with lesson 10.6 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim had a simple reason for this session. If you do not know how a machine starts, you can miss evidence, or destroy it. He added a second one that every investigator meets sooner or later. You will have to explain what you did to people who were not there, sometimes in a court. So his session went from the power button to the first sector of the disk, and that is what we do here, on our lab machine, Ubuntu 26.04.1, with two small image files of 64 MiB that no disk ever touches.

## One Step After Another

A machine starts like a ladder, and each rung needs the one below it.

1. The power-on self-test. The firmware checks the hardware, and beeps report errors.
2. The firmware itself, BIOS on older machines and UEFI on newer ones.
3. The firmware finds a boot loader, through the master boot record or in the EFI system partition.
4. The boot loader starts the kernel.
5. The kernel starts systemd, which starts the rest, as in lesson 4.3.

If one rung breaks, the rest never happen. In lesson 0.12, on a machine that would not start, we saw exactly that. The firmware found no boot loader and dropped to its own prompt, "UEFI Interactive Shell v2.2," with a mapping table of the NVMe disk and its two GPT partitions, and nothing more. An investigator who knows the ladder can tell from such a screen which rung failed.

## BIOS and UEFI

| | BIOS | UEFI |
|---|---|---|
| usual partition table | MBR | GPT |
| where the start code sits | the first sector | files in the EFI system partition |
| largest disk with that table | 2 TiB | far larger |
| checks what it starts | no | yes, with Secure Boot |

The first row is the usual pairing, and only that. Microsoft's GPT FAQ states that "UEFI specifies booting from either GPT or MBR," and that on an MBR disk the EFI system partition has type 0xEF (Microsoft 2017) [1]. Windows itself boots UEFI only from GPT. So read the disk before you assume the firmware from it.

Our lab machine starts with UEFI.

```
ls /sys/firmware/efi >/dev/null && echo UEFI; findmnt /boot/efi
```

It printed UEFI, and findmnt showed /boot/efi mounted from /dev/nvme0n1p1 as vfat. That folder in /sys exists only on a machine the firmware started through UEFI.

Secure Boot matters to anyone who brings a boot stick. The firmware starts only signed boot loaders, so an investigator's stick may simply be refused. Ubuntu gets through because its first program is shim. The project describes it as "a trivial EFI application that, when run, attempts to open and execute another application," and when Secure Boot refuses an unsigned second stage, shim "will then validate the binary against a built-in certificate" before it runs it (rhboot, shim README) [2].

```
ls /boot/efi/EFI/ubuntu
```

The folder held BOOTX64.CSV, grub.cfg, grubx64.efi, mmx64.efi and shimx64.efi. shimx64.efi runs first and checks GRUB before it starts it.

## Physical and Logical

Two words get mixed up in every class. A physical drive is the device, with platters or memory chips. A partition, or volume, is a part of it with its own file system. C: on Windows and /home on Linux are partitions, never the whole drive. Drives reach the machine through SATA in most desktops, NVMe for SSDs on PCI Express in most new laptops, SAS in servers, and IDE or SCSI in old machines, for which you bring the right adapter. SSDs also clean up after themselves once they have power, and lesson 10.7 shows what that means for deleted files.

The smallest unit is the sector, 512 bytes, or 4,096 on many newer drives, numbered from 0. That numbering is logical block addressing, LBA, and it replaced counting by cylinder, head and sector. Linux has left the old way behind. sfdisk "no longer provides any functionality for CHS (Cylinder-Head-Sector) addressing," and its manual adds that "CHS has never been important for Linux" (util-linux, sfdisk(8)) [3].

## Sector 0, Byte by Byte

The first sector of an MBR disk is laid out like this.

| Bytes | Size | Holds |
|---|---|---|
| 0 to 439 | 440 | the boot code |
| 440 to 443 | 4 | the disk signature |
| 444 to 445 | 2 | usually zero |
| 446 to 509 | 64 | four partition entries of 16 bytes |
| 510 to 511 | 2 | the signature 55 AA |

Each of the four entries has the same shape.

| Byte | Holds |
|---|---|
| 0 | 80 for bootable, 00 for not |
| 1 to 3, 5 to 7 | start and end in the old CHS form |
| 4 | the type, such as 83 Linux, 07 NTFS, 05 or 0F extended, EE GPT |
| 8 to 11 | the first sector, as an LBA number |
| 12 to 15 | the number of sectors |

The type codes come from Andries Brouwer's long-kept list, where 05 is "DOS 3.3+ Extended Partition," 0f is "WIN95: Extended partition, LBA-mapped," 83 is "Linux native partition" and ee is the "Indication that this legacy MBR is followed by an EFI header" (Brouwer, partition types) [4]. 07 is shared by NTFS, exFAT and a few older systems, so the type byte is a hint to check, never proof.

We made a disk file with an MBR table, a bootable Linux partition, an extended one and a logical partition inside it, and asked fdisk.

```
cd ~/disk-lab; fdisk -l disk.img | tail -5
```

It listed disk.img1, bootable, from sector 2048 to 83967, 81920 sectors, 40M, type 83 Linux. disk.img2 ran from 83968 to 131071, 47104 sectors, type 5 Extended. disk.img5 ran from 86016 to 102399, 8M, Linux. Now the same table read from the bytes.

```
hexdump -C -s 440 -n 72 disk.img
```

```
000001b8  5a 04 99 9e 00 00 80 20  21 00 83 39 34 05 00 08  |Z...... !..94...|
000001c8  00 00 00 40 01 00 00 39  35 05 05 28 20 08 00 48  |...@...95..( ..H|
000001d8  01 00 00 b8 00 00 00 00  00 00 00 00 00 00 00 00  |................|
000001e8  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
000001f8  00 00 00 00 00 00 55 aa                           |......U.|
```

At 0x1B8, byte 440, sit the four bytes of the disk signature and then two zeros. The first entry starts at 0x1BE with 80, bootable. Four bytes later comes 83, Linux, and then 00 08 00 00 and 00 40 01 00. The second entry starts at 0x1CE, and its type byte is 05, extended. The sector ends with 55 AA.

Numbers on a PC are stored with the lowest byte first. So 00 08 00 00 is 0x00000800, and 00 40 01 00 is 0x00014000.

```
echo start $((0x0800)), size $((0x00014000)) sectors
```

The shell answered "start 2048, size 81920 sectors," the same as fdisk. Sector 2048 is one MiB into the disk. The second entry reads the same way, 00 48 01 00 for a start at 83968 and 00 b8 00 00 for 47104 sectors.

Four bytes for the size also set the limit of MBR. 2 to the power 32 sectors of 512 bytes is 2,199,023,255,552 bytes, 2 TiB, one reason GPT was made.

Four entries were never enough either. One entry becomes an extended partition, which Brouwer calls "a box containing a linked list of logical partitions" [4]. Each logical partition points to the next, and Linux numbers them from 5, which is why our third partition is disk.img5.

## The Same with GPT

The second file got a GPT table with an EFI system partition and a Linux one.

```
fdisk -l gpt.img | tail -4
hexdump -C -s 446 -n 16 gpt.img; hexdump -C -s 512 -n 16 gpt.img
hexdump -C -s $((64*1024*1024-512)) -n 16 gpt.img
```

fdisk listed gpt.img1, 2048 to 34815, 16M, EFI System, and gpt.img2, 34816 to 129023, 46M, Linux filesystem. Sector 0 still holds one MBR entry, 00 00 02 00 ee ff ff ff 01 00 00 00 ff ff 01 00. Its type is EE, it starts at sector 1, and it runs for 0x0001FFFF sectors, the rest of the disk. Microsoft calls it the protective MBR, "one type 0xEE partition that spans the disk," so that old tools see "a single encompassing (possibly unrecognized) partition" and do not mistake the disk "for one that is unpartitioned" [1]. Sector 1, at byte 512, starts with the text EFI PART, the GPT header. The very last sector of the file, at 0x03FFFE00, starts with EFI PART too.

That copy at the end is a gift to an investigator. "GPT disks use primary and backup partition tables for redundancy and CRC32 fields for improved partition data structure integrity" [1]. If the start of a disk is damaged or wiped, the copy can still show where the partitions were, and lesson 10.7 uses it to repair one. Windows allows 128 partitions on GPT, since "the Windows implementation restricts this to 128 partitions" [1].

## Areas the Drive Hides

A drive can keep part of itself away from the system. The Host Protected Area, or HPA, is the classic case. hdparm -N shows two values, "the first gives the current max sectors setting, and the second shows the native (real) hardware limit for the disk," and the difference is how many sectors "are currently hidden from the operating system" (hdparm(8)) [5]. Its manual says the area "is often used by computer makers to hold diagnostic software, and/or a copy of the originally provided operating system for recovery purposes." The Device Configuration Overlay, DCO, goes further and lets a vendor switch features off so that they "will not show in the -I identify output," which --dco-identify reveals. Data can be hidden in either place, so an image of the visible sectors may not be the whole drive. Read the values, and never change them on evidence. The manual itself calls changing the maximum "VERY DANGEROUS, DATA LOSS IS EXTREMELY LIKELY."

## Every Start Leaves a Line

Linux keeps a record of every start in its journal.

| Look | You see | Lesson |
|---|---|---|
| journalctl --list-boots | every start, with first and last entry | 4.7 |
| journalctl -b -1 | the log of the start before this one | 4.7 |
| journalctl -k | what the kernel found, disks and USB | 4.3 |

The first prints "a tabular list of boot numbers (relative to the current boot), their IDs, and the timestamps of the first and last message pertaining to the boot" (systemd, journalctl(1)) [6]. -k shows "only kernel messages" and implies -b.

```
journalctl --list-boots --no-pager | tail -4
```

Our lab showed two starts, -1 from 2026-12-20 18:09:51 to 18:25:10 and 0 from 2026-12-21 16:19:55 to 2026-12-22 12:23:02, in the machine's local time. An unexpected restart on a server is worth a question, and this list is where you find one. Finally, the two image files were removed, and ls answered that ~/disk-lab no longer existed.

## Exercises

Allow forty minutes, in a virtual machine.

1. Make a 64 MiB file with truncate and give it an MBR table of three partitions with sfdisk or fdisk.
2. Read sector 0 with hexdump -C -s 440 -n 72, and work out each first sector by hand.
3. Check your numbers against fdisk -l.
4. Make a second file with GPT, and find both copies of its header.
5. Run journalctl --list-boots on your machine and write down the last three starts.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which two bytes end a valid MBR?
   <details><summary>Answer</summary>55 AA, at bytes 510 and 511.</details>
2. In an entry, bytes 8 to 11 read 00 08 00 00. Where does the partition start?
   <details><summary>Answer</summary>Read backwards, 0x800, which is sector 2048, one MiB in.</details>
3. Why does a GPT disk carry an MBR entry of type EE?
   <details><summary>Answer</summary>So that old MBR tools see one partition over the whole disk and do not treat it as empty.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim wanted his students to know each rung of the start and to read the partition table with their own eyes, because a tool's summary is only as good as the tool. Hence the hexdump. In the next lesson we take file systems apart the same way, and see what deleting really does.

## References

1. Microsoft, 7 June 2017, "Windows and GPT FAQ," Microsoft Learn, https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/windows-and-gpt-faq?view=windows-11. Accessed 22 December 2026.
2. rhboot, "shim, a first-stage UEFI bootloader," README, https://github.com/rhboot/shim. Accessed 21 December 2026.
3. util-linux, "sfdisk(8): display or manipulate a disk partition table," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/sfdisk.8.html. Accessed 22 December 2026.
4. Brouwer, A., "List of partition identifiers for PCs," https://www.win.tue.nl/~aeb/partitions/partition_types-1.html. Accessed 22 December 2026.
5. hdparm, "hdparm(8): get/set SATA/IDE device parameters," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/hdparm.8.html. Accessed 22 December 2026.
6. systemd, "journalctl(1): print log entries from the systemd journal," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/journalctl.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
