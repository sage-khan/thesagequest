# From the Power Button to Process One

*An article to go with lesson 4.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim opened this class with a question. What happens between the power button and the login screen? Most users never ask, and the answer explains a good deal of what breaks later. A machine that will not start, a kernel update that went wrong, a restart nobody planned, each of these makes sense once you know the order of things.

## Firmware First

The firmware runs before anything on the disk. It checks the hardware and looks for something to start. On an old BIOS machine, as Rahim told the class, it reads the first 512 bytes of the disk, the master boot record, and the small program in it decides where to go next.

Most machines today use UEFI instead, and you can tell which kind yours is.

```
ls /sys/firmware/efi
lsblk -f | grep -i efi
ls /boot/efi/EFI/ubuntu/
```

The first folder exists only on a machine started by UEFI. A UEFI machine does not run code from the first sector. It reads a small FAT partition, the EFI partition, which Ubuntu mounts on `/boot/efi`, and runs a program from it. On our lab machine that folder holds `shimx64.efi` and `grubx64.efi`. The shim project describes its program as "a first-stage UEFI bootloader" (rhboot, shim README) [1]. It checks what it starts and then hands over to GRUB, the second stage, which shows the menu.

## Two Files in Memory

The boot loader's job is to put two files in memory, the kernel and the initramfs. Both live in `/boot`.

```
ls -lh /boot
```

On the lab machine each kernel file was 17 MB and each initramfs 41 MB, bigger than the kernel itself. His notes put the initramfs at under 20 MB, which is no rule. Ubuntu 26.04 builds it with Dracut, which the release notes describe as "its default initial ramdisk infrastructure, replacing initramfs-tools" (Ubuntu, 26.04 LTS release notes) [2].

Rahim pointed out the short names `vmlinuz` and `initrd.img`, which are links to the newest kernel and its initramfs, with `.old` versions for the one before. When a new kernel arrives, only the links move. Ubuntu's GRUB menu names the full versioned file, though, so the links are there for people and scripts more than for GRUB. You can see the name it used.

```
cat /proc/cmdline
```

The line starts with `BOOT_IMAGE=` and the versioned kernel file, then the root partition, then `ro`, so the root file system starts read-only.

He also explained the name of the file, and here the folklore runs ahead of the facts. vmlinuz does not stand for "very modular". The encyclopaedia entry traces it back to Unix. Kernels that supported virtual memory "were given the vm- prefix", vmlinux is "a mutation of vmunix", and "the letter z at the end denotes that it is compressed" (Wikipedia, vmlinux) [3]. That source is secondary, and I found no primary one for the history of the name.

## Which One Runs First

His notes say the initramfs loads before the kernel. It is the other way round. The systemd manual on the boot process puts it exactly. "It's the boot loader or the firmware that loads both the kernel and initrd/initramfs images into memory, but the kernel which interprets it as a file system" (systemd, bootup(7)) [4].

So the kernel starts first. The kernel's own documentation describes what it does with the archive. It is "extracted into rootfs when the kernel boots up", and if the archive holds a file called init, the kernel "executes it as PID 1" (Linux kernel documentation, ramfs, rootfs and initramfs) [5]. That small init finds the real root partition, mounts it, and hands over to the real system.

## Process Number One

One program takes over, and every other program on the machine descends from it.

```
ps -p 1
ls -l /sbin/init
pstree | head
```

Process 1 is systemd. On older systems it was called init, and the name still works, because on Ubuntu `/sbin/init` is a link to systemd. The systemd manual says that "when run as first process on boot (as PID 1), it acts as init system that brings up and maintains userspace services" (systemd, systemd(1)) [6]. His notes describe systemd as starting init, which mixes the two up. There is one program, and it is systemd.

The difference Rahim stressed was speed. The old init scripts ran one after another. systemd reads what each service needs first and starts whatever does not wait for something else at once, side by side. `pstree` draws the family, with systemd at the root.

```
systemd-analyze
```

The manual says this prints "the time spent in the kernel before userspace has been reached, the time spent in the initrd before normal system userspace has been reached, and the time normal system userspace took to initialize" (systemd, systemd-analyze(1)) [7]. Our lab machine took 3 seconds in the kernel, 8 in the initramfs and 48 for the services. It is slow because its processor is emulated in software, so do not compare your own figures with ours.

## The Kernel's Messages

In class Rahim saved the kernel's messages to a file with `sudo dmesg`, so that the class could search them. An ordinary user on Ubuntu gets "Operation not permitted" without sudo, and one kernel setting decides it.

```
dmesg | head -3
cat /proc/sys/kernel/dmesg_restrict
sudo dmesg > kernel-messages.txt
journalctl -k -b | head
```

The kernel documentation says `dmesg_restrict` "indicates whether unprivileged users are prevented from using dmesg(8) to view messages from the kernel's log buffer", and 1 means they are (Linux kernel documentation, sysctl kernel) [8]. On the lab machine it is 1. There is a second way in. The journal keeps the same messages, and the journalctl manual says that members of the groups systemd-journal, adm and wheel "can read all journal files" (systemd, journalctl(1)) [9]. The first user on Ubuntu is in adm, so `journalctl -k` works without sudo. Its first line tells you which Linux is running.

| You type | It shows |
|---|---|
| `ls -lh /boot` | kernels and initramfs files |
| `cat /proc/cmdline` | what GRUB gave the kernel |
| `ps -p 1` | the first program |
| `systemd-analyze` | how long each stage took |
| `journalctl -k -b` | the kernel's messages from this start |
| `sudo dmesg` | the same, straight from the kernel |

## When Did It Start

For an investigator a start is an event, and the journal keeps a list of them.

```
journalctl --list-boots
```

The manual describes a table of "boot numbers (relative to the current boot), their IDs, and the timestamps of the first and last message pertaining to the boot" [9]. A restart at two in the morning that nobody planned is worth a question. So is a gap in the list, if the journal kept fewer starts than the machine has had.

## Exercises

Allow twenty minutes.

1. Find out whether your machine started with UEFI or BIOS.
2. List `/boot` and find the newest kernel and its initramfs.
3. Read `/proc/cmdline` and find the root partition.
4. Run `systemd-analyze`. Which stage took longest?
5. Read the first ten kernel messages of this start with `journalctl -k -b`.
6. Run `journalctl --list-boots` and find the oldest start it remembers.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. GRUB has loaded the kernel and the initramfs. Which one runs first?
   <details><summary>Answer</summary>The kernel. It unpacks the initramfs and runs the small init inside it.</details>
2. An ordinary user on Ubuntu types `dmesg`. What happens?
   <details><summary>Answer</summary>Operation not permitted, because dmesg_restrict is 1. Use sudo dmesg, or journalctl -k if you are in the adm group.</details>
3. What does the z in vmlinuz mean?
   <details><summary>Answer</summary>Compressed. The vm goes back to vmunix, a Unix kernel with virtual memory.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Firmware, boot loader, kernel, initramfs, systemd. In the next lesson we open the boot menu itself.

## References

1. rhboot, "shim, a first-stage UEFI bootloader," README, https://github.com/rhboot/shim. Accessed 21 December 2026.
2. Ubuntu, "Summary for LTS users," Ubuntu 26.04 release notes, https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/. Accessed 22 December 2026.
3. Wikipedia, "vmlinux," https://en.wikipedia.org/wiki/Vmlinux. Accessed 21 December 2026.
4. systemd, "bootup(7): System bootup process," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man7/bootup.7.html. Accessed 21 December 2026.
5. Linux kernel documentation, "Ramfs, rootfs and initramfs," https://docs.kernel.org/filesystems/ramfs-rootfs-initramfs.html. Accessed 21 December 2026.
6. systemd, "systemd(1): systemd system and service manager," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/systemd.1.html. Accessed 21 December 2026.
7. systemd, "systemd-analyze(1): Analyze and debug system manager," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/systemd-analyze.1.html. Accessed 21 December 2026.
8. Linux kernel documentation, "Documentation for /proc/sys/kernel/," https://docs.kernel.org/admin-guide/sysctl/kernel.html. Accessed 21 December 2026.
9. systemd, "journalctl(1): Print log entries from the systemd journal," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/journalctl.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
