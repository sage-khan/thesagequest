# Grow the Disk While It Runs

*An article to go with lesson 5.9 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

No class film covers this lesson. Rahim's course brochure and his outline for a second course both promise that students will "use logical volume management" and "monitor disc use," and in lesson 0.9 we only chose LVM or ZFS when installing. So this lesson keeps his promise on a running machine. We plugged two empty 1 GB disks into our lab machine as USB storage and left the system disk alone. Everything was destroyed and the packages removed afterwards.

## Why a Layer in Between

A partition sits on one disk, in one fixed place. Growing it needs free space right behind it, and a second disk cannot help at all. A logical volume can grow while it is in use, even onto another disk. LVM and ZFS both put a layer between the disks and the file systems to make that possible. The LVM manual puts its job in one line. LVM "provides tools to create virtual block devices from physical devices" (LVM2, lvm(8)) [1].

LVM has three layers.

| Layer | What it is | Made with |
|---|---|---|
| PV | a disk or partition handed to LVM | pvcreate |
| VG | a pool of space made from PVs | vgcreate |
| LV | a slice of the pool that gets a file system | lvcreate |

## LVM on Two New Disks

lvm2 is not installed on a desktop set up without LVM, so we installed it first. Then the first disk became a physical volume and the start of a volume group called data.

```
lsblk
sudo apt install lvm2
sudo pvcreate /dev/sda
sudo vgcreate data /dev/sda
sudo lvcreate -L 600M -n notes data
sudo mkfs.ext4 /dev/data/notes
sudo mkdir -p /mnt/notes
sudo mount /dev/data/notes /mnt/notes
df -h /mnt/notes
sudo vgs
```

Check lsblk first, every time. On our machine the two new disks were sda and sdb, and on yours sda may be the system disk. The new volume has a name of its own, `/dev/data/notes`, and takes ext4 like any partition. df gave 574 MB to use at `/mnt/notes`, and vgs showed 420 MB of the group still free.

Now say we need more room. Add the second disk to the group and grow the volume.

```
sudo pvcreate /dev/sdb
sudo vgextend data /dev/sdb
sudo lvextend -r -L +1G data/notes
df -h /mnt/notes
sudo pvs
```

vgextend "adds one or more PVs to a VG," which "increases the space available for LVs in the VG" (LVM2, vgextend(8)) [2]. The group was now 2 GB, with 1.4 GB free. The `-r` of lvextend does the second half of the job. It will "resize the fs using the fs-specific resize command," naming resize2fs for ext4 and xfs_growfs for XFS (LVM2, lvextend(8)) [3]. On our machine it ran resize2fs, which reported an on-line resize, and nothing was unmounted. The file system went from 574 MB to 1.6 GB, almost three times its size, and pvs showed one volume spread over two disks.

## ZFS, Pool and File System in One

ZFS does all of this in one tool. It is the volume manager and the file system together. It pools disks, can keep copies, checks every block and takes snapshots. The package on Ubuntu is zfsutils-linux.

We wiped the two disks, then made a pool from them.

```
sudo apt install zfsutils-linux
sudo zpool create tank mirror /dev/sda /dev/sdb
sudo zpool status tank
```

One command made a pool called tank, mirrored on both disks. The OpenZFS manual says a mirror "with N disks of size X can hold X bytes and can withstand N-1 devices failing, without losing data" (OpenZFS, zpoolconcepts(7)) [4]. With two disks, one can fail. zpool status reported the pool healthy, with no errors.

```
sudo zfs create tank/notes
zfs list
```

A file system inside the pool needs no mkfs and no fstab line. ZFS "automatically manages mounting and unmounting file systems without the need to edit the /etc/fstab file" (OpenZFS, zfsconcepts(7)) [5], and ours was already mounted at `/tank/notes`.

## A Snapshot Saves the Day

```
echo "important" | sudo tee /tank/notes/plan.txt
sudo zfs snapshot tank/notes@before
sudo rm /tank/notes/plan.txt
sudo zfs rollback tank/notes@before
cat /tank/notes/plan.txt
```

We wrote a file, took a snapshot, then deleted the file by mistake. The folder was empty. One rollback, and the file was back. The manual describes what just happened. "All data that has changed since the snapshot is discarded, and the dataset reverts to the state at the time of the snapshot" (OpenZFS, zfs-rollback(8)) [6]. Note the whole sentence. A rollback throws away everything written after the snapshot, the good with the bad, and by default it only goes back to the newest one [6].

```
zfs list -t snapshot
zfs get compression,checksum tank/notes
```

The snapshot took 13 KB. A snapshot is "a read-only copy of a file system or volume" that can be "created extremely quickly, and initially consume no additional space within the pool" [5]. It grows only as the live data moves away from it. Compression was on as well, without our asking. For compression the manual gives on as "the default," and checksum defaults to on too (OpenZFS, zfsprops(7)) [7].

## Which One?

| | LVM | ZFS |
|---|---|---|
| File system | any, such as ext4 or xfs | its own |
| Grow | vgextend, lvextend -r | add disks to the pool |
| Copies | RAID types of LVM | mirror or raidz |
| Snapshots | yes | yes, and cheap |
| Ubuntu package | lvm2 | zfsutils-linux |

LVM keeps the file system you already know and fits almost anywhere. ZFS brings checksums, mirrors and cheap snapshots in one design, and asks you to learn its own commands. Whichever you choose, keep an eye on the space. `df -h` shows the file systems, `zfs list` the pools, and from lesson 1.4 `du -sh` what one folder takes.

## Snapshots for Investigators

Snapshots protect your data, and they also answer the first question after an attack, which is what changed. A snapshot is "a consistent image of a dataset at a specific point in time" (OpenZFS, zfs-snapshot(8)) [8], so on a server you cannot stop you can copy from it while the server keeps writing.

```
sudo zfs diff tank/notes@before tank/notes
```

zfs diff compares a snapshot with the live file system and marks each path. A minus means "the path has been removed," a plus that it "has been created," M "modified" and R "renamed" (OpenZFS, zfs-diff(8)) [9]. Run it against the last good snapshot and you have the list of every file an intruder touched in that file system.

## Exercises

Allow forty minutes, on a virtual machine with two spare disks and a snapshot of the machine.

1. Add two small disks to the virtual machine and find them with lsblk.
2. Make a volume group from one disk and a 500 MB volume with ext4, then mount it.
3. Add the second disk and grow the volume with `lvextend -r` while it is mounted.
4. Remove the LVM setup, wipe the disks, and make a ZFS mirror from them.
5. Snapshot a file system, delete a file, and roll back.
6. Change a file and list the change with zfs diff.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which command grows a logical volume and its file system together?
   <details><summary>Answer</summary>lvextend -r. The r calls resize2fs for ext4.</details>
2. A ZFS mirror of two disks loses one disk. What happens to the data?
   <details><summary>Answer</summary>It is still there, on the other disk. A mirror of N disks survives N minus 1 failing.</details>
3. You roll back to a snapshot from Monday. What happens to Tuesday's new files?
   <details><summary>Answer</summary>They are discarded. Copy them out first if you need them.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. LVM to grow volumes, ZFS to pool, mirror and snapshot. In the next lesson we leave the disks and look at how machines find each other by name.

## References

1. LVM2, "lvm(8): LVM tools," Linux manual page, https://man7.org/linux/man-pages/man8/lvm.8.html. Accessed 21 December 2026.
2. LVM2, "vgextend(8): Add physical volumes to a volume group," Linux manual page, https://man7.org/linux/man-pages/man8/vgextend.8.html. Accessed 21 December 2026.
3. LVM2, "lvextend(8): Add space to a logical volume," Linux manual page, https://man7.org/linux/man-pages/man8/lvextend.8.html. Accessed 21 December 2026.
4. OpenZFS, "zpoolconcepts(7): overview of ZFS storage pools," https://openzfs.github.io/openzfs-docs/man/master/7/zpoolconcepts.7.html. Accessed 21 December 2026.
5. OpenZFS, "zfsconcepts(7): overview of ZFS concepts," https://openzfs.github.io/openzfs-docs/man/master/7/zfsconcepts.7.html. Accessed 21 December 2026.
6. OpenZFS, "zfs-rollback(8): roll ZFS dataset back to snapshot," https://openzfs.github.io/openzfs-docs/man/master/8/zfs-rollback.8.html. Accessed 21 December 2026.
7. OpenZFS, "zfsprops(7): native and user-defined properties of ZFS datasets," https://openzfs.github.io/openzfs-docs/man/master/7/zfsprops.7.html. Accessed 21 December 2026.
8. OpenZFS, "zfs-snapshot(8): create snapshots of ZFS datasets," https://openzfs.github.io/openzfs-docs/man/master/8/zfs-snapshot.8.html. Accessed 21 December 2026.
9. OpenZFS, "zfs-diff(8): show difference between ZFS snapshots," https://openzfs.github.io/openzfs-docs/man/master/8/zfs-diff.8.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
