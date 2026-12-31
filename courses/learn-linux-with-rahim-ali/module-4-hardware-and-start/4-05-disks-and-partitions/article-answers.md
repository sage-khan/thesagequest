# 4.5 Disks and partitions, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps erase a USB stick, so we did not run them on our laptop. They describe what you should see.

1. `lsblk -o NAME,SIZE,MODEL,SERIAL,TRAN` shows the stick as a line with `TRAN` usb, a size that matches the stick and the maker's model, for instance `sdb 14.6G SanDisk Ultra usb`.
2. Pull the stick out and run `lsblk` again; the line that vanished is the stick. Plug it back and check that the name is the same. Your own disk never disappears.
3. `sudo fdisk /dev/sdb`, then `o` for a new MBR table, `n` and `p` for the first partition with `+4G`, `n` and `p` again with the rest, then `t`, partition 1, `c`, which is "W95 FAT32 (LBA)". `p` shows the plan; nothing is written yet.
4. `w` writes the table. Then `sudo mkfs.vfat -F 32 /dev/sdb1` and `sudo mkfs.ext4 /dev/sdb2`. `lsblk -f` shows `vfat` and `ext4`.
5. `sudo mount /dev/sdb2 /mnt`, `sudo cp /etc/hostname /mnt/`, `ls /mnt`, then `sudo umount /mnt`. If umount says the target is busy, a terminal is still inside `/mnt`; `cd` out first.
6. `sudo blockdev --setro /dev/sdb`, then `sudo blockdev --getro /dev/sdb` prints 1, and a write to the device is refused. `sudo blockdev --setrw /dev/sdb` sets it back. This is a software lock in the kernel and it is gone at the next plug-in, which is why a forensic copy also uses a hardware write blocker.
