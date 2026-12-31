# 0.10 Dividing the disk by hand, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. The installer stick is the small one, the size of your stick and often marked with the image's name. The real disk is the size you gave the virtual machine.
2. On an empty UEFI disk the installer adds a FAT32 partition of about 1 GB, mounted at `/boot/efi`, as soon as you choose the disk.
3. "New partition" on the free space, 50 GB or more, ext4, mount point `/`. Then a second one with the rest, ext4, mount point `/home`. The Next button becomes active as soon as `/` exists.
4. Check that `/` and `/home` have the Format tick, since both are new, and that the boot loader goes to the real disk.
5. After the second install, `ls ~` in the new system shows the file again, as long as `/home` was set without Format. If the file is gone, the tick was on. Your user name must be the same in both installs, or the old folder sits beside the new one under `/home` with the old name.
