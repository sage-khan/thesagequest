# Trust the Hash, Not the Clock

*An article to go with lesson 10.8 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Tools show you files, while the disk holds bytes. Rahim wanted his students to read the bytes themselves, so he set an exercise with two questions. Find the exact bytes that hold a book inside a disk image. Then find which of two sentences sits in a file and which in unused space, and change a file's text with a hex editor without changing its time. His sheet came with a grader and an answer file, and neither is copied here. This is our own version of the exercise, done step by step on our lab machine, Ubuntu 26.04.1, with nothing downloaded.

## A Book Inside a Disk

Part one has four steps.

1. Make a disk image with a file system.
2. Put a long text on it, a book.
3. Find exactly which bytes hold the book.
4. Prove it.

For the book we used a text every Ubuntu machine already carries, the GNU General Public License, version 3, in /usr/share/common-licenses/GPL-3. It is 35,149 bytes long. We made an 8 MB FAT image, copied the licence onto it as BOOK.TXT, and added a short note, NOTE.TXT.

```
cd ~/hex-lab; sudo mount -o ro,loop book.img /mnt/hex; ls -l /mnt/hex; sudo umount /mnt/hex
```

ls showed BOOK.TXT at 35149 bytes and NOTE.TXT at 35 bytes, both written at 13:10.

## Where It Starts

A title is easy to find, yet the book does not start with its title. The licence opens with a run of spaces before the words GNU GENERAL PUBLIC LICENSE. So we measured how far into the original file the title sits, found the title in the image, and subtracted.

```
L=/usr/share/common-licenses/GPL-3
P=$(grep -obUa 'GNU GENERAL PUBLIC LICENSE' $L | head -1 | cut -d: -f1)
F=$(grep -obUa 'GNU GENERAL PUBLIC LICENSE' book.img | head -1 | cut -d: -f1)
S=$((F-P)); printf 'book starts at 0x%x\n' $S; hexdump -C -s $S -n 48 book.img
```

grep's -b is what makes this work, since it will "print the 0-based byte offset within the input file before each line of output," and with -o "the offset of the matching part itself" (GNU grep, grep(1)) [1]. -a will "process a binary file as if it were text." -U only matters on Windows, where it keeps grep from stripping carriage returns, and "has no effect on platforms other than MS-DOS and MS-Windows," so it is there out of habit. The title sat 20 bytes into the licence. The answer was "book starts at 0x8000," and hexdump showed twenty spaces from 0x8000, then GNU GENERAL at 0x8014 and PUBLIC LICENSE with a line break by 0x802e.

## Where It Ends, and the Proof

The last byte is the first byte plus the length, minus one. Then we cut exactly those bytes out of the image and hashed them beside the original.

```
N=$(stat -c %s $L); printf 'range 0x%x-0x%x, %d bytes\n' $S $((S+N-1)) $N
tail -c +$((S+1)) book.img | head -c $N | sha256sum; sha256sum < $L
```

The range was 0x8000-0x1094c, 35149 bytes. Both hashes read

```
3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986
```

and the same command on my own laptop gives the same value for its copy of GPL-3. tail -c +N starts at byte N counted from 1, which is why the command adds one to the offset. Same hash means the range holds exactly the book, byte for byte. Without the hash, a range is only a claim.

Rahim asked for answers in a fixed form, the first and last byte of each piece, both counted, such as 0x10-0x1f,0x30-0x4b. A file in pieces needs one range for each piece. Ours sat in one piece, so the answer is 0x8000-0x1094c. Had it been fragmented, as lesson 10.7 showed is possible, the cluster chain in the FAT would give the pieces, and the hash would still be the test.

## Bytes Where No File Points

Part two has three steps.

1. Hide a sentence where no file points.
2. Change a file's text directly in the image.
3. See what the clock says, and what the hash says.

We wrote the sentence "moved to Saturday" into unused space in the image, outside every file. Then we searched twice.

```
sudo mount -o ro,loop book.img /mnt/hex; grep -rl 'moved to Saturday' /mnt/hex || echo not in any file; sudo umount /mnt/hex; grep -obUa 'moved to Saturday' book.img
```

Searching through the mounted file system answered "not in any file." Searching the image itself answered 7340044, which is 7 MiB and 12 bytes in. Unused space is not empty space. Lesson 10.7 found deleted files and slack there, and anything written there on purpose sits beside them.

## A Quiet Change

First, the note as it was, with its time and the hash of the whole image.

```
sudo mount -o ro,loop book.img /mnt/hex; cat /mnt/hex/NOTE.TXT; stat -c '%y %n' /mnt/hex/NOTE.TXT; sudo umount /mnt/hex; sha256sum book.img
```

The note read "pay 100 to Lantern Print on Friday," the print shop we have followed through the course. Its time was 2026-12-22 13:10:56.000000000. The image hashed to 64f28f8c4c5f54b5fb774503a8e76772429f693a81fa6ab711615b431b64c353.

Then we overwrote seven bytes in place, with dd and no editor at all.

```
O=$(grep -obUa 'pay 100' book.img | cut -d: -f1); printf 'pay 900' | dd of=book.img bs=1 seek=$O conv=notrunc status=none; echo changed 7 bytes at 0x$(printf %x $O)
```

It answered "changed 7 bytes at 0x11000." conv=notrunc matters here. The coreutils manual says dd writes to the output file and, "unless 'conv=notrunc' is given," will "truncate file before writing it" (GNU coreutils, dd invocation) [2]. Without it, the image would end at the changed bytes.

The same three commands again showed "pay 900 to Lantern Print on Friday," the same time, 13:10:56, and a new hash, 0f4123e579815d309cfd0d70ccb548dcf6647c189887a7f45cec1d66e7228124.

## Why the Clock Stayed Still

A file's time is written by the file system driver, and only when a write goes through it. dd wrote straight into the image, below the file system, so no driver ever saw a write to NOTE.TXT. The directory entry kept its old time. FAT keeps that time in two-second steps, which is why the nanoseconds read zero, as the specification's "granularity of 2 seconds" explains (Microsoft 2000) [3]. The hash took no notice of any of this. One digit changed, and every character of the hash changed with it.

The rule follows directly. On evidence, you never do this, and you do it here only to know what to look for. A change like this one is invisible to anyone who trusts the times, and plain to anyone who recorded a hash before it, as in lesson 10.3. Finally, the image was removed, and sudo was locked again.

## Exercises

Allow forty minutes, in a virtual machine.

1. Make an 8 MB FAT image with truncate and mkfs.fat, and copy a public domain text onto it.
2. Give the text's byte range in Rahim's form, and prove it with a hash.
3. Write a sentence into unused space with dd and conv=notrunc, then find it with grep -obUa.
4. Hash the image, then overwrite the first letters of a note with your own first name, keeping its time.
5. Show the change with a second hash, and write down both values with the time in UTC.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. How do you prove a byte range holds the whole book?
   <details><summary>Answer</summary>The hash of exactly those bytes matches the hash of the book.</details>
2. The note was changed inside the image. What shows it?
   <details><summary>Answer</summary>A hash of the image taken before the change. Its time did not move.</details>
3. Why did grep through the mounted file system miss the hidden sentence?
   <details><summary>Answer</summary>It sits in unused space, where no file points, so only a search of the raw image finds it.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's exercise teaches one habit above the rest, which is to trust the bytes and the hash, and to treat the clock as a claim that may be wrong. In the next lesson we leave the disk and look at memory, where the evidence lasts only as long as the power.

## References

1. GNU grep, "grep(1): print lines that match patterns," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/grep.1.html. Accessed 21 December 2026.
2. GNU coreutils, "dd invocation," GNU Coreutils manual, https://www.gnu.org/software/coreutils/manual/html_node/dd-invocation.html. Accessed 22 December 2026.
3. Microsoft 2000, "Microsoft Extensible Firmware Initiative FAT32 File System Specification," version 1.03, 6 December 2000, https://download.microsoft.com/download/1/6/1/161ba512-40e2-4cc9-843a-923143f3456c/fatgen103.doc. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
