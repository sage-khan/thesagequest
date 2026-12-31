# 10.8 The hex exercise

*A book inside a disk, and a change no clock shows*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why bytes

Rahim set this lesson as an exercise. The point of it is simple.

> **Tools show you files. The disk holds bytes. Learn to read the bytes yourself**  
> Rahim set this as an exercise. This is our version of it, done step by step.

## A book inside a disk

Part one has four steps.

**Part one**

1. Make a disk image with a file system.
2. Put a long text on it, such as a book.
3. Find exactly which bytes hold the book.
4. Prove it.

Here is our image.

![An 8 MB FAT image holds two files, a book (the licence text Ubuntu ships) and a short note.](images/hex-00-files.png)

*An 8 MB FAT image holds two files, a book (the licence text Ubuntu ships) and a short note.*

Find where the book starts.

![The title sits a known number of bytes into the book, so the book starts here. And here it is, in hex and as text.](images/hex-01-start.png)

*The title sits a known number of bytes into the book, so the book starts here. And here it is, in hex and as text.*

Then where it ends, and prove it.

![From the first byte to the last, both counted. Those bytes, cut out of the image, have the same hash as the book.](images/hex-02-range.png)

*From the first byte to the last, both counted. Those bytes, cut out of the image, have the same hash as the book.*

The hash settles it.

> **The same hash proves the range holds exactly the book, byte for byte**  
> Without the hash, a range is only a claim.

Write the answer the way Rahim asked.

> **Write a range as its first and last byte, both counted**  
> Rahim wrote it as 0x10-0x1f,0x30-0x4b. A file in pieces needs one range for each piece.

## Hidden bytes and a quiet change

Part two has three steps.

**Part two**

1. Hide a sentence where no file points.
2. Change a file's text directly in the image.
3. See what the clock says, and what the hash says.

First, a sentence where no file points.

![Searching every file finds nothing. Searching the image finds it, 7 MiB in.](images/hex-03-hidden.png)

*Searching every file finds nothing. Searching the image finds it, 7 MiB in.*

Remember this.

> **Unused space is not empty space**  
> Lesson 10.7 showed deleted files, slack, and anything written there on purpose.

Now the note, written before we start.

![The note. Its time. And the hash of the whole image.](images/hex-04-before.png)

*The note. Its time. And the hash of the whole image.*

Change it in place.

![Seven bytes are overwritten in place, and 100 becomes 900.](images/hex-05-edit.png)

*Seven bytes are overwritten in place, and 100 becomes 900.*

And again after the change.

![The note now says 900. Its time has not moved. The hash has changed completely.](images/hex-06-after.png)

*The note now says 900. Its time has not moved. The hash has changed completely.*

This is the lesson.

> **The time did not change. The hash did**  
> A file's time is written by the system, and only when the system is asked. A hash taken earlier is what shows the change. Lesson 10.3.

And this is the rule.

> **On evidence you never do this. You do it here to know what to look for**  
> A change like this is invisible without a hash recorded before it.

Then we clean up.

![The image removed, and sudo locked.](images/hex-07-clean.png)

*The image removed, and sudo locked.*

Trust the bytes and the hash, not the clock. Next, memory.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make your own image with a text from the public domain, and give its byte range with a hash as proof.
2. Write a sentence into unused space and find it again.
3. Overwrite the first letters of a note with your own first name, keeping its time; then show the change with a hash.

## Check yourself

1. How do you prove a byte range holds the whole book?

   - it starts with the title
   - the hash of those bytes matches the book's hash
   - the file size
   - it ends with a full stop

   <details><summary>Answer</summary>the hash of those bytes matches the book's hash. Byte for byte.</details>

2. A note was changed in the image. What shows it?

   - its modification time
   - its name
   - a hash of the image taken before
   - nothing

   <details><summary>Answer</summary>a hash of the image taken before. The time did not move.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Disks, file systems and memory for the investigator](../reading/disks-files-and-memory.md) (reading)

## Sources

- Rahim's digital forensics exercise on disk images and hex
- GNU General Public License v3, as shipped in Ubuntu

---

Previous: [10.7 File systems by hand](../../module-10-conducting-investigations/10-07-file-systems-by-hand/) · Next: [10.9 Memory](../../module-10-conducting-investigations/10-09-memory/)
