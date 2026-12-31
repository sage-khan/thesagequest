# 4.4 GRUB, the boot menu, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 and 2 on an Ubuntu 24.04 laptop. Answers 3 to 6 change how the machine starts, so they belong in a virtual machine, and they describe what you should see there.

1. Without comment lines, ours held `GRUB_DEFAULT=0`, `GRUB_TIMEOUT_STYLE=hidden`, `GRUB_TIMEOUT=0` and `GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"` with one extra option. Hidden with 0 seconds means the menu appears only if you press Escape at the right moment.
2. `ls /etc/grub.d` listed `00_header`, `05_debian_theme`, `10_linux`, `10_linux_zfs`, `20_linux_xen`, `20_memtest86+`, `30_os-prober`, `30_uefi-firmware`, `40_custom`, `41_custom` and a few more. `10_linux` writes the entries for Ubuntu and its kernels.
3. `sudo nano /etc/default/grub`, change the two lines to `GRUB_TIMEOUT_STYLE=menu` and `GRUB_TIMEOUT=5`, and save. Nothing changes until the next step.
4. `sudo update-grub` prints "Generating grub configuration file", a line "Found linux image" for each kernel, and "done". After the restart the menu waits five seconds.
5. `e` shows the entry, with lines such as `linux /boot/vmlinuz-... root=UUID=... ro quiet splash` and `initrd /boot/initrd.img-...`. Changes made here count for this one start only. Esc goes back to the menu without starting anything.
6. Advanced options holds two entries per kernel, the kernel itself and its recovery mode. With two kernels kept, that makes four.
