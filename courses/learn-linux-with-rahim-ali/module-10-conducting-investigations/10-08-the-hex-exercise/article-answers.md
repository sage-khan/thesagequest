# 10.8 The hex exercise, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 2 and 3 on an Ubuntu 24.04 laptop, on an image file with a text written in by `dd`. Copying onto a FAT file system and editing a note need a mount, so answers 1, 4 and 5 describe what the lesson showed.

1. `truncate -s 8M hex.img`, `mkfs.fat hex.img`, then mount it with `sudo mount -o loop hex.img /mnt` and copy a public domain text, for instance one from Project Gutenberg, onto it. Unmount before you read the bytes.
2. The form is the first and last byte, both counted, in hexadecimal. In our test a text of 1000 bytes sat at offset 32768, so its range is `0x8000-0x83e7`. The proof is a hash of exactly those bytes, `dd if=hex.img bs=1 skip=32768 count=1000 | sha256sum`, which matched the hash of the text file. A text in several pieces needs one range per piece, joined in order before hashing.
3. `echo "Rahim was here" | dd of=hex.img bs=1 seek=<offset> conv=notrunc` writes into the image without shortening it; without `conv=notrunc`, dd would cut the file at that point. `grep -obUa "Rahim was here" hex.img` printed the offset we wrote to.
4. Hash the image first. Then mount it, change the note with `printf` or an editor, and give it back its old time with `touch -d` and the time you noted, or `touch -r` from a copy. In the lesson, "pay 100" became "pay 900" with the time 13:10:56 kept.
5. The second hash differs from the first, although `ls -l` shows the same time. Write both values with the UTC time of each. A file's time is easy to set; a hash of the whole image taken earlier is what shows the change.
