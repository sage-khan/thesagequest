# 5.8 What is mounted at start

*fstab, UUIDs and blkid, and how to change them without breaking the start*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The file system table

At the end of one class Rahim stopped and said, I am not sure I taught you this. Come to the whiteboard. It was this file.

> **One file tells the machine what to mount, and where, every time it starts**  
> A wrong line there can stop the start. Rahim advised practising in a virtual machine, with a snapshot taken first.

And this is where it comes in when the machine starts.

**Where fstab comes in**

| Step | What happens |
|---|---|
| 1 | the boot loader loads the kernel and the initramfs |
| 2 | the kernel unpacks the initramfs and runs its init |
| 3 | that init finds the root file system and mounts it |
| 4 | systemd reads fstab and mounts the rest |

Here it is on our machine.

![Root, found by its UUID. The EFI partition for the boot loader. And a swap file.](images/fstab-01-fstab.png)

*Root, found by its UUID. The EFI partition for the boot loader. And a swap file.*

The partition the computer starts from. And one more line. Each line has six fields. The last two are the zero and one he promised to explain.

**The six fields of a line**

| Field | Means |
|---|---|
| what | the device, best by UUID |
| where | the mount point |
| type | ext4, vfat, swap, sshfs |
| options | defaults, or a list such as nofail |
| dump | for the old dump program: 0 |
| pass | check order at start: 1 root, 2 others, 0 never |

## Names and UUIDs

Why the long numbers, and not simply sda?

> **sda today can be sdb tomorrow. The UUID stays with the file system**  
> Names follow the order in which disks are found at start. The UUID is written when the file system is made.

Here are our disks.

![The system disk. A new disk, sda, with no file system yet.](images/fstab-02-lsblk.png)

*The system disk. A new disk, sda, with no file system yet.*

And one we just plugged in. Each file system has its UUID.

![The same UUIDs as in fstab.](images/fstab-03-uuid.png)

*The same UUIDs as in fstab.*

## Adding a disk

Give the new disk a file system, and ask blkid for its UUID.

![A new file system, a new UUID.](images/fstab-04-mkfs.png)

*A new file system, a new UUID.*

Before touching fstab, keep a copy.

![A copy of fstab first. By UUID, nofail, checked after root.](images/fstab-05-line.png)

*A copy of fstab first. By UUID, nofail, checked after root.*

Then add one line. Now check the file, before any restart.

![No errors. After an edit, run sudo systemctl daemon-reload.](images/fstab-06-verify.png)

*No errors. After an edit, run sudo systemctl daemon-reload.*

And one more thing it tells us. Mount everything in the file.

![Mounted from fstab, as at the next start.](images/fstab-07-mount.png)

*Mounted from fstab, as at the next start.*

And see what the check does with a mistake.

![A typo, ext5, caught before any restart.](images/fstab-08-bad.png)

*A typo, ext5, caught before any restart.*

## A far folder at start

He mounted his home storage the same way, over SSH.

**A far folder in fstab**

| Field | For an sshfs folder |
|---|---|
| learner@server:project | the folder, as for sshfs |
| /mnt/far | where it appears |
| sshfs | the type |
| _netdev,nofail | wait for the network, start without it |
| 0 0 | no dump, no check |

## Mounting evidence

Mounting has one more use, and in it, a single wrong option can spoil a case.

> **Evidence is mounted so that nothing can be written to it**  
> Attach the image with losetup -r, then mount -o ro,noload,noexec,nodev. noload tells ext4 not to load its journal, and noexec keeps its programs from running.

Back up the file, name disks by UUID, and check before you restart. Next, disks that grow while the machine runs.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. In a virtual machine, take a snapshot.
2. Add a small second disk, make ext4 on it, read its UUID with blkid.
3. Copy fstab, then add a line for the disk with nofail.
4. Run findmnt --verify, then mount -a.
5. Restart the machine and see the disk mounted.

## Check yourself

1. Why does fstab name disks by UUID rather than sda or sdb?

   - UUIDs are shorter
   - names can change between starts
   - sda only works for USB
   - the kernel cannot read names

   <details><summary>Answer</summary>names can change between starts. The UUID stays with the file system.</details>

2. You added a line to fstab. What do you run before restarting?

   - nothing
   - findmnt --verify and mount -a
   - rm /etc/fstab.bak
   - mkfs on the disk again

   <details><summary>Answer</summary>findmnt --verify and mount -a. A mistake found now is not a machine that will not start.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- fstab(5), findmnt(8), blkid(8), mke2fs(8)
- systemd-fstab-generator(8), systemd.mount(5)
- kernel docs: ramfs, rootfs and initramfs
- sshfs(1)

---

Previous: [5.7 Files across machines](../../module-5-desktops-sources-and-remote-work/5-07-files-across-machines/) · Next: [5.9 LVM and ZFS on a running system](../../module-5-desktops-sources-and-remote-work/5-09-lvm-and-zfs-on-a-running-system/)
