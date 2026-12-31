# 10.3 A forensic copy, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 and 3 on an Ubuntu 24.04 laptop, on a file. Attaching and mounting in answers 2 and 4 need root, so they describe what you should see.

1. ```
   truncate -s 64M disk.img
   mkfs.ext4 -F disk.img
   ```

   Putting a file on it needs a mount, or `mkfs.ext4 -F -d somefolder disk.img`, which fills the file system from a folder without root.
2. `sudo losetup -r -f --show disk.img` prints the loop device, such as `/dev/loop0`, and `sudo blockdev --getro /dev/loop0` prints 1. `sha256sum disk.img` gives the fingerprint of the original.
3. `dd if=disk.img of=dd.img bs=4M` and `ddrescue disk.img rescue.img rescue.map` made two images, and all three files gave the same SHA-256, ours beginning `ad6071d7`. The original's hash after imaging matched its hash before, proof that copying did not change it. ddrescue's map file records which parts were read, which matters on a failing disk.
4. `sudo mount -o ro,noload dd.img /mnt` mounts it read-only; `noload` stops ext4 from replaying its journal, which would write even on a read-only mount. `touch /mnt/x` fails with "Read-only file system", and the image's hash is unchanged afterwards.
5. A note line such as `2026-12-31T04:25:00Z imaged disk.img to dd.img and rescue.img, all three SHA-256 ad6071d7...`, then the five fields, i.e. case number, evidence number, description (here a 64 MiB file, ext4), notes (where it came from and who took it) and destination (a folder on another disk).
