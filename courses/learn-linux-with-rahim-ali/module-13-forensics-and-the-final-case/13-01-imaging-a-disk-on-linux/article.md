# One Disk, Three Copies, One Hash

*An article to go with lesson 13.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim taught imaging with FTK Imager on Windows. Choose the source, choose the format, fill in the case details, then verify. In lesson 10.3 we already copied a disk with dd and proved the copy with hashes. This lesson adds the Linux tools that match FTK Imager step for step, including the one that keeps the case details inside the image itself. The lab machine is Ubuntu 26.04.1, and the evidence is a 64 MB practice disk of our own.

## Three Formats

| Format | Holds |
|---|---|
| raw (.dd, .img) | every byte and nothing else, readable by any tool |
| E01 | every byte, optionally compressed, split into segments, with case details and a hash inside |
| AFF | an open format with its own case details |

E01 is the Expert Witness Compression Format, and the libewf tools say that ewfacquire "acquires media data in a format equivalent to EnCase and FTK imager, including meta data" (libewf, ewfacquire(1)) [1]. Rahim's FTK Imager writes it too, so an E01 made on Linux opens on his Windows tools and the other way round.

## FTK Imager, Step for Step

| Step | FTK Imager | Linux |
|---|---|---|
| protect the source | a write blocker | a write blocker, or losetup -r for an image file |
| copy and hash | create a disk image, E01 or dd | dcfldd, or ewfacquire |
| case details | the evidence item information | ewfacquire -C -E -e -D -N |
| verify | Verify Drive/Image | ewfverify |
| look inside | mount the image | ewfmount, read-only |

## Attached, Read-Only

```
L=$(sudo losetup -r -f --show ~/img-lab/disk.raw); echo $L; sudo blockdev --getro $L; lsblk -o NAME,SIZE,RO,FSTYPE,LABEL $L
```

The practice disk came up as /dev/loop18. blockdev printed 1, which means read-only, and lsblk agreed with RO 1, a size of 64M and a FAT file system labelled EVIDENCE. On a real disk a hardware write blocker does this job, as lesson 10.3 explained.

## dcfldd Hashes While It Copies

dcfldd is dd with forensic extras. Its manual lists "hashing on-the-fly," in which it "can hash the input data as it is being transferred," and hash=NAME accepts md5, sha1, sha256, sha384 or sha512, with md5 as the default (dcfldd(1)) [2]. We asked for SHA-256 and sent it to its own file with hashlog=.

```
cat dc.txt | tail -3; cat disk.dd.sha256
```

dcfldd reported "2048 blocks (64Mb) written," with 2048+0 records in and out. That fits its default block of 32768 bytes [2], since 2048 blocks of 32 KiB make 64 MiB. The hash file read "Total (sha256): c343db1b976f7a7649d13c923cee03aa349152e15af2a6bb52d9eb9e1a2d8846."

## ewfacquire Writes the E01

ewfacquire takes the case details as options. -C is the case number, -D the description, -e the examiner, -E the evidence number and -N the notes. With -d it will "calculate additional digest (hash) types besides md5," and -u runs it without questions [1]. A command along these lines produces our image.

```
ewfacquire -u -t disk -C LAB-01 -D 'practice disk' -E 1 -e analyst -N 'lesson 13.1' -d sha256 -c deflate:fast /dev/loop18
```

Its log ended with the acquiry started at 14:32:11, completed at 14:32:12, an MD5 of 27144c1769dba8a49442cfacc0c0dfb5, a SHA-256 of c343db1b...2d8846, the same value dcfldd gave, and "ewfacquire: SUCCESS." Note the -c. The manual gives "none (default)" as the compression level [1]. Leave it out, and the E01 is as large as the disk.

## The Details Travel with the Image

```
ewfinfo disk.E01 | grep -E 'Case number|Description|Examiner|Evidence number|Notes|Acquisition date|MD5|SHA256' | cut -c1-110
```

Case number LAB-01, description practice disk, examiner analyst, evidence number 1, notes lesson 13.1, acquisition date Tue Dec 22 14:32:11 2026, and the MD5. No SHA-256 line came back. This E01 stores the MD5 it was made with and keeps no SHA-256, even though ewfacquire calculated one.

## Verify, and Compare

```
grep -E 'hash|SUCCESS|FAILURE' ver.txt | cut -c1-110
```

ewfverify, which "verifies media data stored in EWF files" (libewf, ewfverify(1)) [3], read the whole image again. The MD5 stored in the file and the MD5 calculated over the data were both 27144c17...c0dfb5. For SHA-256 it said "SHA256 hash stored in file: N/A," then calculated one, c343db1b...2d8846. Its SUCCESS line speaks for the MD5, the only hash it had to compare with. The SHA-256 we compare ourselves, against dcfldd's log, and it matches.

```
ls -l disk.dd disk.E01 | cut -c24-; sudo sha256sum $L disk.dd | cut -c1-24,65-
```

disk.dd was 67,108,864 bytes and disk.E01 only 354,003, since a mostly empty disk compresses very well. The device itself, /dev/loop18, gave the SHA-256 beginning c343db1b976f7a7649d13c92, the same as dcfldd's.

## Looking Inside

```
mkdir -p ewf; sudo ewfmount disk.E01 ewf > /dev/null; sudo ls -l ewf | cut -c24-; sudo sha256sum ewf/ewf1 | cut -c1-24,65-; sudo umount ewf
```

ewfmount is "a utility to mount data stored in EWF files" (libewf, ewfmount(1)) [4]. It showed the E01 as a single raw file, ewf1, of 67,108,864 bytes, and its SHA-256 began c343db1b976f7a7649d13c92 once more. Any tool that reads raw images can now work on ewf1, and the E01 itself stays untouched.

Then we cleaned up. The lab folder was gone, ewf-tools removed, sudo locked, and losetup -a counted 18 loop devices, all of them the system's own snaps.

## Which One to Use?

Raw works with any tool. E01 suits an image that travels, since its details and its hash go with it. Whichever you choose, write the hashes into your notes as well, as lesson 12.3 asked. An MD5 in the image is a good check against damage, and a SHA-256 in your own notes is the one to rely on, since MD5 is no longer accepted where collision resistance matters (Turner and Chen 2011) [5].

## Exercises

Allow forty minutes, in a virtual machine.

1. Make a 64 MB practice disk with a FAT file system, and attach it read-only with losetup -r.
2. Image it with dcfldd, asking for SHA-256 in a hash log.
3. Image it again with ewfacquire, with your own case details, -d sha256 and -c deflate:fast.
4. Show with ewfinfo, ewfverify and sha256sum that the device, the raw copy and the E01 agree.
5. Mount the E01 with ewfmount, hash ewf1, and unmount it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which format keeps the case number inside the image?
   <details><summary>Answer</summary>E01. ewfinfo reads it back.</details>
2. What does ewfverify do?
   <details><summary>Answer</summary>It reads the image again, recomputes the hash and compares it with the one stored at acquisition.</details>
3. Why was our E01 so much smaller than the disk?
   <details><summary>Answer</summary>We asked for compression with -c, and a mostly empty disk compresses well. Without -c, ewfacquire does not compress.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. One disk, three copies, one hash. In the next lesson we open such an image in Autopsy.

## References

1. libewf, "ewfacquire(1)," Debian manual page, bookworm, ewf-tools, https://manpages.debian.org/bookworm/ewf-tools/ewfacquire.1.en.html. Accessed 22 December 2026.
2. dcfldd, "dcfldd(1)," Debian manual page, bookworm, https://manpages.debian.org/bookworm/dcfldd/dcfldd.1.en.html. Accessed 22 December 2026.
3. libewf, "ewfverify(1)," Debian manual page, bookworm, ewf-tools, https://manpages.debian.org/bookworm/ewf-tools/ewfverify.1.en.html. Accessed 22 December 2026.
4. libewf, "ewfmount(1)," Debian manual page, bookworm, ewf-tools, https://manpages.debian.org/bookworm/ewf-tools/ewfmount.1.en.html. Accessed 22 December 2026.
5. Turner and Chen 2011, "Updated Security Considerations for the MD5 Message-Digest and the HMAC-MD5 Algorithms," RFC 6151, IETF, March 2011, https://www.rfc-editor.org/rfc/rfc6151.txt. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
