# Three Looks Before You Leap

*An article to go with lesson 0.10 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Until now the installer has made the decisions about the disk. In this lesson you make every one of them yourself. You need that when a disk holds files that must stay, or when Windows lives there too.

Rahim is calm about manual partitioning, and I think that calm is the real lesson. The page looks technical. The danger on it comes down to three things you can check with your own eyes, and the lesson ends by naming them.

## Before You Touch Anything

The preparation is short and it is not optional.

1. Copy your files to another disk, and open a few of them there. A copy you have never opened is only a hope.
2. Unplug every disk and every stick you do not need. What is not connected cannot be erased.
3. Write down the size of the disk you want to use. You will need that number in a minute.

## Which Disk Is Yours?

On the disk page, choose Manual installation. You now see every disk in one list.

Look carefully at the first line. In our lab it was `sda`, and it was already selected. It was not the disk of the computer. It was the installer stick itself. The real disk stood below it as `nvme0n1`, and we knew it by its size. On your machine the names may differ. The size will not lie.

Under the list sit a few buttons. Plus adds a partition and minus removes one. A third button, "New partition table", sounds harmless and is the most destructive thing on the page, because it empties the whole disk it is pointed at.

## Building the Rooms

Start at the bottom of the page, with "Device for boot loader installation". Its list also begins with the stick, so choose the disk inside the computer.

On an empty UEFI machine, something useful happens at that moment. In our lab the installer added the EFI system partition by itself, 1.13 GB of FAT32, mounted at `/boot/efi`. The list of partition types has no entry called EFI, so you could not have made it by hand anyway.

Then select the free space and press plus.

| Partition | Type | Size | Notes |
|---|---|---|---|
| `/boot/efi` | FAT32 | about 1 GB | added by the installer |
| `/` | ext4 | 50 GB or more | the only one you must make yourself |
| swap | swap | 4 to 8 GB, optional | a swap file also works |
| `/home` | ext4 | the rest, optional | your files, kept apart from the system |

As soon as a partition with the mount point `/` exists, the Next button wakes up. The types offered in 26.04 were Ext4, XFS, Btrfs, VFAT, Swap and "Leave unformatted". For a first install, take ext4. The sizes in the table are our own advice from the lab. Ubuntu itself only sets the floor, 25 GB for the system (Canonical, ubuntu.com, 2026) [1].

## The Tick That Erases

One small tick on this page needs your full attention. The box under "Format" erases that partition.

A new partition needs it. An existing `/home` that you want to keep must never have it, and neither must a Windows partition. To use an old `/home` again, select it, set its mount point to `/home`, and leave Format empty. The files stay, and the new system finds them.

Then comes the last page from lesson 0.7. Read every line. The partition with your files must say "Unchanged".

## Beside Windows

Keeping Windows is the reason many people open this page at all. The preparation from lesson 0.5 applies in full.

- Make a backup, and start Windows once more to see that it is well.
- Turn BitLocker off, wait until the disk is fully decrypted, and keep the recovery key on paper.
- Turn fast startup off and shut down completely. Microsoft describes a fast startup as one that "simply loads the hibernation file (Hiberfil.sys) into memory" (Microsoft, learn.microsoft.com, 2025) [2], so with it on, Windows never fully lets go of its disk.

Then the installer offers "Install Ubuntu alongside", and here a detail matters. Ubuntu's guide says this view "automatically selects the largest partition on the drive" and makes it smaller [1]. On a laptop, the largest partition is often the one holding your photos. Look at the name and the size before you accept.

Ubuntu has also been getting kinder to dual boot. Since 25.04 the installer can go beside a BitLocker partition if enough unallocated space is available, and it offers encryption and the advanced options in dual boot too (Canonical, documentation.ubuntu.com, 2026) [3]. The lesson still turns BitLocker off first. That keeps the safe path short and identical on every machine.

If your computer has room for a second disk, give Linux its own. Two systems on two disks never fight over a partition, and it is by far the calmest way.

## What It Looked Like in Our Lab

Our lab has no Windows, so we installed beside an existing Ubuntu, which takes the same kind of pages. The disk page then offered four choices.

1. Install Ubuntu alongside Ubuntu 26.04.1 LTS, already selected.
2. Erase Ubuntu 26.04.1 LTS and install Ubuntu.
3. Erase disk and install Ubuntu.
4. Manual installation.

Read choices 2 and 3 slowly, because they look alike. The first removes one system. The second removes everything on the disk. Both carry a red warning.

On the next page a slider set the size of the new system. On a 63.3 GB partition it proposed 21.1 GB for the new one and 42.2 GB for the old, allowing anything from 8.0 to 47.2 GB. The review page then said exactly what would happen, "Resized from 63.30 GB to 42.19 GB" for the old system and "Created and formatted as ext4 used for /" for the new one. After the install, a menu offered both systems at each start.

## The Mistakes That Cost People Their Files

Rahim lists them without drama, which is the right tone.

- "Erase disk" removes everything on that disk, every other system and file along with the old Ubuntu.
- The first disk in the list is not always yours. Compare the size.
- "New partition table" is for an empty disk only.
- An old `/home` you want to keep gets a mount point and no Format tick.
- After Install, there is no way back. Before it, Back is free.

## Exercises

Do these in a virtual machine, where you may be wrong as often as you like. Allow forty minutes.

1. On the manual page, identify which line is the installer stick and which is the real disk, by size.
2. Choose the real disk under "Device for boot loader installation" and watch the EFI partition appear.
3. Create `/` with ext4 and `/home` with the rest.
4. Check every line, then press Back.
5. Install once with a separate `/home`. Put a file there. Install again, reusing `/home` without Format, and check that the file survived.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You reinstall and want to keep the files in `/home`. What do you do with that partition?
   <details><summary>Answer</summary>Set its mount point to `/home` and leave the Format box empty.</details>
2. Your laptop has a 500 GB disk. The first line in the list is `sda` with 16 GB. What is it?
   <details><summary>Answer</summary>Most likely your stick. The size tells you.</details>
3. "Install alongside" proposes to shrink the largest partition. What do you check?
   <details><summary>Answer</summary>Its name and size. The largest partition may be the one with your photos, so make sure enough room stays free for them.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The size first, then the tick, then the last page. Three looks, and your files are safe. The next lesson covers the first ten minutes after the install.

## References

1. Canonical, 15 October 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.
2. Microsoft, 21 February 2025, "Distinguishing fast startup from wake-from-hibernation," Microsoft Learn, https://learn.microsoft.com/en-us/windows-hardware/drivers/kernel/distinguishing-fast-startup-from-wake-from-hibernation. Accessed 20 December 2026.
3. Canonical, 2026, "Ubuntu 26.04 LTS summary," Ubuntu release notes, https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
