# 10.7 File systems by hand

*What deleting really does*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Clusters and FAT

This lesson takes file systems apart by hand. First, one word to get right.

> **A file system records where each file is. It hands out space in clusters**  
> A cluster is one or more sectors. Rahim kept repeating that the sector belongs to the disk, the cluster to the file system.

A FAT32 file system has three parts.

**A FAT32 file system, in order**

1. The reserved area, starting with the boot sector.
2. Two copies of the file allocation table, the FAT.
3. The data area, which holds folders and files.

Here is its boot sector, in the lab.

![A jump, then mkfs.fat, the program that formatted it. 00 02 means 512 bytes per sector, 01 one sector per cluster, and 20 00 gives 32 reserved sectors. 02 stands for two FATs, and F8 for a fixed disk. 29, then the serial number, the label EVIDENCE and the type FAT32.](images/fs-00-vbr.png)

*A jump, then mkfs.fat, the program that formatted it. 00 02 means 512 bytes per sector, 01 one sector per cluster, and 20 00 gives 32 reserved sectors. 02 stands for two FATs, and F8 for a fixed disk. 29, then the serial number, the label EVIDENCE and the type FAT32.*

These fields matter most.

**Boot sector fields worth knowing**

| Offset | Holds |
|---|---|
| 0B | bytes per sector |
| 0D | sectors per cluster |
| 0E | reserved sectors before the first FAT |
| 10 | number of FATs, normally 2 |
| 2C | the cluster of the root folder, usually 2 |
| 43 | the volume serial number |
| 47, 52 | the label, and the type name |

One of them can matter in a case.

> **The serial number is written when the drive is formatted. It can help tie a USB stick to a case**  
> Rahim's point. The label is less reliable, since it is easy to change.

Next comes the table that gives FAT its name.

> **The FAT is a chain in which each cluster of a file points to the next**  
> 0 means free. From 0x0FFFFFF8 up means the end of the file; FAT32 uses only 28 of the 32 bits.

And files can be in pieces.

> **The clusters of one file need not sit side by side**  
> That is fragmentation. The chain still finds every piece, as long as it is intact.

## An entry, and deleting it

Each file has an entry in its folder.

![One directory entry of 32 bytes holds NOTE.TXT, its times, its first cluster and its size.](images/fs-01-entry.png)

*One directory entry of 32 bytes holds NOTE.TXT, its times, its first cluster and its size.*

Thirty-two bytes, laid out like this.

**A 32-byte directory entry**

| Bytes | Holds |
|---|---|
| 0 to 10 | the name, 8 + 3 characters, in capitals |
| 11 | attributes: 01 read-only, 02 hidden, 20 archive |
| 20, 21 and 26, 27 | the first cluster, in two halves |
| 22 to 25 | time and date of the last write |
| 28 to 31 | the size in bytes |

Now we delete the file.

> **Deleting changes one byte of the name**  
> The first letter becomes E5, and the file's clusters are marked free in the FAT. The data stays until something is written over it.

And look again.

![After rm, E5 stands in place of the N. Everything else in the entry is still there. And the text of the file is still on the disk.](images/fs-02-deleted.png)

*After rm, E5 stands in place of the N. Everything else in the entry is still there. And the text of the file is still on the disk.*

Rahim taught how to bring it back.

**Bringing it back by hand, in his steps**

1. Read the first cluster and the size from the entry.
2. Read the cluster size from the boot sector.
3. Mark the clusters as used again in the FAT.
4. Put a letter back in place of E5, and write down that you chose it.
5. Do all of it on a copy, never on the evidence.

One step needs care.

> **The first letter is lost. Never present a guess as a fact**  
> Rahim warned that a wrong letter can change the meaning of a name, or bias the case.

## Slack

A small file still takes a whole block.

![On ext4, a 24-byte note takes one 4,096-byte block.](images/fs-03-slack.png)

*On ext4, a 24-byte note takes one 4,096-byte block.*

The rest has a name.

> **The space between the end of a file and the end of its cluster is slack**  
> On a used disk, Rahim pointed out, slack can still hold pieces of an older file, until it is written over.

## A lost partition table

Now we lose the partition table.

> **A lost partition table does not mean lost data**  
> The table only says where partitions start. The file systems are still there, and they can be found.

Wipe it.

![With sector 0 overwritten with zeros, there is no partition table.](images/fs-04-wipe.png)

*With sector 0 overwritten with zeros, there is no partition table.*

Find the file system.

![Search the disk for the text FAT32. It sits 82 bytes into a FAT32 boot sector, so the partition starts at sector 2048. The boot sector also gives its size in sectors.](images/fs-05-find.png)

*Search the disk for the text FAT32. It sits 82 bytes into a FAT32 boot sector, so the partition starts at sector 2048. The boot sector also gives its size in sectors.*

Write the table again.

![A new table, with the start and size we found.](images/fs-06-rebuild.png)

*A new table, with the start and size we found.*

And open it.

![Mounted read-only, the file that was not deleted is back.](images/fs-07-back.png)

*Mounted read-only, the file that was not deleted is back.*

With GPT, it is easier.

![A GPT disk with its first header destroyed. fdisk finds the copy at the end and uses it. The partition, read from the copy.](images/fs-08-gpt.png)

*A GPT disk with its first header destroyed. fdisk finds the copy at the end and uses it. The partition, read from the copy.*

And the copy can repair the original.

![fdisk reads the copy once more, then writes the table again. Listed again, with no warning, so the first copy is repaired. On evidence, do this only on an image.](images/fs-09-gptfix.png)

*fdisk reads the copy once more, then writes the table again. Listed again, with no warning, so the first copy is repaired. On evidence, do this only on an image.*

## NTFS, ext4 and SSDs

NTFS works differently.

> **In NTFS everything is a file, even the list of all files, which is the master file table, $MFT**  
> Each record is usually 1,024 bytes and starts with FILE. A damaged record says BAAD.

Here are its records.

![NTFS, at byte 3 of the boot sector. The first records of the MFT, 1,024 bytes apart, each starting with FILE.](images/fs-11-ntfs.png)

*NTFS, at byte 3 of the boot sector. The first records of the MFT, 1,024 bytes apart, each starting with FILE.*

And deleting leaves them for a while.

> **When a file is deleted, NTFS marks its record free. The record stays until it is reused**  
> Microsoft's documentation. Rahim's slide said the record is zeroed; his own lecture 7 had it right.

The ext4 file system has its own signature, and keeps names too.

![53 EF at byte 1080 is ext4's signature, the first thing a recovery tool looks for. In angle brackets stands note.txt, deleted, its name still in the folder.](images/fs-10-ext.png)

*53 EF at byte 1080 is ext4's signature, the first thing a recovery tool looks for. In angle brackets stands note.txt, deleted, its name still in the folder.*

SSDs change all of this.

> **TRIM tells an SSD which blocks are free. The drive can then erase them on its own**  
> Bell and Boddington 2010 showed SSDs destroying recoverable data with no command from the computer.

On Ubuntu, a systemd timer does that job.

![Ubuntu trims its disks once a week, last on Monday and next on Monday.](images/fs-12-trim.png)

*Ubuntu trims its disks once a week, last on Monday and next on Monday.*

So this is what you can hope to find.

**What deleting leaves behind**

| Where | Usually still there |
|---|---|
| FAT | the entry with E5, the data until overwritten |
| NTFS | the MFT record until reused, the data until overwritten |
| ext4 | the name in its folder for a while |
| SSD after TRIM | often nothing |

Then we clean up.

![The lab files removed, and sudo locked.](images/fs-13-clean.png)

*The lab files removed, and sudo locked.*

Deleting hides. Overwriting destroys, and so can an SSD on its own. Next, the hex exercise.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make a FAT32 image, write two files and delete one. Find its entry with E5.
2. Overwrite sector 0, then find the partition again and rebuild the table.
3. Write down every value you read, with its offset.

## Check yourself

1. What does FAT do to a file's name when it is deleted?

   - erases the whole entry
   - replaces the first byte with E5
   - moves it to a recycle list
   - nothing

   <details><summary>Answer</summary>replaces the first byte with E5. One byte. The rest stays.</details>

2. The partition table is gone. How did we find the partition?

   - by guessing
   - from the FAT32 signature in its boot sector
   - from the file names
   - it cannot be found

   <details><summary>Answer</summary>from the FAT32 signature in its boot sector. The text FAT32 sits 82 bytes into the boot sector.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Disks, file systems and memory for the investigator](../reading/disks-files-and-memory.md) (reading)

## Sources

- Microsoft: FAT32 File System Specification (fatgen103), 2000
- Microsoft Learn: Master File Table
- Linux kernel documentation: ext4 super block
- fstrim(8), Ubuntu
- Bell and Boddington 2010, Journal of Digital Forensics, Security and Law 5(3)
- Rahim's incident response programme, session 2.6, and digital forensics lecture 7

---

Previous: [10.6 The computer system for an investigator](../../module-10-conducting-investigations/10-06-the-computer-system-for-an-investigator/) · Next: [10.8 The hex exercise](../../module-10-conducting-investigations/10-08-the-hex-exercise/)
