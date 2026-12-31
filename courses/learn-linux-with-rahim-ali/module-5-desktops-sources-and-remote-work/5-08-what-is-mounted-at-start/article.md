# One Wrong Line Stops the Start

*An article to go with lesson 5.8 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

At the end of one class Rahim stopped, said he was not sure he had taught us this, and called everyone to the whiteboard. It was one file, `/etc/fstab`, the file system table. It tells the machine what to mount and where, every time it starts. A wrong line in it can stop that start, which is why his first advice was to practise in a virtual machine and take a snapshot before touching it. We followed that advice to the letter. On our lab machine we plugged in an empty 1 GB disk, backed up fstab, and afterwards restored it and compared it with the copy byte for byte.

## Where fstab Comes In

He said the initramfs comes before the kernel. The order is slightly different.

| Step | What happens |
|---|---|
| 1 | the boot loader loads the kernel and the initramfs |
| 2 | the kernel unpacks the initramfs and runs its init |
| 3 | that init finds the root file system and mounts it |
| 4 | systemd reads fstab and mounts the rest |

The kernel's documentation puts steps 2 and 3 in two sentences. The archive is "extracted into rootfs when the kernel boots up," and if it holds an init, the kernel "executes it as PID 1," and that process "is responsible for bringing the system the rest of the way up, including locating and mounting the real root device" (Linux kernel documentation, Ramfs, rootfs and initramfs) [1]. Lesson 4.3 walked the same path.

Step 4 works through a translator. systemd-fstab-generator "translates /etc/fstab ... into native systemd units early at boot and when configuration of the system manager is reloaded" (systemd, systemd-fstab-generator(8)) [2]. Hold on to that last part. It comes back in a minute.

## Six Fields

```
cat /etc/fstab
```

Our lab machine showed three lines, root found by its UUID, the EFI partition the computer starts from, and a swap file. Each line has six fields, and the last two are the zero and one he promised to explain.

| Field | Means |
|---|---|
| what | the device, best by UUID |
| where | the mount point |
| type | ext4, vfat, swap, sshfs |
| options | defaults, or a list such as nofail |
| dump | for the old dump program, 0 |
| pass | check order at start, 1 for root, 2 for others, 0 never |

The manual settles the last two. Field five "is used by dump(8)" and "defaults to zero (don't dump) if not present." Field six "is used by fsck(8) to determine the order in which filesystem checks are done at boot time," with 1 for the root file system and 2 for the others (util-linux, fstab(5)) [3].

## Why the Long Numbers

Why the long UUIDs, and not simply sda? Names like sda follow the order in which disks are found at start, so sda today can be sdb tomorrow after a new disk or a different USB port. The UUID stays with the file system, because it is written into it when the file system is made. mke2fs even takes `-U` to "set the universally unique identifier (UUID) of the file system" (e2fsprogs, mke2fs(8)) [4]. The other side of that coin is simple. Format the disk again and it gets a new UUID, and the old fstab line no longer finds it.

```
lsblk -f
sudo mkfs.ext4 /dev/sda
sudo blkid /dev/sda
```

lsblk showed our system disk, an NVMe, and the new one as sda, with no file system yet. On your machine sda may well be the system disk, so read lsblk before you type mkfs, as lesson 4.5 insisted. After mkfs, blkid gave the fresh UUID.

## Adding a Line Safely

```
sudo cp /etc/fstab /etc/fstab.bak
sudo mkdir -p /mnt/data
echo 'UUID=<the uuid from blkid>  /mnt/data  ext4  defaults,nofail  0  2' | sudo tee -a /etc/fstab
sudo findmnt --verify
sudo systemctl daemon-reload
sudo mount -a
findmnt /mnt/data
```

Keep a copy first. Then add one line, by UUID, with nofail, checked after root. nofail is the safety net. The manual says such a mount is "only wanted, not required," so "the boot will continue without waiting for the mount unit and regardless whether the mount point can be mounted successfully" (systemd, systemd.mount(5)) [5]. Without it, a missing disk can leave the machine waiting at start.

Then check the file before any restart. `findmnt --verify` will "verify /etc/fstab parsability and usability" (util-linux, findmnt(8)) [6], and on our machine it found no errors. It also reminded us to run `systemctl daemon-reload`, and now the generator from step 4 makes sense. Until systemd reloads, it still holds the units made from the old file. `mount -a` then mounted the disk from fstab, as the next start would.

Last, we made a mistake on purpose and wrote ext5 instead of ext4. findmnt caught it straight away, before any restart. A mistake found now is not a machine that will not start.

## A Far Folder at Start

He mounted his home storage the same way, over SSH.

| Field | For an sshfs folder |
|---|---|
| `trainee@192.0.2.10:project` | the folder, as for sshfs |
| `/mnt/far` | where it appears |
| `sshfs` | the type |
| `_netdev,nofail,IdentityFile=/home/student/.ssh/backup_key` | a network mount, start without it, use this key |
| `0 0` | no dump, no check |

His notes wrote the type as fuse.ssh. sshfs's manual says to "simply use sshfs as the file system type," with fuse.sshfs kept "for backwards compatibility" (SSHFS, sshfs(1)) [7]. `_netdev` tells systemd to treat the line as a network mount [5]. The same manual says that SSH options "can be given here as well" [7], and IdentityFile is worth giving. A mount at start is made by the system, not by you in your session, so it cannot use your agent, and naming the key in the line makes plain which one it uses. The address 192.0.2.10 is a documentation address, as in lesson 5.6.

## Mounting Evidence

Mounting has one more use, and in it a single wrong option can spoil a case. A plain read-only mount is not enough for an ext4 image. The mount manual warns that "ext3 and ext4 will replay the journal if the filesystem is dirty," and advises "the ro,noload mount options or set the block device itself to read-only mode" (util-linux, mount(8)) [8].

```
sudo losetup -r -f --show evidence.img
sudo mount -o ro,noload,noexec,nodev /dev/loop0 /mnt/evidence
```

`losetup -r` will "set up a read-only loop device" (util-linux, losetup(8)) [9], noload means "don't load the journal on mounting" (Linux, ext4(5)) [10], and noexec keeps programs on the image from running. Use the loop device that the first line prints. Hash the image before and after, as lesson 5.7 showed, and write both values down.

## Exercises

Allow thirty minutes, on a virtual machine with a snapshot.

1. Take a snapshot of the virtual machine.
2. Add a small second disk, make ext4 on it, and read its UUID with blkid.
3. Copy fstab, then add a line for the disk with nofail.
4. Run `findmnt --verify`, `systemctl daemon-reload` and `mount -a`.
5. Restart the machine and see the disk mounted.
6. Unplug the disk, restart again, and see that the machine still starts.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why does fstab name disks by UUID, and not as sda or sdb?
   <details><summary>Answer</summary>Names can change between starts. The UUID stays with the file system.</details>
2. You added a line to fstab. What do you run before restarting?
   <details><summary>Answer</summary>findmnt --verify, then systemctl daemon-reload and mount -a.</details>
3. Why is ro alone not enough for an ext4 evidence image?
   <details><summary>Answer</summary>ext4 may replay its journal and write to it. Use a read-only loop device and ro,noload.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Back up fstab, name disks by UUID, verify before you restart. In the next lesson the disks grow while the machine keeps running.

## References

1. Linux kernel documentation, "Ramfs, rootfs and initramfs," https://docs.kernel.org/filesystems/ramfs-rootfs-initramfs.html. Accessed 21 December 2026.
2. systemd, "systemd-fstab-generator(8): Unit generator for /etc/fstab," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/systemd-fstab-generator.8.html. Accessed 21 December 2026.
3. util-linux, "fstab(5): static information about the filesystems," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/fstab.5.html. Accessed 21 December 2026.
4. e2fsprogs, "mke2fs(8): create an ext2/ext3/ext4 file system," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/mke2fs.8.html. Accessed 21 December 2026.
5. systemd, "systemd.mount(5): Mount unit configuration," Linux manual page, https://man7.org/linux/man-pages/man5/systemd.mount.5.html. Accessed 21 December 2026.
6. util-linux, "findmnt(8): find a filesystem," Linux manual page, https://man7.org/linux/man-pages/man8/findmnt.8.html. Accessed 21 December 2026.
7. SSHFS, "sshfs(1): filesystem client based on SSH," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/sshfs.1.html. Accessed 21 December 2026.
8. util-linux, "mount(8): mount a filesystem," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/mount.8.html. Accessed 22 December 2026.
9. util-linux, "losetup(8): set up and control loop devices," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/losetup.8.html. Accessed 22 December 2026.
10. Linux, "ext4(5), served as ext2: the second extended file system," Linux manual page covering ext2, ext3 and ext4, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/ext4.5.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
