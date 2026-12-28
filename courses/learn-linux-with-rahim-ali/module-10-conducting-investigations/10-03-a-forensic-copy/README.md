# 10.3 A forensic copy

*Hash, copy, hash again*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Why a copy

Evidence is examined on a copy, never on the original.

And the copy must be proven identical.

These were Rahim's steps.

**The steps, in his order**

1. Protect the original from writes.
2. Hash it: the value before.
3. Copy every bit into an image file.
4. Hash the image, then the original again.
5. All three must match. Write them down.

The first step needs a tool of its own.

## Copying with dd

Our evidence is a small disk file made for this lesson.

![Our evidence: a 64 MB disk file made for this lesson, with a file system on it.](images/image-00-suspect.png)

*Our evidence: a 64 MB disk file made for this lesson, with a file system on it.*

Attach it read-only.

![losetup -r attaches it as a read-only device. blockdev --getro answers 1: the kernel refuses writes.](images/image-01-attach.png)

*losetup -r attaches it as a read-only device. blockdev --getro answers 1: the kernel refuses writes.*

Hash it.

![The hash before. Kept in a file, and in the notes.](images/image-02-prehash.png)

*The hash before. Kept in a file, and in the notes.*

Copy it.

![dd copies every bit into image.dd.](images/image-03-dd.png)

*dd copies every bit into image.dd.*

Two options matter here.

Then hash the copy.

![The hash after, and the hash before. Every character matches.](images/image-04-posthash.png)

*The hash after, and the hash before. Every character matches.*

## Copying with ddrescue

Disks that fail need a gentler tool.

Here it is.

![ddrescue: source, image, mapfile.](images/image-05-ddrescue.png)

*ddrescue: source, image, mapfile.*

![A plus sign: this whole range was read without error.](images/image-06-map.png)

*A plus sign: this whole range was read without error.*

And the result.

![Two tools, two images, one hash.](images/image-07-same.png)

*Two tools, two images, one hash.*

One warning from its manual.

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

![One line, with the time in UTC: what was made, from what, and that the hashes match.](images/image-10-notes.png)

*One line, with the time in UTC: what was made, from what, and that the hashes match.*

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

## Your turn

Now make your own image.

A short check. How do you prove the image is identical?

The same hash, before and after. Which tool copies the good parts of a failing disk first?

For damaged disks, ddrescue is the tool to use. Hash, copy, hash again, and write it down. Next, first steps of malware analysis.

## Your turn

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

## Sources

- NIST SP 800-86 (2006), section 4
- GNU coreutils manual: dd invocation
- GNU ddrescue manual
- losetup(8), blockdev(8), Ubuntu
- Rahim's incident response programme, session 2.2 and the imaging practical
