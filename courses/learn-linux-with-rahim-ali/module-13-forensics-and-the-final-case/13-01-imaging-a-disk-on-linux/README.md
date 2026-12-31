# 13.1 Imaging a disk on Linux

*The same steps as FTK Imager, with case details kept inside the image*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 13](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Formats

This lesson is about imaging a disk on Linux. We have done part of this already.

> **In lesson 10.3 we copied a disk with dd and proved it with hashes**  
> Rahim showed the same steps in FTK Imager on Windows. Linux has tools that match it step for step.

An image can take more than one form.

**Image formats**

| Format | Holds |
|---|---|
| raw (.dd, .img) | every byte, nothing else; any tool can read it |
| E01 | every byte, optionally compressed, in segments, with case details and a hash inside |
| AFF | an open format with its own case details |

And every step in FTK Imager has a Linux match.

**FTK Imager, and Linux**

| Step | FTK Imager | Linux |
|---|---|---|
| protect the source | a write blocker | a write blocker; losetup -r for files |
| copy and hash | create a disk image, E01 or dd | dcfldd, or ewfacquire |
| case details | the evidence item information | ewfacquire -C -E -e -D -N |
| verify | Verify Drive/Image | ewfverify |
| look inside | mount the image | ewfmount, read-only |

## In the lab

First, attach the practice disk.

![Our practice disk is attached read-only, and 1 means no writes. 64 MB, with a FAT file system named EVIDENCE.](images/ewf-00-attach.png)

*Our practice disk is attached read-only, and 1 means no writes. 64 MB, with a FAT file system named EVIDENCE.*

Copy it with dcfldd.

![dcfldd copies like dd, and hashes the data as it reads. The SHA-256 goes into its own file.](images/ewf-01-dcfldd.png)

*dcfldd copies like dd, and hashes the data as it reads. The SHA-256 goes into its own file.*

Then we make an image in the E01 format.

![ewfacquire writes the E01, and reports both hashes.](images/ewf-02-acquire.png)

*ewfacquire writes the E01, and reports both hashes.*

Read what it holds.

![The case details live inside the image. So does the MD5 taken while it was made. This E01 keeps no SHA-256.](images/ewf-03-info.png)

*The case details live inside the image. So does the MD5 taken while it was made. This E01 keeps no SHA-256.*

Verify it.

![ewfverify reads it again, and the MD5 matches the one stored. No SHA-256 was stored. Ours matches dcfldd's by eye; MD5 gives success.](images/ewf-04-verify.png)

*ewfverify reads it again, and the MD5 matches the one stored. No SHA-256 was stored. Ours matches dcfldd's by eye; MD5 gives success.*

Compare the copies.

![The E01 is smaller because empty space compresses well. The device itself gives the same SHA-256 that dcfldd logged.](images/ewf-05-compare.png)

*The E01 is smaller because empty space compresses well. The device itself gives the same SHA-256 that dcfldd logged.*

And look inside.

![ewfmount shows the E01 as one raw file. Same hash again.](images/ewf-06-mount.png)

*ewfmount shows the E01 as one raw file. Same hash again.*

Then clean up.

![Lab files and tools removed. The 18 loop devices left are the system's own snaps.](images/ewf-07-clean.png)

*Lab files and tools removed. The 18 loop devices left are the system's own snaps.*

Which one to use?

> **Raw for any tool. E01 when the image travels, since its details and its hash go with it**  
> Whichever you choose, write the hashes into your notes as well, lesson 12.3.

One disk, three copies, one hash. Next, Autopsy.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make a small practice disk and attach it read-only.
2. Image it with dcfldd and with ewfacquire, with your own case details.
3. Show with ewfinfo, ewfverify and sha256sum that all copies agree.

## Check yourself

1. Which format keeps the case number inside the image?

   - raw dd
   - E01
   - a zip file
   - none

   <details><summary>Answer</summary>E01. ewfinfo reads it back.</details>

2. What does ewfverify do?

   - writes a new image
   - recomputes the hash and compares
   - mounts the image
   - deletes bad sectors

   <details><summary>Answer</summary>recomputes the hash and compares. Against the hash stored at acquisition.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- ewfacquire, ewfinfo, ewfverify and ewfmount manuals (libewf, ewf-tools)
- dcfldd manual
- NIST SP 800-86, section 4
- Rahim's incident response programme, session 2.2

---

Previous: [12.5 Linux for the investigator](../../module-12-threats-email-reports-systems/12-05-linux-for-the-investigator/) · Next: [13.2 Autopsy](../../module-13-forensics-and-the-final-case/13-02-autopsy/)
