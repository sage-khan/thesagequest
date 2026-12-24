# 10.8 The hex exercise

*A book inside a disk, and a change no clock shows*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Why bytes

Rahim set this lesson as an exercise.

The point of it is simple.

## A book inside a disk

Part one has four steps.

**Part one**

1. Make a disk image with a file system.
2. Put a long text on it: a book.
3. Find exactly which bytes hold the book.
4. Prove it.

Here is our image.

![An 8 MB FAT image with two files: a book, the licence text Ubuntu ships, and a short note.](images/hex-00-files.png)

*An 8 MB FAT image with two files: a book, the licence text Ubuntu ships, and a short note.*

Find where the book starts.

![The title sits a known number of bytes into the book, so the book starts here. And here it is, in hex and as text.](images/hex-01-start.png)

*The title sits a known number of bytes into the book, so the book starts here. And here it is, in hex and as text.*

Then where it ends, and prove it.

![From the first byte to the last, both counted. Those bytes, cut out of the image, have the same hash as the book.](images/hex-02-range.png)

*From the first byte to the last, both counted. Those bytes, cut out of the image, have the same hash as the book.*

The hash settles it.

Write the answer the way Rahim asked.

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

Now the note, written before we start.

![The note. Its time. And the hash of the whole image.](images/hex-04-before.png)

*The note. Its time. And the hash of the whole image.*

Change it in place.

![Seven bytes overwritten in place: 100 becomes 900.](images/hex-05-edit.png)

*Seven bytes overwritten in place: 100 becomes 900.*

And again after the change.

![The note now says 900. Its time has not moved. The hash has changed completely.](images/hex-06-after.png)

*The note now says 900. Its time has not moved. The hash has changed completely.*

This is the lesson.

And this is the rule.

Then we clean up.

![The image removed, and sudo locked.](images/hex-07-clean.png)

*The image removed, and sudo locked.*

## Your turn

Now do the exercise yourself.

A short check. How do you prove a range holds the whole book?

The hash of those bytes matches the book's hash. A note was changed in the image. What shows it?

A hash of the image taken before. Trust the bytes and the hash, not the clock. Next, memory.

## Your turn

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

## Sources

- Rahim's digital forensics exercise on disk images and hex
- GNU General Public License v3, as shipped in Ubuntu
