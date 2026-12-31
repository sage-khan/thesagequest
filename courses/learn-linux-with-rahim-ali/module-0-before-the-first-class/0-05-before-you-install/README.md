# 0.5 Before you install

*Five checks that take one hour and save years of photos*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The idea

The stick is ready, and you want to begin. Wait one hour. These five checks protect your files before the installer has even started. The first is the backup.

**The five checks**

1. Backup. Your files are on another disk, and you have opened some of them there.
2. BitLocker. You have the recovery key, and the disk is decrypted.
3. Fast startup is off, and Windows is really shut down.
4. Space. At least 25 GB are free, and 50 or more are better.
5. The disk can be seen. No RAID or RST mode stands in the way.

Copy your files to a disk that you can unplug. And then open three of them, from the copy. A copy that you have never opened is only a hope.

> **A copy that you have never opened is only a hope**  
> Copy to a disk that you can unplug. Open three files on it. Then unplug it and put it away.

## BitLocker

The second is for people with Windows. Many new laptops encrypt the disk, and nobody has told the owner. The name is BitLocker, or device encryption. As long as it is on, the Ubuntu installer cannot read the disk, and it will not install beside Windows.

> **With BitLocker on, the installer cannot read the disk**  
> Then it will not install beside Windows. And if you change the start settings without the key, Windows can lock you out.

So first find the recovery key. It has forty-eight digits, and it is usually kept in your Microsoft account. Write it on paper.

**BitLocker, step by step**

| Step | Where |
|---|---|
| 1. Find the recovery key, 48 digits | aka.ms/myrecoverykey. Write it on paper |
| 2. Turn encryption off | Windows 11: Settings, Privacy & Security, Device Encryption. On Pro: Manage BitLocker |
| 3. Wait until it has finished | It can take hours. Leave the charger in |
| 4. Restart Windows once | See that it is well |

Then turn the encryption off in the settings. Now it has to decrypt the whole disk. Wait until it has really finished, and keep the charger connected. And restart Windows once, to see that everything is fine.

## Fast startup and space

The third is fast startup. When you shut Windows down, it does not really shut down. It sleeps, and it keeps its hand on the disk. Turn this off in the power options.

> **With fast startup, Windows half hibernates**  
> It saves part of itself to the disk and marks the disk as in use. Turn it off in the power options, then shut down completely.

The fourth is space. Ubuntu asks for twenty-five gigabytes. We recommend fifty or more.

## The invisible disk

The fifth is a strange one. You start the installer, and it shows no disk. Many laptops run the disk in a mode called RST, or RAID. Ubuntu cannot always see it.

**The installer does not see my disk**

1. Many laptops come with a mode called Intel RST or RAID. Ubuntu may not see the disk then.
2. The other mode is called AHCI. It is a setting in the firmware.
3. Do not just switch it. Windows must be prepared first, or it stops with a blue screen.
4. If the computer has a real RAID, with two disks that work as one, leave it alone and ask for help.

The mode that works is called AHCI, and it is a setting in the firmware. But please do not simply switch it. If Windows is not prepared, it stops with a blue screen. And if your computer has a real RAID, two disks that work as one, leave it alone and ask somebody who knows it.

![raid](images/raid-2.png)

## The order

So please do it in this order. The backup, the BitLocker key, fast startup, the stick, then try Ubuntu, and only then install.

**The safe order**

1. Backup
2. BitLocker key on paper, BitLocker off
3. Fast startup off
4. Make the stick
5. Try Ubuntu from the stick
6. Install

## The key decides

The recovery key matters to one more group of people. An investigator who takes away a locked laptop meets the same wall as the installer. From a Linux stick, lsblk with minus f still names the type of the partition, for example BitLocker. But without the key, the files inside cannot be read.

> **Without the key, an encrypted disk stays shut, for a thief and for an investigator**  
> From a Linux stick, lsblk -f still names the type of a locked partition, for example BitLocker. The files inside cannot be read.

The backup comes first, always. In the next lesson we start the computer from the stick.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write down how large your disk is, and how much of it is free.
2. Copy your most important folder to another disk, and open three files there.
3. Look whether BitLocker or device encryption is on.
4. Find your recovery key and write it on paper.

## Check yourself

1. Why do you need the BitLocker key, if you turn BitLocker off anyway?

   - The installer asks for it
   - Windows may ask for it if something goes wrong on the way
   - It makes the disk faster

   <details><summary>Answer</summary>Windows may ask for it if something goes wrong on the way. A change in the start settings is enough for Windows to ask. Without the key, the files are lost.</details>

2. The installer shows no disk at all. What is a likely reason?

   - The disk is full
   - The disk runs in RAID or RST mode
   - Ubuntu needs a second disk

   <details><summary>Answer</summary>The disk runs in RAID or RST mode. Read the documentation before you change the mode. Windows has to be prepared first.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu documentation: Install Ubuntu Desktop, BitLocker, Intel RST
- Microsoft: BitLocker recovery key, Fast startup
- util-linux, libblkid/src/superblocks/bitlocker.c

---

Previous: [0.4 A boot drive with Rufus](../../module-0-before-the-first-class/0-04-a-boot-drive-with-rufus/) · Next: [0.6 Starting from the stick](../../module-0-before-the-first-class/0-06-starting-from-the-stick/)
