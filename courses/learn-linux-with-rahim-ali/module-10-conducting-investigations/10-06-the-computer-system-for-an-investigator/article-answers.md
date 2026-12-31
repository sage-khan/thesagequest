# 10.6 The computer system for an investigator, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 4 on an Ubuntu 24.04 laptop, on files, which needs no root. Answer 5 depends on your machine.

1. ```
   truncate -s 64M mbr.img
   printf 'label: dos\nstart=2048, size=40960, type=83\nstart=43008, size=40960, type=83\nstart=83968, type=83\n' | sfdisk mbr.img
   ```

   Three partitions of 20, 20 and 23 MiB.
2. `hexdump -C -s 440 -n 72 mbr.img` shows the disk signature, then four entries of 16 bytes from offset 0x1BE, and `55 aa` at the end. In each entry, byte 4 is the type (`83`), bytes 8 to 11 the first sector and 12 to 15 the number of sectors, stored little-endian, the lowest byte first. The first entry reads `00 08 00 00`, which is 0x00000800, 2048, and its size `00 a0 00 00`, 0xA000, 40960. The second starts at `00 a8 00 00`, 0xA800, 43008, and the third at `00 48 01 00`, 0x14800, 83968.
3. `fdisk -l mbr.img` listed the starts 2048, 43008 and 83968, the same as by hand.
4. ```
   truncate -s 64M gpt.img
   printf 'label: gpt\n,10M\n' | sfdisk gpt.img
   grep -obUa 'EFI PART' gpt.img
   ```

   grep found the signature twice, at byte 512, sector 1, and at byte 67108352, the last sector of the file. The second copy lets a tool rebuild the table when the first is damaged. Sector 0 still holds an MBR, the protective one, with a single entry of type `ee`.
5. `journalctl --list-boots | tail -3` prints the last three starts with their first and last log entries. Write them with their dates, since a start in the middle of a quiet night is a question to ask.
