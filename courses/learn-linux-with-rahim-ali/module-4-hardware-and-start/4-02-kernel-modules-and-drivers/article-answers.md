# 4.2 Kernel modules and drivers, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 3, 4 (the dry run) and 5 on an Ubuntu 24.04 laptop.

1. `lsmod | wc -l` printed 268. The first line is the header, so 267 modules.
2. `lsmod | sort -k3 -n | tail -1` sorts on the third column, the number of users. Ours was `nvidia` with 350, used by `nvidia_uvm`, `nvidia_drm` and `nvidia_modeset`. Users of a module also include running programs that hold it open, which is why the count can be far larger than the names listed.
3. `modinfo usbhid` gave `filename: /lib/modules/7.0.0-44-generic/kernel/drivers/hid/usbhid/usbhid.ko.zst` and the description "USB HID core driver". `.zst` means the file is compressed.
4. `modprobe -n -v dummy` printed the `insmod` line it would run, with the full path, and loaded nothing. `sudo modprobe dummy` loads it, `lsmod | grep dummy` shows it, and `sudo modprobe -r dummy` removes it again. The dry run also shows `numdummies=0`, an option Ubuntu sets, so no network card `dummy0` appears by itself; `sudo ip link add dummy0 type dummy` makes one while the module is loaded.
5. `cat /proc/interrupts > a`, wait a minute, `cat /proc/interrupts > b`, then `diff a b`. Each row is one source of interrupts, named at the end of the line, and each number column is one processor. Even five seconds apart, 23 rows had changed on ours. Type or move the mouse in between, and the row of the keyboard or touchpad grows with you.
