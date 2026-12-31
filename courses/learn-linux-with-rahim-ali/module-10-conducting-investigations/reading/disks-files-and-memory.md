# Disks, File Systems and Memory

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). Goes with lessons [10.6](../10-06-the-computer-system-for-an-investigator/), [10.7](../10-07-file-systems-by-hand/), [10.8](../10-08-the-hex-exercise/) and [10.9](../10-09-memory/).

Rahim's reason for the sessions behind lessons 10.6 to 10.9 was simple. If you do not know how a machine starts, how a disk is
laid out and where memory keeps its secrets, you can miss evidence, or destroy it, and you will not be able to explain your
findings to anyone else. This reading goes through every point of those sessions at the level of the bytes, with the numbers you
need when you open a disk in a hex viewer.

## From Power to Prompt

When a computer is switched on, the firmware runs the power-on self-test (POST), which checks the processor, memory and devices,
and then looks for something to start. Old PCs used the BIOS, which reads the first sector of the boot disk and runs the small
program in it. Newer PCs use UEFI, which understands partitions and file systems itself, reads a boot program from the EFI
system partition (a FAT32 partition) and can check its signature first, which is Secure Boot. Lesson 4.3 follows the rest of the
ladder on Linux, from GRUB to the kernel to systemd.

## The First Sector

On a disk with an MBR (master boot record) partition table, the first sector of 512 bytes is laid out like this:

| Offset (decimal) | Length | What it holds |
|---|---|---|
| 0 | 446 | boot code, with a four-byte disk signature at offset 440 |
| 446 | 64 | four partition entries of 16 bytes each |
| 510 | 2 | the signature `55 AA` |

Each 16-byte entry holds a status byte (`80` for the bootable partition), the start and end in the old cylinder-head-sector
form, a type byte (`83` Linux, `07` NTFS or exFAT, `0C` FAT32 with LBA, `82` Linux swap, `EE` a protective entry for GPT), and,
in little-endian order, the first sector and the number of sectors. The type codes are only labels; a partition marked `07` may
hold anything, which is why tools such as `mmls` and `file -s` are used to check what is really there.

Older disks were addressed by cylinder, head and sector (CHS), which tied the address to the geometry of the platters and ran
out at about 8 GB. Logical block addressing (LBA) simply numbers the sectors from 0, and every modern tool works in LBA.

GPT (the GUID partition table) keeps a protective MBR in sector 0, so that old tools see one partition of type `EE` and leave the
disk alone. Sector 1 holds the GPT header, which starts with the text `EFI PART`, and the partition entries follow, usually 128
entries of 128 bytes. A backup copy of the header sits in the last sector of the disk and the backup entries just before it. When
the first sectors of a disk have been wiped, that backup is the first thing to look for; `gdisk` can rebuild the table from it,
and `testdisk` can search the whole disk for the signatures of file systems and propose a new table.

## Interfaces and Hidden Areas

Disks reach the computer over IDE (parallel ATA, flat ribbon cables, older machines), SATA, SAS (servers), NVMe (solid-state
drives directly on the PCI Express bus) and USB. A write blocker has to match the interface, which is why a forensic lab keeps
one for each.

Two areas of an ATA disk can hide from the operating system. The host protected area (HPA) is space at the end of the disk that
the firmware reports as not there; vendors put recovery tools in it, and so can anyone else. A device configuration overlay (DCO)
can make the disk report itself smaller still. `hdparm -N /dev/sdX` shows whether the visible size is smaller than the real one,
and `hdparm --dco-identify` reads the overlay. An image taken without checking may miss both.

## SSDs Forget on Purpose

A solid-state drive cannot overwrite a block in place; it writes new data to an empty block and marks the old one as stale.
With TRIM, the operating system tells the drive which blocks no longer hold files, and the drive's garbage collection erases them
in its own time. For the investigator that means a deleted file on an SSD may be gone minutes later, even if nobody touched the
machine, and an image taken today can differ from one taken tomorrow. On Ubuntu the `fstrim.timer` unit runs `fstrim` once a week;
`systemctl status fstrim.timer` shows it. Image SSDs early, and say in the report that recovery of deleted data was limited by TRIM.

## Sectors, Clusters and FAT

A sector is the smallest unit a disk reads, 512 bytes on most disks, 4,096 on newer ones. A file system hands out space in
clusters (blocks on Linux), groups of sectors such as eight sectors of 512 bytes, 4 KB. A file of 100 bytes still takes one
whole cluster.

FAT keeps its settings in the first sector of the volume, the volume boot record. The fields you read by hand are these:

| Offset (decimal) | Length | Field |
|---|---|---|
| 11 | 2 | bytes per sector |
| 13 | 1 | sectors per cluster |
| 14 | 2 | reserved sectors before the first FAT |
| 16 | 1 | number of FATs, usually 2 |
| 36 | 4 | on FAT32, sectors per FAT |
| 44 | 4 | on FAT32, the first cluster of the root folder |
| 510 | 2 | `55 AA` |

The file allocation table itself is a list with one entry per cluster, and each entry gives the next cluster of the same file,
so a file is a chain through the table, ending in an end-of-file mark. A folder is a list of 32-byte entries, each holding the name, the
attributes, times, the first cluster (offset 26, with the high half at offset 20 on FAT32) and the size (offset 28). When a file
is deleted, FAT replaces the first byte of its name with `E5` and frees its chain, but leaves the data and most of the entry.
If the file was stored in one unbroken run, you can still find it from its first cluster and its size, which is what lesson
10.7 does by hand. All the numbers are stored little-endian, the lowest byte first, so the bytes `00 02` mean 512.

The space between the end of a file and the end of its last cluster is file slack. It may hold the remains of an older file
that used the cluster before, and on old systems it could even hold bits of memory written with the file (RAM slack).

## NTFS and Its Master File Table

NTFS keeps everything about every file in the master file table ($MFT), itself a file, in records of normally 1,024 bytes that
begin with the text `FILE`. The first records describe the file system itself ($MFT, its mirror $MFTMirr, $LogFile, $Volume,
the root folder and others). Each record is a list of attributes, each with a type number:

- `0x10` $STANDARD_INFORMATION, with four times and the flags;
- `0x30` $FILE_NAME, the name and the parent folder, with four more times;
- `0x80` $DATA, the content, or the list of clusters that hold it;
- `0x100` $LOGGED_UTILITY_STREAM, used by the encrypting file system among others.

A file of a few hundred bytes fits inside its own MFT record and has no clusters at all. A file can carry more than one $DATA
attribute; the extra, named ones are alternate data streams. Windows uses one, `Zone.Identifier`, to remember that a file came
from the internet, and malware has used them to hide. On Linux the `ntfs-3g` driver can show them as extended attributes.

Two sets of times, in $STANDARD_INFORMATION and in $FILE_NAME, are worth comparing. Tools that fake a file's times usually
change only the first set.

## ext4, Inodes and Times

Linux file systems such as ext4 keep the details of a file in an inode (lessons 10.7 and 13.3 read them), and a folder only maps names to inode
numbers. One inode can have several names, hard links, and is freed only when the last one goes. `stat` shows four times, namely the
last access (atime), the last change of the content (mtime), the last change of the inode (ctime, which a user cannot set
back), and on ext4 the birth time (crtime). ext4 is journaled, so changes are written to the journal before the file system, and
the journal can keep traces of files that are gone.

Hashes tie an image to its source. MD5 and SHA-1 are still printed by many tools, but collisions have been made for both, two
different files with the same hash; SHA-256 is the safe choice, with MD5 beside it only for comparing with older records.

## When Deleting Leaves Traces

`shred` overwrites a file in place and can then remove it. On a journaled, copy-on-write or log-structured file system, on a
RAID, in a snapshot or on an SSD, the old data may still exist elsewhere, as the manual page itself warns. With `-u`, `shred`
also renames the file several times before removing it, so the journal and the folder may still show a run of names made of
zeros, which is itself a sign that someone used a wiping tool.

A partition can also hold more than one file system, for instance a small FAT file system hidden in the unused space behind an
ext4 one, so look for file system signatures in the whole image, not only where the partition table says.

Servers often keep data on RAID. RAID 1 mirrors two disks, so each image alone is complete. RAID 0 stripes data across disks and
RAID 5 adds parity, so their images have to be assembled in the right order and with the right stripe size, on Linux with
`losetup` for each image and `mdadm --assemble --readonly`, before any file system appears.

## Memory as Evidence

Memory holds what the disk never sees, such as the running processes and their command lines, open network connections, decrypted data,
keys and passwords in use, and commands typed into a shell that never wrote its history. It is lost at power-off, which is why it
comes first in the order of volatility.

Memory is built from modules of DDR (double data rate) memory, now in its fifth generation. The processor runs the kernel in a
privileged mode and ordinary programs in user mode, and each program sees its own virtual address space, mapped by the kernel
to physical memory. When memory runs short, pages go to swap on Linux or to `pagefile.sys` on Windows. A hibernating machine
writes all of its memory to disk, into `hiberfil.sys` on Windows or into the swap space on Linux, so swap and hibernation files
are a second chance at memory. A crash dump (`MEMORY.DMP` on Windows, a `kdump` capture on Linux) is another.

On Linux, memory is captured with a tool such as AVML, a single program run as root, or LiME, a kernel module, and written to
your own media; lesson 10.9 takes the memory of a virtual machine from outside instead. Volatility 3 reads the image, but it needs a symbol table for the exact kernel, built with `dwarf2json` from the
kernel's debug package (lesson 10.9 does this). The plugins used most on Linux are `linux.pslist` and `linux.pstree` for
processes, `linux.bash` for typed commands, `linux.sockstat` for connections, `linux.lsof` for open files, `linux.envars` for
environments, `linux.lsmod`, `linux.hidden_modules` and `linux.check_modules` for kernel modules, `linux.malfind` for memory
regions that look like injected code, `linux.elfs` for the programs mapped into each process, and `linux.tty_check` for hooked
terminals. Volatility 2 used profiles and `imageinfo`; Volatility 3 replaced both with symbol tables.

SANS teaches memory analysis as six steps, and they work on Linux as well as on Windows:

1. Find processes that do not belong, by name, path, parent, user or start time.
2. Look at what each suspicious process has loaded and opened.
3. Review the network connections and listening ports.
4. Look for code injected into other processes.
5. Check for signs of a rootkit, such as modules or processes hidden from the usual lists.
6. Dump the suspicious processes and modules for analysis, on an isolated machine.

## Sources

- Microsoft, FAT32 File System Specification (fatgen103), for the boot record and directory entry offsets.
- Microsoft Learn, Master File Table; Linux kernel documentation, NTFS3, for the MFT records and attributes.
- UEFI Specification, chapter on the GUID partition table; Microsoft, Windows and GPT FAQ.
- GNU coreutils, `shred` manual page; util-linux, `fstrim` manual page; `hdparm` manual page.
- RFC 3227, Guidelines for Evidence Collection and Archiving.
- Volatility 3 documentation, Linux plugins and symbol tables; SANS, Memory Forensics Cheat Sheet.
