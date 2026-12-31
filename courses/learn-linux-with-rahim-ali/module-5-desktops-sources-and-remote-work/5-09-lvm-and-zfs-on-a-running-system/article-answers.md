# 5.9 LVM and ZFS on a running system, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps erase two disks, so we did not run them on our laptop. They describe what you should see in the virtual machine.

1. `lsblk` shows two new disks with no partitions, for instance `sda` and `sdb` of 2 GB each, besides the system disk `vda`. Check sizes before every step below.
2. ```
   sudo apt install lvm2
   sudo pvcreate /dev/sda
   sudo vgcreate data /dev/sda
   sudo lvcreate -L 500M -n notes data
   sudo mkfs.ext4 /dev/data/notes
   sudo mkdir -p /mnt/notes && sudo mount /dev/data/notes /mnt/notes
   df -h /mnt/notes
   ```

   df shows a little under 500 MB, since ext4 keeps some for itself.
3. `sudo pvcreate /dev/sdb`, `sudo vgextend data /dev/sdb`, then `sudo lvextend -r -L +1G data/notes`. `-r` grows the file system in the same step, while it stays mounted, and `df -h /mnt/notes` shows the new size. `sudo pvs` shows both disks in the group.
4. ```
   sudo umount /mnt/notes
   sudo lvremove data/notes
   sudo vgremove data
   sudo pvremove /dev/sda /dev/sdb
   sudo wipefs -a /dev/sda /dev/sdb
   sudo apt install zfsutils-linux
   sudo zpool create tank mirror /dev/sda /dev/sdb
   sudo zpool status tank
   ```

   The status shows `mirror-0` with both disks ONLINE.
5. ```
   sudo zfs create tank/notes
   echo important | sudo tee /tank/notes/plan.txt
   sudo zfs snapshot tank/notes@before
   sudo rm /tank/notes/plan.txt
   sudo zfs rollback tank/notes@before
   cat /tank/notes/plan.txt
   ```

   The file is back. A rollback throws away everything written after the snapshot.
6. `echo changed | sudo tee -a /tank/notes/plan.txt`, then `sudo zfs diff tank/notes@before tank/notes` prints `M` and the path, M for modified. A new file shows `+` and a removed one `-`.
