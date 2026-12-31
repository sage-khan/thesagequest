# 5.8 What is mounted at start, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps change `/etc/fstab` on a virtual machine, so we did not run them on our laptop. They describe what you should see.

1. In VirtualBox, Machine, Take Snapshot; in Virtual Machine Manager, the snapshot window. Name it "before fstab".
2. After adding a 1 GB disk, `lsblk` shows a new line such as `sdb` with no partitions. `sudo mkfs.ext4 /dev/sdb`, then `sudo blkid /dev/sdb` prints `UUID="..."` and `TYPE="ext4"`. Making the file system on the whole disk, without a partition, is fine for a practice disk.
3. ```
   sudo cp /etc/fstab /etc/fstab.bak
   sudo mkdir -p /mnt/data
   echo 'UUID=<the uuid>  /mnt/data  ext4  defaults,nofail  0  2' | sudo tee -a /etc/fstab
   ```

   The UUID stays the same when the disk moves to another port; a name such as `sdb` may not.
4. `sudo findmnt --verify` checks every line and prints "Success, no errors or warnings detected" or names the line it dislikes. `sudo systemctl daemon-reload` makes systemd read the new file, and `sudo mount -a` mounts everything not yet mounted. `findmnt /mnt/data` shows the disk.
5. After the restart, `findmnt /mnt/data` shows it again, mounted at start.
6. With the disk removed, the machine still starts, because `nofail` tells systemd not to wait for it. Without `nofail` it would wait about 90 seconds and then drop into emergency mode, which is why the snapshot was taken.
