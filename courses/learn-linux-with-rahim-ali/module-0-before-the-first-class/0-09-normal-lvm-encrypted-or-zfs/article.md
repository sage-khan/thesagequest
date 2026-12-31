# What Would a Thief Find?

*An article to go with lesson 0.9 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

There is one page in the Ubuntu installer that confuses nearly everybody. It offers no encryption, encryption with a passphrase, encryption through a chip, LVM, and two flavours of ZFS. Most people read the list, feel stupid, and press the first option to make the feeling stop.

Rahim does not start with the options. He starts with a question. What happens if somebody steals this computer? Answer that honestly, and most of the page decides itself.

## Six Doors on One Page

Here is what the page offers in Ubuntu 26.04, as we saw it in our lab.

| Choice | What it gives | What it costs |
|---|---|---|
| No encryption | ext4 on one partition, which every book and every rescue tool knows | a thief with the disk can read it |
| Encrypt with a passphrase | LVM with LUKS encryption | a passphrase at every start, and lost means lost |
| Hardware-backed encryption | the key sits in the TPM chip, the disk opens by itself | a recovery key after firmware changes, whole disk only |
| LVM without encryption | partitions that can grow while in use, across disks | one more layer to understand |
| ZFS without encryption, marked Experimental | checksums on all data, snapshots, pools | memory, its own commands, fewer people who can help |
| ZFS with a passphrase, marked Experimental | the same, encrypted | both sets of costs |

Ubuntu's documentation names three of these as the recommended ones, and calls the passphrase option "the recommended option to encrypt your data" (Canonical, ubuntu.com, 2026) [1]. It lists LVM and ZFS as advanced features, and describes ZFS as "a powerful option for advanced users" [1]. The installer itself goes one step further and prints the word "Experimental" beside both ZFS choices. The people who wrote the installer put that word there. Take it seriously.

## The Chip That Holds the Key

The third choice deserves its own paragraph, because it is new. Ubuntu calls it hardware-backed disk encryption. The key is kept in the computer's TPM chip, and at every start the chip checks that the hardware and the critical boot software have not been altered. If they have, it refuses to unlock the disk unless you give the recovery key (Canonical, ubuntu.com, 2026) [2].

It needs UEFI firmware of version 2.5 or later, a TPM 2.0 chip and Secure Boot switched on. Ubuntu says most Intel and AMD systems made since 2018 qualify, and that most made since 2021 can unlock the disk automatically by default (Canonical, ubuntu.com, 2026) [3]. Our lab machine is virtual, so the installer refused this option there. On a real laptop it is worth a look, provided you keep the recovery key somewhere outside that laptop.

## Under the Floorboards

The lesson then shows what each choice actually builds on the disk. A normal install is the floor plan from the last lesson, one small starting partition and one big one.

LVM, logical volume management, puts a layer between the disk and the partitions. The big part of the disk becomes a pool, and the system takes its space from that pool. Ubuntu's server documentation explains the gain. Logical volumes "can span multiple disks", and LVM "can expand a partition while it is mounted" (Canonical, documentation.ubuntu.com, 2026) [4]. That is why it shines on servers that will get more disks later.

The encrypted install uses the same pool and puts a lock around it. Without the passphrase, a thief with the disk sees what looks like noise.

ZFS is a file system and a pool manager in one. It brings its own pool for `/boot`, a second pool for everything else, and a separate swap partition between them.

## The Same Three on Our Machine

We installed Ubuntu three times on one test machine and asked it each time with `lsblk` what was on the disk. The results are worth comparing.

| Install | What `lsblk` showed | Swap |
|---|---|---|
| No encryption, 60 GB | `/boot/efi` 1 GB, then `/` 58.9 GB ext4 | a file, `/swap.img`, 4 GB |
| Passphrase, 60 GB | `/boot/efi` 1 GB, `/boot` 2 GB, then a LUKS lock, inside it LVM, inside that `/` | a file inside the lock, so it is encrypted too |
| ZFS, 80 GB | `/boot/efi` 1 GB, pool `bpool` 2 GB, swap 4 GB, pool `rpool` 72.9 GB | a partition of its own, not encrypted |

Read the encrypted one from the outside in. First the lock, then the pool, and in the pool the system. Notice also that `/boot` stays outside the lock, on its own small partition, because the computer has to start something before it can ask you for the passphrase.

## Four Facts About Encryption

1. Encryption protects a computer that is switched off. While you are logged in and working, the disk is open.
2. You type the passphrase at every start, on a dark screen before the login screen. It is separate from your login password.
3. If you lose the passphrase, your files are lost. The installer warns you of this itself, and it offers no recovery key for this option. There is nobody you can call.
4. So write it on paper, and keep the paper at home. Not in the laptop bag.

## Why Is ZFS So Special?

ZFS writes a checksum for every block of data. When the disk hands back something wrong, ZFS notices. It can also freeze the state of your files at a moment in time, a snapshot, and go back to it later.

There is a catch the brochures skip. OpenZFS's own manual says ZFS "automatically repairs bad data from a good copy", and that to use this, "a pool must make use of some form of redundancy", meaning mirrored or RAID-Z groups of disks (OpenZFS, openzfs.github.io) [5]. A laptop with one disk has no second copy. It can find the damage and normally cannot repair it. The same manual goes on to say that running without redundancy "is strongly discouraged" [5].

ZFS also wants memory. The OpenZFS FAQ suggests 8 GB or more for the best performance, while noting that people run it with 2 GB or less (OpenZFS, openzfs.github.io) [6]. Its guide for Ubuntu recommends 4 GiB for normal performance in basic workloads (OpenZFS, openzfs.github.io) [7]. And it has its own commands, so when something breaks at night, fewer people around you can help.

Rahim closes this part with one sentence I would like every new user to keep. A snapshot is not a backup. It lies on the same disk, and it dies with that disk.

## The Decision

Here is the lesson's advice, which matches mine.

- First Linux, on a desktop that stays at home: no encryption.
- A laptop that leaves the house: encrypt with a passphrase, and keep the passphrase on paper at home.
- A server that will get more disks: LVM.
- ZFS: on a second machine, when you want to learn it and have a good backup.

None of this can be changed later with a click. Moving from ext4 to ZFS means installing again. So take one more minute on this page.

## Exercises

Do these in a virtual machine. Allow thirty minutes.

1. Write one sentence on what a thief would find on your computer today.
2. Start the installer and go to the page with the six choices.
3. Choose "No encryption", go to the last page, and note the partitions. Go back, choose "Encrypt with a passphrase", and compare.
4. On the passphrase page, read the warning about losing it, word for word.
5. Write down which choice you will use on your real computer, and why.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Your laptop is encrypted, switched on and logged in. A thief takes it out of your hands. Are your files protected?
   <details><summary>Answer</summary>No. The disk is open while you work. Lock the screen whenever you stand up.</details>
2. A single-disk ZFS system reports a damaged file. Can it repair the file?
   <details><summary>Answer</summary>Normally not. It found the damage, but there is no second copy to repair it from. That is what your backup is for.</details>
3. Why does the encrypted install keep `/boot` outside the lock?
   <details><summary>Answer</summary>The computer must start something before it can ask for the passphrase, and that something lives in `/boot`.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. When in doubt, take the simple one and make a backup. The next lesson divides the disk by hand.

## References

1. Canonical, 13 October 2026, "Advanced disk setup features," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/reference/advanced-disk-setup-features/. Accessed 20 December 2026.
2. Canonical, 2026, "Hardware-backed disk encryption," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/explanation/hardware-backed-disk-encryption/. Accessed 20 December 2026.
3. Canonical, 2026, "Hardware-backed disk encryption requirements," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/reference/hardware-backed-disk-encryption-requirements/. Accessed 20 December 2026.
4. Canonical, 2026, "About Logical Volume Management (LVM)," Ubuntu Server documentation, https://documentation.ubuntu.com/server/explanation/storage/about-lvm/. Accessed 20 December 2026.
5. OpenZFS, "zpoolconcepts(7)," OpenZFS documentation, https://openzfs.github.io/openzfs-docs/man/master/7/zpoolconcepts.7.html. Accessed 20 December 2026.
6. OpenZFS, "FAQ," OpenZFS documentation, https://openzfs.github.io/openzfs-docs/Project%20and%20Community/FAQ.html. Accessed 20 December 2026.
7. OpenZFS, "Ubuntu 22.04 Root on ZFS," OpenZFS documentation, https://openzfs.github.io/openzfs-docs/Getting%20Started/Ubuntu/Ubuntu%2022.04%20Root%20on%20ZFS.html. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
