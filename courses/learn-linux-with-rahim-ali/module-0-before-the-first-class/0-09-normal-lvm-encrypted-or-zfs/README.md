# 0.9 Normal, LVM, encrypted or ZFS

*Six choices on one page, and the one that fits you*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## One question first

Now we come to the page that confuses nearly everybody. Normal, LVM, encrypted, ZFS. What should I press? Begin with one question. What happens if somebody steals this computer? When you can answer it, the rest is easy.

> **What happens if somebody steals this computer?**  
> Answer this question first. The rest of the page becomes easy.

## The six choices

This is the page. The first choice is no encryption. It is the normal way. Every book describes it, and every rescue tool can read it.

![No encryption. The normal way, and the simplest. Encrypt with a passphrase. Right for a laptop that travels. The chip in the computer holds the key. Grey when your computer cannot do it. LVM without encryption. Partitions that can grow later. ZFS, with and without encryption. The installer itself writes Experimental beside both.](images/inst-13-advanced-end.png)

*No encryption. The normal way, and the simplest. Encrypt with a passphrase. Right for a laptop that travels. The chip in the computer holds the key. Grey when your computer cannot do it. LVM without encryption. Partitions that can grow later. ZFS, with and without encryption. The installer itself writes Experimental beside both.*

The second one encrypts the disk with a passphrase. The third one lets a chip in your computer hold the key. Our lab machine is virtual, so it cannot use this one. On a real computer it needs the TPM two chip, with UEFI and Secure Boot switched on. Further down there is LVM without encryption. And two choices with ZFS. Read the small word beside them. Experimental. The makers of the installer wrote it there, so take it seriously.

## What lies on the disk

On the disk, the normal way is the one you know already. One small partition, and one big one.

**What lies on the disk**

| Disk | Parts, from the start of the disk |
|---|---|
| Normal | EFI; / (ext4) |
| LVM | EFI; /boot; a pool of space, and / in it (can grow later) |
| Encrypted | EFI; /boot (readable); locked, and the pool inside (needs your passphrase) |
| ZFS | EFI; /boot (zfs); swap; / (zfs, with checksums) |

LVM puts a layer between the disk and the partitions. The big part becomes a pool, and the system takes space from this pool. Later you can add another disk to the pool, and let the system grow while it is running.

![lvm](images/lvm-4.png)

The encrypted way uses the same pool, but it puts a lock around it. Without the passphrase, a thief sees only noise.

![luks](images/luks-3.png)

ZFS is a file system and a pool in one. It brings its own boot partition, and a separate swap.

## The same on a real computer

We installed Ubuntu three times on a test computer, and asked it each time what is on the disk. This is the normal way. Two lines, and no partition for swap, because the swap is a file.

![No encryption. Two partitions, and the system lies on the second one. Encrypted. First the lock, inside it the pool, inside the pool the system. ZFS. Two pools, and a swap partition between them.](images/lsblk-plain.png)

*No encryption. Two partitions, and the system lies on the second one. Encrypted. First the lock, inside it the pool, inside the pool the system. ZFS. Two pools, and a swap partition between them.*

This is the encrypted one. Read it from the outside to the inside. First the lock, then the pool, and in the pool the system. And this is ZFS. Two pools, and a swap partition between them. This swap is not encrypted.

## Encryption

Four things about encryption. It protects a computer that is switched off. While you are working, the disk is open.

**Before you encrypt**

1. It protects a computer that is switched off. While you work, the disk is open.
2. You type the passphrase at every start.
3. Lost passphrase, lost files. Nobody can open it for you.
4. Write it on paper, and keep the paper at home.

You type the passphrase at every start. If you lose it, your files are lost. There is no one you can call. So write it on paper, and keep the paper at home. Not in the laptop bag.

## Z F S

And what is so special about ZFS? It writes a checksum for all data. When the disk returns something wrong, it notices.

![zfs](images/zfs-3.png)

It can also freeze the state of your files in a moment. We call that a snapshot. But be careful. With only one disk, it can find the damage, and normally it cannot repair it. There is no second copy.

**ZFS, the good and the price**

1. It writes a checksum for all data, so it notices when something is damaged.
2. It can freeze the state of your files in a moment. This is a snapshot.
3. With one disk it finds the damage, but it has no second copy to repair it.
4. It wants more memory, with 4 GB or more advised for daily work.
5. It has its own commands, and fewer people can help you.

It wants more memory, and it has its own commands. If something breaks at night, fewer people can help you. And please remember this sentence. A snapshot is not a backup. It lies on the same disk, and it dies with the disk.

## The decision

If this is your first Linux, on a desktop at home, we recommend no encryption.

**Which one is yours?**

| Your situation | Choose |
|---|---|
| First Linux, a desktop at home | No encryption |
| A laptop that leaves the house | Encrypt with a passphrase |
| A server where disks are added later | LVM |
| A second machine, and a good backup | ZFS, if you want to learn it |

If it is a laptop and it leaves the house, encrypt it with a passphrase. LVM is useful on a server, when you know that disks will be added. And ZFS is for a second machine, when you want to learn it, and you have a good backup. You cannot change this later with a click. You would install again. So take one more minute now.

> **You cannot change this later with a click**  
> From normal to ZFS, or from normal to encrypted, means installing again. So take one more minute now.

## Running or switched off

Encryption changes the work of an investigator in the same way as the work of a thief. Switched off, the disk is unreadable to both of them. While the computer runs, the key sits in its memory, and the disk is open.

> **While an encrypted computer runs, its key sits in memory and the disk is open**  
> An investigator who finds one running thinks twice before pulling the plug. A copy made then may be the only readable one.

So an investigator who finds an encrypted laptop still running does not pull the plug first. A copy of the open files, made right then, may be the only one anyone can read.

When in doubt, take the simple one, and make a backup. The lesson after this one divides the disk by hand.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write one sentence. What would a thief find on your computer?
2. In a virtual machine, open the page with the six choices.
3. Choose the one that fits your sentence.
4. Go to the last page. Which new partitions are in the list?
5. Go back, choose another one, and compare the two lists.

## Check yourself

1. Your laptop is encrypted. It is switched on and you are logged in. A thief takes it out of your hands. Are your files protected?

   - Yes, they are encrypted
   - No, the disk is open while you work
   - Only the folder /home

   <details><summary>Answer</summary>No, the disk is open while you work. Encryption protects the computer when it is switched off. So lock the screen as well.</details>

2. You have one disk with ZFS. It reports a damaged file. Can it repair the file?

   - Yes, always
   - Yes, from the snapshot
   - Normally not, because there is no second copy

   <details><summary>Answer</summary>Normally not, because there is no second copy. The checksum shows the damage. For the repair you need a second disk, or your backup.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu documentation: Advanced disk setup
- OpenZFS documentation: FAQ, Ubuntu Root on ZFS
- Ubuntu Server documentation: LVM
- the installer itself, version 26.04.1
- man cryptsetup-luksSuspend
- NIST SP 800-86, section 5.2.2
- RFC 3227

---

Previous: [0.8 How a disk is divided](../../module-0-before-the-first-class/0-08-how-a-disk-is-divided/) · Next: [0.10 Dividing the disk by hand](../../module-0-before-the-first-class/0-10-dividing-the-disk-by-hand/)
