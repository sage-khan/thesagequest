# 0.8 How a disk is divided, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. "Try Ubuntu" starts the live desktop without touching the disk. Ctrl+Alt+T opens the terminal.
2. `lsblk -e 7` leaves out device number 7, which is the loop devices that snap packages are mounted from.
3. The disk of the computer is the large one, for instance `nvme0n1` of 476.9G for a 512 GB disk. The stick is the small removable one, `sda` or `sdb`, with `RM` 1.
4. A typical Windows laptop gives three or four rooms, a small one of 100 to 300 MB, sometimes a tiny one of 16 MB that Microsoft reserves and that shows no file system, then the large one, then one of 500 MB to 1 GB at the end.
5. `lsblk -f -e 7` adds the file system. The starting partition is the small `vfat` one, the EFI system partition. Windows is the large `ntfs` one. Recovery is the other `ntfs` partition near the end, usually labelled "Recovery" or "WinRE". If the large one shows `BitLocker` instead of `ntfs`, it is encrypted, which lesson 0.5 dealt with.
