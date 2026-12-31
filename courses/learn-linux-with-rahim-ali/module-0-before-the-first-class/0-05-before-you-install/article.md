# Wait One Hour

*An article to go with lesson 0.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

The stick is ready, and the temptation is to plug it in and press every button until Linux appears. This lesson asks you to wait one hour first. Rahim gives five checks, and none of them touches Linux at all. They protect your files before the installer has even started.

I have come to think of these checks the way I think of a pre-flight list. Nobody admires the person who reads it. Everybody is glad, later, that they did.

## A Copy You Have Never Opened

The first check is the backup, and Rahim words it in a line worth keeping. Copy your files to a disk you can unplug, and then open three of them from the copy. A copy that you have never opened is only a hope.

That second step is the part people skip. A backup can fail silently, through a full disk, a folder that was never selected, or a file that copied as zero bytes. Opening three files takes a minute and turns a hope into a fact.

Ubuntu's own guide opens its BitLocker steps the same way. It warns that any change to the structure of a disk that already holds data can lead to data loss, and that even copying the important files to an external drive reduces the risk (Canonical, ubuntu.com, 2026) [1].

## The Lock Nobody Told You About

The second check is for anyone with Windows. Many new laptops encrypt their disk out of the box, and the owner is often never told. Microsoft calls it BitLocker, or device encryption on some editions.

While it is on, Ubuntu cannot read the Windows disk. Its documentation says the content then "appears as random noise", so the installer cannot map the partitions and cannot install alongside Windows without data loss (Canonical, ubuntu.com, 2026) [2]. Some machines are shipped in a half state, with BitLocker enabled and the content not yet encrypted, and that blocks the installer too [2]. Ubuntu has softened this a little. Since version 25.04 the installer can go beside a BitLocker partition when enough unallocated space is available (Canonical, documentation.ubuntu.com, 2026) [8]. The lesson still turns BitLocker off, because that path is short and the same on every machine.

The lesson gives the order.

1. Find the recovery key. It is a 48-digit number (Microsoft, support.microsoft.com, March 2026) [3]. If it was saved to your Microsoft account, you can see it from another device at aka.ms/myrecoverykey [3]. Write it on paper.
2. Turn the encryption off. On Windows 11 the switch is under Settings, Privacy & Security, Device Encryption (Canonical, ubuntu.com, 2026) [1].
3. Wait until the whole disk has been decrypted, with the charger connected.
4. Restart Windows once and check that everything still works [1].

Why find the key if you are turning BitLocker off anyway? Because Windows may ask for it if anything goes wrong on the way, and Microsoft states plainly that it cannot retrieve, provide or recreate a lost recovery key [3]. Two more details from Ubuntu's page are worth knowing. If the status says "BitLocker waiting for activation", Ubuntu's advice is to turn BitLocker on first and then off. And some Windows versions will not let you switch BitLocker on again later [1].

## A Windows That Only Pretends to Sleep

The third check is fast startup. When you shut Windows down with fast startup enabled, it does not fully shut down. Microsoft's own description is that a fast startup "simply loads the hibernation file (Hiberfil.sys) into memory" instead of starting the kernel from scratch (Microsoft, learn.microsoft.com, 2025) [4]. Windows has saved part of itself to the disk and keeps its hand on that disk.

For a computer that only runs Windows, that is a fine trick. For a computer about to share its disk with Linux, it is a problem, because another system should not change a disk that Windows still considers in use. Turn fast startup off in the power options, then shut down completely.

## Room to Breathe

The fourth check is space. Ubuntu asks for at least 25 GB of storage (Canonical, ubuntu.com, 2026) [5]. Rahim's advice is fifty or more, because programs and updates grow, and nobody enjoys resizing partitions in their second month of Linux.

## The Disk That Is Not There

The fifth check covers a strange case. You start the installer and it shows no disk at all.

Many laptops run their disks through Intel's Rapid Storage Technology, RST, which groups disks as a RAID volume in the firmware. Ubuntu's documentation says the installer "can detect certain RAID configurations, but it might not be able to access the disks grouped in them", and that RST must then be turned off in the firmware (Canonical, ubuntu.com, 2026) [6]. The mode that works is called AHCI.

The lesson is firm on one point. Do not simply flip that setting. If Windows has not been prepared for the change, it stops at a blue screen with the code INACCESSIBLE BOOT DEVICE (Canonical, ubuntu.com, 2026) [7]. Ubuntu's guide gives the full order, which comes down to this.

1. Make the backup.
2. Turn BitLocker off.
3. Make the registry change that Ubuntu's page describes, and set Windows to start in safe mode.
4. Switch the firmware to AHCI.
5. Start Windows once in safe mode, so it loads the right driver.
6. Switch safe mode off again [7].

And if your computer has a real RAID, two disks working as one, leave it alone. Breaking up such a group can make its data unreadable [6]. Ask somebody who knows that machine.

## The Order of Things

Put together, the hour looks like this.

| Step | Why it comes here |
|---|---|
| Backup, opened from the copy | everything after it may go wrong |
| BitLocker key on paper, then BitLocker off | Windows may ask for the key during the change |
| Fast startup off, full shutdown | Windows lets go of its disk |
| Free space checked | 25 GB is the minimum, 50 is comfortable |
| Try Ubuntu from the stick | you learn whether Wi-Fi, screen and sound work |
| Install | only now |

You do not have to install today. I would still do the first four today, even if Linux waits until next month. Above all, find the recovery key. The day you need it is the worst day to start looking.

## Exercises

These take about an hour, mostly waiting for the copy and the decryption.

1. Copy your files to an external disk. Open three of them from that disk.
2. Look for your BitLocker recovery key in your Microsoft account. Write it on paper and keep the paper away from the laptop.
3. Find the setting in the power options and note whether it is on.
4. Note the free space on drive C. Is there room for 50 GB?
5. Note whether the storage controller is set to RST, RAID or AHCI. Change nothing yet.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why do you need the BitLocker key, if you are turning BitLocker off anyway?
   <details><summary>Answer</summary>Because Windows may ask for it if something goes wrong on the way, and Microsoft cannot recreate a lost key.</details>
2. The installer shows no disk at all. What is the most likely cause?
   <details><summary>Answer</summary>The disk runs in RST or RAID mode. Read Ubuntu's steps first, then change the setting, never the other way round.</details>
3. You switched the firmware to AHCI and Windows shows INACCESSIBLE BOOT DEVICE. What went wrong?
   <details><summary>Answer</summary>Windows was not prepared for the change, so it did not load the other driver. Ubuntu's page describes how to recover and how to do it in the right order.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The backup comes first, always. In the next lesson we start the computer from the stick.

## References

1. Canonical, 2026, "Turn off BitLocker in Windows," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/how-to/turn-off-bitlocker-in-windows/. Accessed 20 December 2026.
2. Canonical, 2026, "BitLocker during Ubuntu installation," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/reference/bitlocker-during-ubuntu-installation/. Accessed 20 December 2026.
3. Microsoft, 16 March 2026, "Find your BitLocker recovery key," Microsoft Support, https://support.microsoft.com/en-us/windows/find-your-bitlocker-recovery-key-6b71ad27-0b89-ea08-f143-056f5ab347d6. Accessed 20 December 2026.
4. Microsoft, 21 February 2025, "Distinguishing fast startup from wake-from-hibernation," Microsoft Learn, https://learn.microsoft.com/en-us/windows-hardware/drivers/kernel/distinguishing-fast-startup-from-wake-from-hibernation. Accessed 20 December 2026.
5. Canonical, 15 October 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.
6. Canonical, 2026, "Intel RST during Ubuntu installation," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/reference/intel-rst-during-ubuntu-installation/. Accessed 20 December 2026.
7. Canonical, 2026, "Reconfigure Windows to use AHCI," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/how-to/reconfigure-windows-to-use-ahci/. Accessed 20 December 2026.
8. Canonical, 2026, "Ubuntu 26.04 LTS summary," Ubuntu release notes, https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
