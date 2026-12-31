# Hash, Copy, Hash Again

*An article to go with lesson 10.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Evidence is examined on a copy, never on the original, and the copy must be proven identical. Rahim taught this with FTK Imager on Windows, field by field, and then set an imaging practical. On Linux the same steps take a handful of commands. Our evidence is a 64 MB disk file made for this lesson, with an ext4 file system on it, on our lab machine, Ubuntu 26.04.1. Nothing here touches a real disk.

## His Steps

1. Protect the original from writes.
2. Hash it, which gives the value before.
3. Copy every bit into an image file.
4. Hash the image, which gives the value after.
5. The two must match. Write both down.

NIST's forensic guide asks for one more hash than his list. "The message digest of the original media should then be computed again to verify that the imaging process did not alter the original media, and all results should be documented" (Kent et al. 2006) [1]. So step 4 has two halves, hash the image and hash the original a second time. The film shows the first half only, and the commands below add the second.

The first step needs a tool of its own. A write-blocker, in NIST's words, "is a hardware or software-based tool that prevents a computer from writing to computer storage media connected to it" [1]. The guide notes that Linux "can be set to boot with secondary devices not mounted," and adds that "attaching a hardware write-blocking device will ensure that integrity is maintained." With a real seized disk, use the hardware blocker. With our disk file, the kernel's own read-only switch does the job.

## Attach It Read-Only

```
ls -l ~/case
file ~/case/suspect.raw
L=$(sudo losetup -f --show -r ~/case/suspect.raw); echo $L
sudo blockdev --getro $L
lsblk -o NAME,SIZE,RO $L
```

The file was 67,108,864 bytes, and file called it "Linux rev 1.0 ext4 filesystem data." losetup's -r will "set up a read-only loop device" (util-linux, losetup(8)) [2], and it came up as /dev/loop18. blockdev --getro prints "1 if the device is read-only" (util-linux, blockdev(8)) [3], and it printed 1. lsblk agreed, 64M with RO set to 1.

## The Hash Before

```
sudo sha256sum $L | tee ~/case/pre.sha256
```

sha256sum will "print or check SHA256 (256-bit) checksums" (GNU coreutils, sha256sum(1)) [4]. Ours was

```
83e8677e74fc4e2c4810fb411481d38f2171fb3f65fcc81da0eec73690f295e9
```

That value went into a file and into the notes. NIST's guide of 2006 names MD5 and SHA-1 as the common algorithms [1]. Both are behind us now, and NIST announced in December 2022 that SHA-1 "should be phased out by Dec. 31, 2030, in favor of the more secure SHA-2 and SHA-3 groups of algorithms" (NIST 2022) [5]. SHA-256 belongs to SHA-2, which is why the course uses it.

## The Copy with dd

```
sudo dd if=$L of=~/case/image.dd bs=4M conv=noerror,sync iflag=fullblock
```

dd answered "67108864 bytes (67 MB, 64 MiB) copied, 0.595785 s, 113 MB/s." Two options matter. noerror means "continue after read errors," and sync will "pad every input block to size of 'ibs' with trailing zero bytes" (GNU coreutils, dd invocation) [6]. Together they keep going past a bad block and fill the gap with zeros, so every later byte stays in its place. The manual gives the same line as "a simple rescue method," and points out that "for failing storage devices, other tools come with a great variety of extra functionality," GNU ddrescue among them. One consequence of the padding is easy to miss. With bs=4M, a read error costs the whole four-mebibyte block in the copy, so a smaller block size loses less on a disk that is really failing.

## The Hash After

```
sudo sha256sum ~/case/image.dd; cat ~/case/pre.sha256
sudo sha256sum $L
```

The image gave the same 64 characters as the original, every one of them. The last line is NIST's extra check, the original hashed again, and it has to match as well.

## The Copy with ddrescue

A failing disk needs a gentler tool. GNU ddrescue "copies data from one file or block device (hard disc, cdrom, etc) to another, trying to rescue the good parts first in case of read errors" (GNU ddrescue manual) [7]. Its mapfile records what was read, so "you may interrupt the rescue at any time and resume it later at the same point." It comes in the gddrescue package.

```
sudo apt install gddrescue
sudo ddrescue -q $L ~/case/image2.dd ~/case/image2.map; echo exit $?
grep -v '^#' ~/case/image2.map
sudo sha256sum ~/case/image.dd ~/case/image2.dd
```

It exited with 0. Its mapfile held two lines. The status line, 0x03FF0000 + 1, gives the last position tried, the status character and the pass, where "+" means finished. The block line, 0x00000000 0x04000000 +, says that the range from byte 0 for 0x04000000 bytes, which is 67,108,864, was read without error [7]. Two tools, two images, one hash.

The manual adds a difference from dd worth knowing. "Ddrescue does not write zeros to the output when it finds bad sectors in the input" [7]. It also gives the warning that I would print on every evidence bag. "Never try to rescue a r/w mounted partition. The resulting copy may be useless. It is best that the device or partition to be rescued is not mounted at all, not even read-only."

## Opening the Image

```
sudo mkdir -p /mnt/img
sudo mount -o ro,loop,noload ~/case/image.dd /mnt/img
ls -l /mnt/img
findmnt -n -o TARGET,OPTIONS /mnt/img
sudo touch /mnt/img/test
sha256sum ~/case/image.dd
```

The image held lost+found and one file, orders.txt, 17 bytes. findmnt showed ro,relatime,norecovery. ro alone is not enough for ext4, since mounting a file system with a journal may replay it, and that is a write. noload stops it, and the ext4 manual says plainly, "Don't load the journal on mounting" (e2fsprogs, ext4(5)) [8]. The touch failed with "Read-only file system," and the hash was still the same.

## His Fields, Kept Here

FTK Imager asked for case details, and we keep them on Linux too.

| His field | Here |
|---|---|
| case number | the folder name and every note |
| evidence number | one per disk, on the bag and in the file name |
| description | make, model, capacity, serial number |
| notes | where it came from, who took it |
| destination | a clean drive, never the evidence disk |

One line goes into the notes, with the time in UTC.

```
printf '%s %s\n' "$(date -u +%FT%TZ)" 'image.dd and image2.dd from suspect.raw (read-only loop), sha256 equal to the source' | tee -a ~/case/notes.txt
```

Ours read "2026-12-22T11:27:20Z image.dd and image2.dd from suspect.raw (read-only loop), sha256 equal to the source." In the film the line was typed with a real line break inside the format, so only the appended line shows clearly. The command above is the one to type.

What you copy decides what you can find.

| Source | You get |
|---|---|
| the whole physical disk | every bit, with deleted files, free space and hidden partitions |
| one partition | only what is inside its borders |
| chosen folders | only live files, nothing deleted |

Then we cleaned up. The case folder and /mnt/img were gone, no loop device held the suspect file, ddrescue was removed again, and sudo was locked.

## Exercises

Allow forty minutes, in a virtual machine.

1. Make a small disk file with a file system, with truncate -s 64M and mkfs.ext4, and put one file on it.
2. Attach it read-only, check it with blockdev --getro, and hash it.
3. Image it with dd and with ddrescue, hash both images, then hash the original again.
4. Mount one image with ro,noload, try to write, and hash it once more.
5. Write one note line with the time in UTC, and fill in his five fields for your disk.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. How do you prove the image is identical to the original?
   <details><summary>Answer</summary>The same hash for the original before, the image after, and the original again. Any change, even one bit, gives a different hash.</details>
2. Which tool copies the good parts of a failing disk first?
   <details><summary>Answer</summary>GNU ddrescue, and its mapfile lets it resume.</details>
3. Why noload on top of ro?
   <details><summary>Answer</summary>Without it, ext4 may replay its journal on mounting, which writes to the image.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's order holds, with NIST's extra hash added. Hash the original, copy it, hash the copy and the original again, and write it all down. In the next lesson we take a first look at malware, on a harmless sample we wrote ourselves.

## References

1. Kent et al. 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST SP 800-86, August 2006, section 4.2, https://doi.org/10.6028/NIST.SP.800-86. Accessed 22 December 2026.
2. util-linux, "losetup(8): set up and control loop devices," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/losetup.8.html. Accessed 22 December 2026.
3. util-linux, "blockdev(8): call block device ioctls from the command line," Linux manual page, https://man7.org/linux/man-pages/man8/blockdev.8.html. Accessed 22 December 2026.
4. GNU coreutils, "sha256sum(1): compute and check SHA256 message digest," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/sha256sum.1.html. Accessed 21 December 2026.
5. NIST 2022, "NIST Retires SHA-1 Cryptographic Algorithm," news release, 15 December 2022, https://www.nist.gov/news-events/news/2022/12/nist-retires-sha-1-cryptographic-algorithm. Accessed 21 December 2026.
6. GNU coreutils, "dd invocation," GNU Coreutils manual, https://www.gnu.org/software/coreutils/manual/html_node/dd-invocation.html. Accessed 22 December 2026.
7. GNU ddrescue, "GNU ddrescue Manual," https://www.gnu.org/software/ddrescue/manual/ddrescue_manual.html. Accessed 22 December 2026.
8. e2fsprogs, "ext4(5)," Linux manual page for the ext2, ext3 and ext4 file systems, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/ext4.5.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
