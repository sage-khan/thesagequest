# 10.7 File systems by hand

*What deleting really does*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Clusters and FAT

This lesson takes file systems apart by hand.

First, one word to get right.

A FAT32 file system has three parts.

**A FAT32 file system, in order**

1. The reserved area, starting with the boot sector.
2. Two copies of the file allocation table, the FAT.
3. The data area: folders and files.

Here is its boot sector, in the lab.

![A jump, then mkfs.fat: the program that formatted it. 00 02: 512 bytes per sector. 01: one sector per cluster. 20 00: 32 reserved sectors. 02: two FATs. F8: a fixed disk. 29, then the serial number, the label EVIDENCE and the type FAT32.](images/fs-00-vbr.png)

*A jump, then mkfs.fat: the program that formatted it. 00 02: 512 bytes per sector. 01: one sector per cluster. 20 00: 32 reserved sectors. 02: two FATs. F8: a fixed disk. 29, then the serial number, the label EVIDENCE and the type FAT32.*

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

Next comes the table that gives FAT its name.

And files can be in pieces.

## An entry, and deleting it

Each file has an entry in its folder.

![One directory entry, 32 bytes: NOTE.TXT, its times, its first cluster and its size.](images/fs-01-entry.png)

*One directory entry, 32 bytes: NOTE.TXT, its times, its first cluster and its size.*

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

And look again.

![After rm: E5 in place of the N. Everything else in the entry is still there. And the text of the file is still on the disk.](images/fs-02-deleted.png)

*After rm: E5 in place of the N. Everything else in the entry is still there. And the text of the file is still on the disk.*

Rahim taught how to bring it back.

**Bringing it back by hand, in his steps**

1. Read the first cluster and the size from the entry.
2. Read the cluster size from the boot sector.
3. Mark the clusters as used again in the FAT.
4. Put a letter back in place of E5, and write down that you chose it.
5. Do all of it on a copy, never on the evidence.

One step needs care.

## Slack

A small file still takes a whole block.

![A note of 24 bytes takes eight sectors: 4,096 bytes.](images/fs-03-slack.png)

*A note of 24 bytes takes eight sectors: 4,096 bytes.*

The rest has a name.

## A lost partition table

Now we lose the partition table.

Wipe it.

![Sector 0 overwritten with zeros: no partition table.](images/fs-04-wipe.png)

*Sector 0 overwritten with zeros: no partition table.*

Find the file system.

![Search the disk for the text FAT32. It sits 82 bytes into a FAT32 boot sector, so the partition starts at sector 2048. The boot sector also gives its size in sectors.](images/fs-05-find.png)

*Search the disk for the text FAT32. It sits 82 bytes into a FAT32 boot sector, so the partition starts at sector 2048. The boot sector also gives its size in sectors.*

Write the table again.

![A new table, with the start and size we found.](images/fs-06-rebuild.png)

*A new table, with the start and size we found.*

And open it.

![Mounted read-only: the file that was not deleted is back.](images/fs-07-back.png)

*Mounted read-only: the file that was not deleted is back.*

With GPT, it is easier.

![A GPT disk with its first header destroyed. fdisk finds the copy at the end and uses it. The partition, read from the copy.](images/fs-08-gpt.png)

*A GPT disk with its first header destroyed. fdisk finds the copy at the end and uses it. The partition, read from the copy.*

And the copy can repair the original.

![fdisk reads the copy once more, then writes the table again. Listed again, with no warning: the first copy is repaired. On evidence, do this only on an image.](images/fs-09-gptfix.png)

*fdisk reads the copy once more, then writes the table again. Listed again, with no warning: the first copy is repaired. On evidence, do this only on an image.*

## NTFS, ext4 and SSDs

NTFS works differently.

Here are its records.

![NTFS, at byte 3 of the boot sector. The first records of the MFT, 1,024 bytes apart, each starting with FILE.](images/fs-11-ntfs.png)

*NTFS, at byte 3 of the boot sector. The first records of the MFT, 1,024 bytes apart, each starting with FILE.*

And deleting leaves them for a while.

The ext4 file system has its own signature, and keeps names too.

![53 EF at byte 1080: ext4's signature, the first thing a recovery tool looks for. In angle brackets: note.txt, deleted, its name still in the folder.](images/fs-10-ext.png)

*53 EF at byte 1080: ext4's signature, the first thing a recovery tool looks for. In angle brackets: note.txt, deleted, its name still in the folder.*

SSDs change all of this.

On Ubuntu, a systemd timer does that job.

![Ubuntu trims its disks once a week: last on Monday, next on Monday.](images/fs-12-trim.png)

*Ubuntu trims its disks once a week: last on Monday, next on Monday.*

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

## Your turn

Now take a file system apart yourself.

A short check. What does FAT do to the name of a deleted file?

It replaces the first byte with E5. How did we find the partition without a table?

From the FAT32 signature in its boot sector. Deleting hides. Overwriting destroys, and so can an SSD on its own. Next, the hex exercise.

## Your turn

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

## Sources

- Microsoft: FAT32 File System Specification (fatgen103), 2000
- Microsoft Learn: Master File Table
- Linux kernel documentation: ext4 super block
- fstrim(8), Ubuntu
- Bell and Boddington 2010, Journal of Digital Forensics, Security and Law 5(3)
- Rahim's incident response programme, session 2.6, and digital forensics lecture 7
