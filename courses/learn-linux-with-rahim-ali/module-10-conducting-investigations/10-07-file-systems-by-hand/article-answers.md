# 10.7 File systems by hand, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answer 4 on an Ubuntu 24.04 laptop, filling the image with `mkfs.ext4 -d` and deleting with `debugfs -w`, which need no root. The FAT steps need a mount, so they describe what the lesson showed.

1. In a FAT32 image with two files, after one is deleted, its directory entry stays and only its first byte becomes `E5`. In the lesson's image, `e5 4f 54 45 20 20 20 20 54 58 54` was the entry of `NOTE.TXT` with the N replaced. The first cluster comes from bytes 20 and 21 (high half) and 26 and 27 (low half), the size from bytes 28 to 31, the time from 22 and 23 and the date from 24 and 25, all little-endian.
2. After `dd if=/dev/zero of=fat.img bs=512 count=1 conv=notrunc`, the table is gone, but the FAT boot sector at the partition's start remains. Search for it with `grep -obUa 'FAT32   ' fat.img`; the boot sector holds that text at its offset 0x52, so take the first hit, subtract 0x52 and divide by 512 for the first sector. A second hit six sectors later is the backup boot sector. Then `printf 'label: dos\nstart=<that sector>, type=c\n' | sfdisk fat.img` writes the table again.
3. `sudo mount -o ro,loop,offset=$((<sector>*512)) fat.img /mnt` and `ls -la /mnt` list the file that remained.
4. ```
   mkdir src && echo "plan for monday" > src/plan.txt && echo notes > src/notes.txt
   truncate -s 16M e.img && mkfs.ext4 -F -d src e.img
   debugfs -w -R 'rm plan.txt' e.img
   debugfs -R 'ls -d /' e.img
   ```

   The listing showed `notes.txt` with its inode number and `<13> (4020) plan.txt`, the angle brackets marking a deleted entry and 13 its old inode.
5. Every value with its offset and its bytes as read, for instance "0x0B, bytes per sector, 00 02, 512" and "0x0D, sectors per cluster, 01". A reader must be able to repeat each one.
