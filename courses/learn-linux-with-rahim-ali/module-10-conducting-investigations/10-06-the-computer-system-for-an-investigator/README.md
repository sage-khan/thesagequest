# 10.6 The computer system for an investigator

*How it starts, and where things are kept*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why it matters

This lesson looks at the computer as an investigator must see it. Rahim's reason was simple.

> **If you do not know how a machine starts, you can miss evidence, or destroy it**  
> Rahim added that you will also have to explain it to others, sometimes in a court.

## How it starts

A machine starts step by step, like a ladder.

**The start, one step after another**

1. In the power-on self-test, the firmware checks the hardware. Beeps report errors.
2. The firmware is BIOS on older machines, UEFI on newer ones.
3. It finds the boot loader through the MBR, or in the EFI partition of a GPT disk.
4. The boot loader starts the kernel.
5. The kernel starts systemd, which starts the rest. Lesson 4.3.

If one step breaks, the rest never happen.

![If one step fails, the steps after it never run.](images/repair-13-firmware-finds-nothing.png)

*If one step fails, the steps after it never run.*

There are two kinds of firmware.

**BIOS and UEFI**

|   | BIOS | UEFI |
|---|---|---|
| usual partition table | MBR | GPT, though UEFI also boots MBR |
| where the start code is | the first sector | files in the EFI partition |
| largest disk, with that table | 2 TiB | far larger |
| checks what it starts | no | yes, with Secure Boot |

Our lab machine starts with UEFI.

![This folder exists only on a machine started by UEFI. The EFI partition, FAT, on /boot/efi.](images/boot-02-uefi.png)

*This folder exists only on a machine started by UEFI. The EFI partition, FAT, on /boot/efi.*

Secure Boot matters to an investigator.

> **Secure Boot starts only signed boot loaders. An investigator's boot stick may be refused**  
> Rahim's warning. Ubuntu passes because its first program, shim, is signed.

Here is how Ubuntu gets past it.

![shimx64.efi runs first and checks GRUB before it starts it.](images/boot-11-efi.png)

*shimx64.efi runs first and checks GRUB before it starts it.*

## The drive

Two words are often mixed up.

**Physical and logical**

| Word | Means |
|---|---|
| physical drive | the device: platters, or memory chips |
| partition, volume | a part of it, with its own file system |
| C: or /home | a partition, not the whole drive |

Drives are connected in different ways.

**How drives are connected**

| Interface | Where you meet it |
|---|---|
| SATA | most desktops and older laptops |
| NVMe | SSDs on PCI Express, most new laptops |
| SAS | servers |
| IDE, SCSI | old machines; bring the right adapter |

And SSDs behave differently.

> **An SSD can clean up by itself once it has power**  
> Wear levelling, TRIM and garbage collection run in its firmware. Lesson 10.7 shows what that means for deleted files.

Every drive is made of sectors.

> **The sector is the smallest unit, of 512 bytes, or 4,096 on newer drives. They are numbered from 0**  
> This numbering is logical block addressing, LBA. It replaced counting by cylinder, head and sector.

## The MBR, byte by byte

The first sector of an MBR disk is laid out like this.

**Sector 0 of an MBR disk, 512 bytes**

| Bytes | Size | Holds |
|---|---|---|
| 0 to 439 | 440 | the boot code |
| 440 to 443 | 4 | the disk signature |
| 444 to 445 | 2 | usually zero |
| 446 to 509 | 64 | four partition entries of 16 bytes |
| 510 to 511 | 2 | the signature 55 AA |

Each entry is sixteen bytes.

**One 16-byte entry**

| Byte | Holds |
|---|---|
| 0 | 80 bootable, 00 not |
| 1 to 3, 5 to 7 | start and end in the old CHS form |
| 4 | the type: 83 Linux, 07 NTFS, 05 or 0F extended, EE GPT |
| 8 to 11 | the first sector, as an LBA number |
| 12 to 15 | the number of sectors |

Let us make one in the lab.

![A 64 MB file with an MBR table holds a bootable Linux partition, an extended one, and partition 5 inside it.](images/mbr-00-make.png)

*A 64 MB file with an MBR table holds a bootable Linux partition, an extended one, and partition 5 inside it.*

And read it.

![At 1B8, the disk signature and two zero bytes. At 1BE the first entry starts with 80, bootable. 83 means Linux. Then 00 08 00 00 gives the first sector. The second entry has type 05, extended. The last two bytes of the sector are 55 AA.](images/mbr-01-hex.png)

*At 1B8, the disk signature and two zero bytes. At 1BE the first entry starts with 80, bootable. 83 means Linux. Then 00 08 00 00 gives the first sector. The second entry has type 05, extended. The last two bytes of the sector are 55 AA.*

Numbers are stored backwards.

![The bytes are stored backwards. 00 08 00 00 is 0x800, which is sector 2048, one MiB in.](images/mbr-02-le.png)

*The bytes are stored backwards. 00 08 00 00 is 0x800, which is sector 2048, one MiB in.*

Those four bytes decide the limit.

> **Four bytes for the size allow at most 2 TiB with 512-byte sectors**  
> 2 to the power 32 sectors, times 512 bytes. One reason GPT was made.

And four entries were not enough.

> **For more than four partitions, one entry becomes an extended partition holding a chain of logical ones**  
> Each logical partition points to the next. Linux numbers them from 5.

## GPT

Now the same with GPT.

![The same size of file, with GPT, holds an EFI partition and a Linux one.](images/mbr-03-gpt.png)

*The same size of file, with GPT, holds an EFI partition and a Linux one.*

Read the first two sectors.

![Sector 0 still holds one MBR entry, type EE. Old tools see a full disk, not an empty one. Sector 1 holds the GPT header. It starts with EFI PART.](images/mbr-04-gpthex.png)

*Sector 0 still holds one MBR entry, type EE. Old tools see a full disk, not an empty one. Sector 1 holds the GPT header. It starts with EFI PART.*

And the last one.

![The last sector of the disk keeps a copy of the header.](images/mbr-05-backup.png)

*The last sector of the disk keeps a copy of the header.*

That copy helps an investigator.

> **GPT keeps a copy of its table at the end of the disk**  
> If the start of a disk is damaged or wiped, the copy can still show where the partitions were. Windows allows up to 128 of them.

Some areas of a drive are hidden on purpose.

> **HPA and DCO are areas a drive can hide from the system**  
> Makers keep diagnostics or a recovery copy there, and the drive looks smaller. Data can be hidden there too. On Linux, hdparm -N shows a hidden area.

## Traces of each start

Linux records every start.

**Where Linux records its starts**

| Look | You see | Lesson |
|---|---|---|
| journalctl --list-boots | every start, first and last entry | 4.7 |
| journalctl -b -1 | the log of the start before this one | 4.7 |
| journalctl -k | what the kernel found: disks, USB | 4.3 |

Here is the list on our lab machine.

![Each start, with its first and last entry. An unexpected restart is worth a question.](images/mbr-06-boots.png)

*Each start, with its first and last entry. An unexpected restart is worth a question.*

Then we clean up.

![The two files removed again.](images/mbr-07-clean.png)

*The two files removed again.*

Know each step of the start, and read the table yourself. Next, file systems by hand.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make a 64 MB file with an MBR table of three partitions.
2. Find each entry with hexdump, and work out its first sector by hand.
3. Make a GPT file and find both copies of its header.

## Check yourself

1. Which two bytes end a valid MBR?

   - 00 00
   - EE FF
   - 55 AA
   - 80 83

   <details><summary>Answer</summary>55 AA. The last two bytes of sector 0.</details>

2. In an MBR entry, the bytes 00 08 00 00 at bytes 8 to 11 mean:

   - sector 8
   - sector 2048
   - 8 MB
   - partition 8

   <details><summary>Answer</summary>sector 2048. Read backwards, it is 0x800, which is 2048.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Disks, file systems and memory for the investigator](../reading/disks-files-and-memory.md) (reading)

## Sources

- Microsoft Learn: Windows and GPT FAQ
- A. Brouwer: List of partition identifiers for PCs
- sfdisk(8), hdparm(8), Ubuntu manual pages
- Rahim's incident response programme, session 2.5

---

Previous: [10.5 Getting back to normal](../../module-10-conducting-investigations/10-05-getting-back-to-normal/) · Next: [10.7 File systems by hand](../../module-10-conducting-investigations/10-07-file-systems-by-hand/)
