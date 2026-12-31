# 4.3 How Linux starts, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop.

1. `[ -d /sys/firmware/efi ] && echo UEFI || echo BIOS` printed UEFI. The folder exists only when the firmware started the system in UEFI mode.
2. `ls /boot` showed `vmlinuz-7.0.0-56-generic` as the newest kernel and `initrd.img-7.0.0-56-generic` beside it, with older ones and the links `vmlinuz` and `vmlinuz.old`. The newest installed is not always the running one; `uname -r` said 7.0.0-44, because the laptop had not been restarted since the update.
3. `cat /proc/cmdline` showed `root=UUID=486f97c9-...`. The root partition is given by its UUID, and `lsblk -f` or `findfs UUID=...` turns it into a device name.
4. `systemd-analyze` printed "Startup finished in 17.276s (firmware) + 13.246s (loader) + 5.089s (kernel) + 14.080s (userspace)". On ours the firmware took longest, then userspace. `systemd-analyze blame` lists the slow services.
5. `journalctl -k -b | head -10` begins with the kernel version line, "Linux version ...", then the command line and the memory map from the firmware.
6. `journalctl --list-boots` numbers the starts, 0 for this one and negative numbers before it. Ours went back to -5, on 20 November 2026; older starts had been removed to keep the journal within its size limit.
