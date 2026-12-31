# 0.12 When it does not start, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. One press, while the logo shows. Pressing Escape again and again can skip past the menu to the GRUB command line; if that happens, type `normal`.
2. The Advanced options line lists every kernel kept on the disk, the newest first, and a recovery mode for each. The second kernel in the list is the older one. Escape takes you back.
3. `lsblk -f` shows the small `vfat` partition mounted at `/boot/efi` and the large `ext4` one at `/`, for instance `nvme0n1p1` and `nvme0n1p2`. An encrypted install shows `crypto_LUKS` for the large one, with the volume inside it.
4. Write the exact names, for instance `nvme0n1p1` and `nvme0n1p2`. On a bad day you will need them without a working computer to look them up.
5. `normal` starts GRUB's normal mode, which reads its configuration again. Since Ubuntu hides the menu, one press of Escape then shows it, as on our test machine. If the menu does not come, the configuration file itself is missing, and recovery from the stick is the next step.
