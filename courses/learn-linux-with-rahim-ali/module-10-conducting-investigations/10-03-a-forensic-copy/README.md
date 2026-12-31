# 10.3 A forensic copy

*Hash, copy, hash again*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why a copy

Evidence is examined on a copy, never on the original. And the copy must be proven identical.

> **We never examine the original. We examine a copy that is proven identical**  
> Rahim taught it with FTK Imager on Windows. On Linux the same steps take a few commands.

These were Rahim's steps.

**The steps, in his order**

1. Protect the original from writes.
2. Hash it, to get the value before.
3. Copy every bit into an image file.
4. Hash the image, then the original again.
5. All three must match. Write them down.

The first step needs a tool of its own.

> **A write-blocker lets the computer read a disk and never write to it**  
> By NIST SP 800-86, hardware blockers are the surest, whereas software ones depend on the system they run on.

## Copying with dd

Our evidence is a small disk file made for this lesson.

![Our evidence is a 64 MB disk file made for this lesson, with a file system on it.](images/image-00-suspect.png)

*Our evidence is a 64 MB disk file made for this lesson, with a file system on it.*

Attach it read-only.

![losetup -r attaches it as a read-only device. blockdev --getro answers 1, which means the kernel refuses writes.](images/image-01-attach.png)

*losetup -r attaches it as a read-only device. blockdev --getro answers 1, which means the kernel refuses writes.*

Hash it.

![The hash before. Kept in a file, and in the notes.](images/image-02-prehash.png)

*The hash before. Kept in a file, and in the notes.*

Copy it.

![dd copies every bit into image.dd.](images/image-03-dd.png)

*dd copies every bit into image.dd.*

Two options matter here.

> **noerror keeps going past a bad block. sync fills the gap with zeros, so every later byte stays in its place**  
> From the dd manual, which also says that for failing disks, tools such as GNU ddrescue save more.

Then hash the copy.

![The hash after, and the hash before. Every character matches.](images/image-04-posthash.png)

*The hash after, and the hash before. Every character matches.*

## Copying with ddrescue

Disks that fail need a gentler tool.

> **For a failing disk, GNU ddrescue copies the good parts first, then goes back for the rest**  
> Its mapfile records what was read. Stop it, start it again, and it carries on from there.

Here it is.

![ddrescue takes the source, the image and a mapfile.](images/image-05-ddrescue.png)

*ddrescue takes the source, the image and a mapfile.*

![A plus sign means this whole range was read without error.](images/image-06-map.png)

*A plus sign means this whole range was read without error.*

And the result.

![Two tools, two images, one hash.](images/image-07-same.png)

*Two tools, two images, one hash.*

One warning from its manual.

> **Never copy a disk that is mounted read-write. Better still, do not mount it at all**  
> The ddrescue manual's own warning. A mounted file system keeps changing under the copy.

## Opening the image

Now open the image, read-only.

![The image, opened read-only. noload stops ext4 replaying its journal, which would be a write.](images/image-08-mount.png)

*The image, opened read-only. noload stops ext4 replaying its journal, which would be a write.*

Try to write.

![Writing fails. And the hash is still the same.](images/image-09-nowrite.png)

*Writing fails. And the hash is still the same.*

In FTK Imager, the program asked for case details, and we keep them here too.

**What FTK Imager asked for, and where it goes here**

| His field | Here |
|---|---|
| case number | the folder name and every note |
| evidence number | one per disk, on the bag and the file name |
| description | make, model, capacity, serial number |
| notes | where it came from, who took it |
| destination | a clean drive, never the evidence disk |

We also write one line in the notes.

![One line, with the time in UTC, says what was made, from what, and that the hashes match.](images/image-10-notes.png)

*One line, with the time in UTC, says what was made, from what, and that the hashes match.*

What you copy decides what you can find.

**Physical or logical**

| Source | You get |
|---|---|
| the whole physical disk | every bit: deleted files, free space, hidden partitions |
| one partition | only what is inside its borders |
| chosen folders | only live files; nothing deleted |

Then we clean up.

![Everything removed again, and sudo locked.](images/image-11-clean.png)

*Everything removed again, and sudo locked.*

Hash, copy, hash again, and write it down. Next, first steps of malware analysis.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make a small disk file with a file system, as in the lesson.
2. Attach it read-only, hash it, image it with dd and with ddrescue.
3. Hash both images and write one note line with the time in UTC.

## Check yourself

1. How do you prove the image is identical to the original?

   - same size
   - same file names
   - same hash before and after
   - it mounts

   <details><summary>Answer</summary>same hash before and after. Any change, even one bit, gives a different hash.</details>

2. Which tool copies the good parts of a failing disk first?

   - cp
   - tar
   - ddrescue
   - rsync

   <details><summary>Answer</summary>ddrescue. And its mapfile lets it resume.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Evidence, from the first look to a clean machine](../reading/evidence-from-scene-to-clean-machine.md) (reading)

## Sources

- NIST SP 800-86 (2006), section 4
- GNU coreutils manual: dd invocation
- GNU ddrescue manual
- losetup(8), blockdev(8), Ubuntu
- Rahim's incident response programme, session 2.2 and the imaging practical

---

Previous: [10.2 What disappears first](../../module-10-conducting-investigations/10-02-what-disappears-first/) · Next: [10.4 First steps of malware analysis](../../module-10-conducting-investigations/10-04-first-steps-of-malware-analysis/)
