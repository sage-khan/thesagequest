# 5.9 LVM and ZFS on a running system

*Grow a disk while it is in use, keep two copies, and take snapshots*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Why a layer between disks and files

His course outline promised one more thing about disks. Managing them while the machine runs.

A partition has a fixed size. A logical volume does not.

LVM has three layers.

**The three layers of LVM**

| Layer | What it is | Made with |
|---|---|---|
| PV | a disk or partition handed to LVM | pvcreate |
| VG | a pool of space made from PVs | vgcreate |
| LV | a slice of the pool that gets a file system | lvcreate |

## LVM on two new disks

We plug in two empty disks.

![Two empty disks, 1 GB each. The system disk is not touched.](images/lvm-01-disks.png)

*Two empty disks, 1 GB each. The system disk is not touched.*

The disk the system runs on stays as it is. We give the first disk to LVM to manage.

![The first disk becomes a physical volume. And a volume group called data.](images/lvm-02-vg.png)

*The first disk becomes a physical volume. And a volume group called data.*

And make a volume group from it. Take a slice of the group.

![A 600 MB logical volume called notes. It gets ext4, like any partition.](images/lvm-03-lv.png)

*A 600 MB logical volume called notes. It gets ext4, like any partition.*

Give it a file system, as with any partition. And then we mount it.

![Mounted by its name in /dev/data. 574 MB to use at /mnt/notes.](images/lvm-04-mount.png)

*Mounted by its name in /dev/data. 574 MB to use at /mnt/notes.*

Here is the space it gives us. The group still has room.

![420 MB of the group still free.](images/lvm-05-vgs.png)

*420 MB of the group still free.*

Say we need more space. Add the second disk to the group.

![The second disk joins the group. Now 2 GB, and 1.4 GB free.](images/lvm-06-extend.png)

*The second disk joins the group. Now 2 GB, and 1.4 GB free.*

The group is twice as big. Grow the volume.

![One more gigabyte. Minus r grows the file system too.](images/lvm-07-grow.png)

*One more gigabyte. Minus r grows the file system too.*

Nothing was unmounted.

![Done while the volume stayed mounted. From 574 MB to 1.6 GB.](images/lvm-07-grow.png)

*Done while the volume stayed mounted. From 574 MB to 1.6 GB.*

And the file system is almost three times its size. One volume now sits on two disks.

![The volume now spans both disks.](images/lvm-08-pvs.png)

*The volume now spans both disks.*

## ZFS, pool and file system in one

ZFS does all of this in one tool.

We wipe the two disks and make a pool.

![One command: a pool called tank, mirrored on two disks. Both disks hold the same data. One can fail. No errors.](images/zfs-01-pool.png)

*One command: a pool called tank, mirrored on two disks. Both disks hold the same data. One can fail. No errors.*

A mirror. Each disk keeps a full copy. And the pool is healthy. Make a file system in the pool.

![A file system inside the pool. No mkfs, no fstab line. Mounted at /tank/notes already.](images/zfs-02-list.png)

*A file system inside the pool. No mkfs, no fstab line. Mounted at /tank/notes already.*

It is mounted at once. Write a file, and take a snapshot.

![A snapshot of the file system. Then the file is deleted by mistake.](images/zfs-03-snap.png)

*A snapshot of the file system. Then the file is deleted by mistake.*

Now delete the file by mistake. The folder is empty. Roll back, and it returns.

![Rolled back, and the file is there again.](images/zfs-04-rollback.png)

*Rolled back, and the file is there again.*

A snapshot costs almost nothing at first.

![The snapshot takes 13 KB. Compression is on, by default.](images/zfs-05-snaps.png)

*The snapshot takes 13 KB. Compression is on, by default.*

And the data is compressed on its own. So which one to use?

**LVM or ZFS**

|   | LVM | ZFS |
|---|---|---|
| File system | any: ext4, xfs | its own |
| Grow | vgextend, lvextend -r | add disks to the pool |
| Copies | RAID types of LVM | mirror or raidz |
| Snapshots | yes | yes, and cheap |
| Ubuntu package | lvm2 | zfsutils-linux |

Whichever you choose, keep an eye on the space.

## Snapshots for investigators

Snapshots protect your data. They also answer the first question after an attack.

## Your turn

Do this on a virtual machine with spare disks, never on the one you work on.

A short check. Which command grows a volume and its file system together?

L V extend with -r. A mirror of two disks loses one. What happens to the data?

It is still there, on the other disk. LVM to grow, ZFS to pool, mirror and take snapshots. Next, names and addresses on a network.

## Your turn

1. In a virtual machine, add two small disks and take a snapshot of the machine.
2. Make a volume group from one disk and a 500 MB volume with ext4, then mount it.
3. Add the second disk and grow the volume with lvextend -r while it is mounted.
4. On two fresh disks, make a ZFS mirror, snapshot it, delete a file, roll back.

## Check yourself

1. Which command grows a logical volume and its file system together?

   - vgextend
   - lvextend -r
   - pvcreate
   - mkfs.ext4

   <details><summary>Answer</summary>lvextend -r. Minus r calls resize2fs for ext4.</details>

2. A ZFS mirror of two disks loses one disk. What happens to the data?

   - it is all lost
   - it is still there
   - it becomes read-only forever
   - only the snapshots remain

   <details><summary>Answer</summary>it is still there. A mirror of N disks survives N minus 1 failing.</details>

## Sources

- lvm(8), vgextend(8), lvextend(8)
- OpenZFS: zpool-create(8), zpoolconcepts(7), zfsconcepts(7)
- OpenZFS: zfs-snapshot(8), zfs-rollback(8), zfsprops(7)
