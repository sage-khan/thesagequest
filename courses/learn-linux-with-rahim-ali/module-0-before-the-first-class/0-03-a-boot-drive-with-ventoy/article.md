# One Stick to Rule Them All?

*An article to go with lesson 0.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

You have a checked Ubuntu image on your disk. The obvious next move is to copy it onto a USB stick, restart, and wait for Linux. Many people try exactly that. The computer starts Windows as always, and they conclude that their laptop "does not support Linux".

The laptop is fine. The stick is the problem, and this lesson fixes it with a tool called Ventoy. I like Ventoy, and I also want you to understand the one open question around it, which Rahim does not skip either.

## Why a Copy Is Not Enough

When a computer starts, its firmware looks for boot files on the stick itself, at places it knows. It does not open a six-gigabyte file lying on the stick and search inside it. Ubuntu's own documentation says the image has to be written to the stick with dedicated software, which is a different act from copying the file (Canonical, ubuntu.com, 2026) [1].

There are two well-known ways to do that writing. Rufus, the subject of the next lesson, writes one image onto one stick, and the stick becomes that one system. Ventoy goes the other way. It installs a small boot program of its own on the stick, and that program finds the image files you copy there and starts whichever one you pick (Ventoy, ventoy.net) [2]. Want a second system on the same stick? Copy a second file. That is the entire workflow after the first day.

## What Ventoy Does to the Stick

Installing Ventoy erases the stick. A later update of Ventoy keeps your files, but the first install does not (Ventoy, ventoy.net) [2]. Afterwards the stick holds two partitions.

| Partition | File system | Size | What it is for |
|---|---|---|---|
| Ventoy | exFAT | nearly the whole stick | your image files, copied like any other file |
| VTOYEFI | FAT | 32 MB | Ventoy's own boot files. Leave it alone |

Ventoy's layout page explains the small one in one line. It holds the EFI boot file and the other files Ventoy needs, and they are small, so 32 MB is enough (Ventoy, ventoy.net) [3]. You will see it appear in some file windows. Do not tidy it up.

You need three things before you start. A stick of 8 GB or more whose contents you can lose. The Ubuntu image, checked as in the last lesson. And Ventoy itself, taken from ventoy.net or its GitHub release page and nowhere else.

## The Version Trap

Here is something the lesson spells out that is easy to miss. Ventoy versions matter. Ubuntu's documentation warns that Ventoy 1.1.11, released in April 2026, "has a known issue that prevents Ubuntu from installing correctly" (Canonical, ubuntu.com, 2026) [1]. The 26.04 release notes go further and tell Ventoy users to downgrade, or to write the image directly to the stick (Canonical, documentation.ubuntu.com, 2026) [4].

The newest version when we prepared the lesson was 1.1.19, released on 4 December 2026 (Ventoy, github.com, 2026) [5]. It worked in our lab. It is still one machine and one version, so my advice stays simple. If your Ventoy stick does not start the installer, stop fighting it and write the image with Rufus.

## On Windows

On Windows the steps are short. Unpack the zip file, run `Ventoy2Disk.exe`, choose the stick, press Install (Ventoy, ventoy.net) [2]. The program lists only USB drives unless you switch on "Show all devices", and Rahim's advice is to leave that switch off. A tool that cannot see your internal disk cannot erase it.

Read the name and the size of the device twice before you press Install. Then copy the Ubuntu image onto the big partition as you would copy any file.

## On Linux

On Linux the lesson does the same work in a terminal, which shows a little more of what is happening. The first command lists the block devices, meaning disks and the partitions on them (util-linux, man7.org) [6].

```
lsblk
```

In our lab two disks appeared. One was the disk inside the computer, which we must never choose. The other was the stick, sixteen gigabytes on USB, named `sdc` on that machine. On your computer the name may differ, so always look before you type.

Then comes the install script, run as administrator. The letter `-i` means install, and the last word is the device name of the stick.

```
sudo sh Ventoy2Disk.sh -i /dev/sdc
```

Ventoy first prints what it has found, with the name, model and size of the disk. Then it asks twice whether to continue, because everything on that disk will be lost. Read those three details aloud before typing `y`. If you are unsure, the answer is `n`, and you go back to `lsblk`.

A few seconds later the stick has its two partitions. Run `lsblk` again and you will see them, the large `Ventoy` and the small 32 MB one. Copy the image onto the large one, wait until the copy has truly finished, and eject the stick properly, since the system may still be writing in the background.

The script has a few more letters worth knowing (Ventoy, ventoy.net) [2].

- `-i` installs, and refuses a stick that already carries Ventoy
- `-I` forces a fresh install over an old one
- `-u` updates Ventoy and keeps your image files
- `-g` uses a GPT partition table instead of the default MBR

## Secure Boot and a Blue Screen

Restart, pick the stick in the boot menu, and Ventoy shows a list of every image it found. Press Enter on Ubuntu, choose normal mode, and the installer starts.

On many computers a blue screen comes first, saying "Verification failed" and "Security Violation". It looks like a disaster and is a formality. Secure Boot is on, and the firmware does not know Ventoy's key yet. You enrol the key once per computer, from the file on the small partition, and restart (Ventoy, ventoy.net) [7]. Since version 1.1.13 Ventoy carries a new key, so a computer that knew the old one needs to enrol again [7].

Then the uncomfortable part, which Rahim states plainly. Ventoy's own page says its default policy "is fully bypass secure boot which means all EFI files can be booted without any check" (Ventoy, ventoy.net) [7]. Secure Boot exists to check what starts. With a Ventoy stick in the port, that checking becomes your job. A setting can make Ventoy follow the normal rules, and I would switch it on for any stick that travels.

## The Open Question

Ventoy is open source. Its source tree also contains ready-made binary files, often called blobs, that somebody built elsewhere. On 3 April 2024, citing the then recent XZ Utils affair, a user opened an issue asking for those blobs to be removed, because nobody can easily see what is inside a ready-made file (FairyTail2000, github.com, April 2024) [8]. The issue drew more than 700 reactions.

The author answered in a new issue on 7 May 2025. He wrote that Ventoy is fully open, that some of the binaries come unchanged from other open-source projects, and he proposed building them publicly, one by one, on GitHub's build service (ventoy, github.com, May 2025) [9]. He also published a list of every such file and where it comes from [9].

Hence the fair reading. Nothing in the pages we read shows harmful code in Ventoy. What they show is code that is hard to verify, and a discussion that was still open when we looked. If an open question on a boot drive bothers you, that is a reasonable feeling. Use Rufus, or the Disks program that already ships with Ubuntu.

## Exercises

Do these before the next lesson. Allow half an hour, most of it copying.

1. On Linux run `lsblk`; on Windows open Disk Management. Write down the name and the size of the stick.
2. Use the Windows program or the Linux script. Read the size aloud before you confirm.
3. Put the checked Ubuntu image on the large partition and eject the stick properly.
4. Restart from the stick until the Ventoy menu appears. Stop there; installing comes later.
5. If the blue screen appears, enrol the key and write down that you did it on this computer.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You have a Ventoy stick and you want a second system on it. What do you do?
   <details><summary>Answer</summary>Copy the second image onto the large partition. That is all. Installing Ventoy again would erase the stick.</details>
2. What was the most dangerous moment in this lesson?
   <details><summary>Answer</summary>Choosing the disk. A wrong name erases the wrong disk. Check the size, and unplug other drives before you begin.</details>
3. After enrolling Ventoy's key, is Secure Boot still checking what you start?
   <details><summary>Answer</summary>Not by default. Ventoy's default policy starts EFI files without the check, so judging what you put on the stick is up to you.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Install Ventoy once, and from then on you just copy files. The next lesson does the same job with Rufus.

## References

1. Canonical, 13 October 2026, "Create a bootable USB stick," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/how-to/create-a-bootable-usb-stick/. Accessed 20 December 2026.
2. Ventoy, "Start to use Ventoy," ventoy.net, https://www.ventoy.net/en/doc_start.html. Accessed 20 December 2026.
3. Ventoy, "Ventoy disk layout in MBR," ventoy.net, https://www.ventoy.net/en/doc_disk_layout.html. Accessed 20 December 2026.
4. Canonical, 13 October 2026, "Ubuntu 26.04 LTS changes since 25.10," Ubuntu release notes, https://documentation.ubuntu.com/release-notes/26.04/changes-since-previous-interim/. Accessed 20 December 2026.
5. ventoy, 4 December 2026, "Ventoy 1.1.19 release," GitHub, https://github.com/ventoy/Ventoy/releases/tag/v1.1.19. Accessed 20 December 2026.
6. util-linux, "lsblk(8): list block devices," Linux manual pages, https://man7.org/linux/man-pages/man8/lsblk.8.html. Accessed 21 December 2026.
7. Ventoy, "About Secure Boot in UEFI mode," ventoy.net, https://www.ventoy.net/en/doc_secure.html. Accessed 20 December 2026.
8. FairyTail2000, 3 April 2024, "[issue]: Remove BLOBs from the source tree," GitHub issue 2795, https://github.com/ventoy/Ventoy/issues/2795. Accessed 20 December 2026.
9. ventoy, 7 May 2025, "About the BLOBs in Ventoy," GitHub issue 3224, https://github.com/ventoy/Ventoy/issues/3224, with the list at https://github.com/ventoy/Ventoy/blob/master/BLOB_List.md. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
