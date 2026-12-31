# Module 4. Day four, second half: hardware and start

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions | Rahim on film |
|---|---|---|---|---|
| [4.1](4-01-virtual-machines/) | Virtual machines: KVM, VirtualBox, containers compared | 4 | 2 | 11.1 min |
| [4.2](4-02-kernel-modules-and-drivers/) | Kernel modules and drivers: `lsmod`, `modprobe`, `rmmod` | 5 | 2 | 10.2 min |
| [4.3](4-03-how-linux-starts/) | How Linux starts: firmware, boot loader, kernel, initramfs, systemd, `dmesg` | 5 | 2 | 16.6 min |
| [4.4](4-04-grub-the-boot-menu/) | GRUB, the boot menu | 5 | 2 | 3.7 min |
| [4.5](4-05-disks-and-partitions/) | Disks and partitions: `fdisk`, `parted`, `mkfs`, `dd`, mounting | 5 | 2 | 19.2 min |
| [4.6](4-06-processes/) | Processes: `ps`, `pstree`, `top`, `htop`, `kill` | 5 | 2 | in 4.3 |
| [4.7](4-07-services-and-logs/) | systemd units and logs: `systemctl`, `journalctl` | 5 | 2 | in 4.3 |
| [4.8](4-08-clock-and-log-rotation/) | Clock and logs: `timedatectl`, chrony, rsyslog, logrotate | 5 | 2 |  |

## What you practise

**[4.1](4-01-virtual-machines/) Virtual machines: KVM, VirtualBox, containers compared**

1. Count the vmx or svm flags on your machine.
2. Look for kvm in /proc/modules.
3. Compare uname -r with the release in /etc/os-release, on your machine and in a container if you have one.
4. Install virt-manager and look at its first window.

**[4.2](4-02-kernel-modules-and-drivers/) Kernel modules and drivers: `lsmod`, `modprobe`, `rmmod`**

1. Count the loaded modules on your machine.
2. Find which modules use snd, or another busy one.
3. Run modinfo on a module and find its file.
4. Dry-run modprobe on dummy, then load it and remove it with sudo.
5. Read /proc/interrupts twice and see which counts grow.

**[4.3](4-03-how-linux-starts/) How Linux starts: firmware, boot loader, kernel, initramfs, systemd, `dmesg`**

1. Find out if your machine started with UEFI or BIOS.
2. List /boot and find the newest kernel.
3. Read /proc/cmdline and find the root partition.
4. Run systemd-analyze. Which stage took longest?
5. Read the first ten kernel messages of this start.

**[4.4](4-04-grub-the-boot-menu/) GRUB, the boot menu**

1. Read /etc/default/grub.
2. List /etc/grub.d and find the script for Linux.
3. Set GRUB_TIMEOUT_STYLE=menu and GRUB_TIMEOUT=5.
4. Run sudo update-grub and restart.
5. In the menu, press e, read the entry, and leave with Esc.

**[4.5](4-05-disks-and-partitions/) Disks and partitions: `fdisk`, `parted`, `mkfs`, `dd`, mounting**

1. Plug it in and find its name, model and serial with lsblk.
2. Check twice that it is the stick, not your disk.
3. With sudo fdisk, make two partitions and set the first to type c.
4. Write, then make FAT32 on the first and ext4 on the second.
5. Mount the second one, copy a file in, and unmount it.

**[4.6](4-06-processes/) Processes: `ps`, `pstree`, `top`, `htop`, `kill`**

1. Find the PID of your shell with echo $$.
2. Start sleep 300 in the background and find it with pgrep.
3. End it with kill and its PID.
4. Run top, look at the load, and leave with q.
5. Compare the load from uptime with nproc.

**[4.7](4-07-services-and-logs/) systemd units and logs: `systemctl`, `journalctl`**

1. Read systemctl status cron and find its main PID.
2. Ask is-active and is-enabled for three services.
3. Stop cron with sudo, check it, then start it again.
4. Show the last ten lines of its log with journalctl -u cron.
5. Follow /var/log/syslog with tail -f and leave with Ctrl+C.

**[4.8](4-08-clock-and-log-rotation/) Clock and logs: `timedatectl`, chrony, rsyslog, logrotate**

1. Run timedatectl and check your time zone.
2. Compare date with date -u.
3. Run chronyc tracking and read the stratum.
4. Look at /etc/logrotate.d/rsyslog.
5. Find an old .gz log in /var/log and read it with zcat.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [Watching the disks, and logs in a window](reading/watching-the-machine.md), lessons 4.6 and 4.7

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
