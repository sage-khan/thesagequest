# Module 0. Before the first class

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions |
|---|---|---|---|
| [0.1](0-01-three-ways-to-try-linux/) | Three ways to try Linux without losing Windows | 4 | 2 |
| [0.2](0-02-download-and-check/) | Download Ubuntu and prove it is the right file | 6 | 2 |
| [0.3](0-03-a-boot-drive-with-ventoy/) | A boot drive with Ventoy | 4 | 2 |
| [0.4](0-04-a-boot-drive-with-rufus/) | A boot drive with Rufus | 4 | 2 |
| [0.5](0-05-before-you-install/) | Before you install: the five checks | 4 | 2 |
| [0.6](0-06-starting-from-the-stick/) | Starting from the stick: boot menu, UEFI, Secure Boot | 4 | 2 |
| [0.7](0-07-the-installer-screen-by-screen/) | The installer, screen by screen | 4 | 2 |
| [0.8](0-08-how-a-disk-is-divided/) | Disks: how a drive is divided | 4 | 2 |
| [0.9](0-09-normal-lvm-encrypted-or-zfs/) | Normal, LVM, encrypted or ZFS | 5 | 2 |
| [0.10](0-10-dividing-the-disk-by-hand/) | Dividing the disk by hand, and beside Windows | 5 | 2 |
| [0.11](0-11-the-first-ten-minutes/) | First start: updates, drivers, backup | 5 | 2 |
| [0.12](0-12-when-it-does-not-start/) | When it does not start | 4 | 2 |
| [0.13](0-13-wsl2-and-a-virtual-machine/) | WSL2 and a virtual machine, for those who cannot install | 3 | 2 |

## What you practise

**[0.1](0-01-three-ways-to-try-linux/) Three ways to try Linux without losing Windows**

1. Find out how much memory your computer has, and how much space is free.
2. Decide which of the three ways you take first.
3. Find a USB stick of 8 GB or more, with nothing on it that you need.
4. Write one sentence. What do you want to be able to do at the end of this course?

**[0.2](0-02-download-and-check/) Download Ubuntu and prove it is the right file**

1. Write one sentence into a file, and print its fingerprint with sha256sum.
2. Add one full stop to the sentence. Print it again.
3. Download SHA256SUMS from releases.ubuntu.com for your version.
4. Find the line of the desktop image in it.
5. If you have the image already, check it.
6. Check the signature of the list with gpg.

**[0.3](0-03-a-boot-drive-with-ventoy/) A boot drive with Ventoy**

1. Put an empty stick into your computer and find its name and its size.
2. Install Ventoy on it.
3. Copy the Ubuntu image onto the big partition.
4. Restart the computer from the stick, until you see the Ventoy menu.

**[0.4](0-04-a-boot-drive-with-rufus/) A boot drive with Rufus**

1. Start Rufus and read the name of the maker in the Windows question.
2. Choose your stick and the Ubuntu image.
3. Write down what stands under Partition scheme and Target system.
4. Press START, answer the questions, and wait for READY.

**[0.5](0-05-before-you-install/) Before you install: the five checks**

1. Write down how large your disk is, and how much of it is free.
2. Copy your most important folder to another disk, and open three files there.
3. Look whether BitLocker or device encryption is on.
4. Find your recovery key and write it on paper.

**[0.6](0-06-starting-from-the-stick/) Starting from the stick: boot menu, UEFI, Secure Boot**

1. Find the key for the boot menu of your computer. Often the first screen names it.
2. Start from the stick, and choose Try Ubuntu.
3. Test five things, namely Wi-Fi, sound, touchpad, camera and screen brightness.
4. Restart without the stick. Is everything as before?

**[0.7](0-07-the-installer-screen-by-screen/) The installer, screen by screen**

1. Start the installer, or a virtual machine with the Ubuntu image.
2. Go forward page by page, up to Ready to install.
3. Scroll to the end of that page and find a line that says Unchanged.
4. Press Back three times. Nothing has happened to your disk.

**[0.8](0-08-how-a-disk-is-divided/) Disks: how a drive is divided**

1. Start Ubuntu from the stick and choose Try Ubuntu.
2. Open a terminal and type lsblk.
3. Find the disk inside your computer. Which name does it have, and how large is it?
4. Draw its partitions as a bar on paper. Which one is the small EFI partition?

**[0.9](0-09-normal-lvm-encrypted-or-zfs/) Normal, LVM, encrypted or ZFS**

1. Write one sentence. What would a thief find on your computer?
2. In a virtual machine, open the page with the six choices.
3. Choose the one that fits your sentence.
4. Go to the last page. Which new partitions are in the list?
5. Go back, choose another one, and compare the two lists.

**[0.10](0-10-dividing-the-disk-by-hand/) Dividing the disk by hand, and beside Windows**

1. In a virtual machine, choose Manual installation.
2. Set the boot loader device and watch the EFI partition appear.
3. Make a partition of 30 GB with ext4 and the mount point /.
4. Make a second one with the mount point /home from the rest.
5. Go to the last page, and read it. Then press Back.

**[0.11](0-11-the-first-ten-minutes/) First start: updates, drivers, backup**

1. Run sudo apt update. How many packages can be upgraded?
2. Run sudo apt upgrade, and read the question before you answer it.
3. Find out with df -h how much space is left on the slash.
4. Find out with free -h how much memory you have.
5. Copy one folder to another disk, and open a file there.

**[0.12](0-12-when-it-does-not-start/) When it does not start**

1. Restart, and press Escape once while the maker's logo is on the screen.
2. Find the older kernel in Advanced options.
3. Go back, and start the system in the normal way.
4. Write the names of your own two partitions on the paper that lies beside your passphrase.

**[0.13](0-13-wsl2-and-a-virtual-machine/) WSL2 and a virtual machine, for those who cannot install**

1. Pick WSL 2 or a virtual machine, and set it up.
2. Open a terminal and type uname -r to see the kernel.
3. Make a file in your Linux home folder, and find it from Windows.

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
