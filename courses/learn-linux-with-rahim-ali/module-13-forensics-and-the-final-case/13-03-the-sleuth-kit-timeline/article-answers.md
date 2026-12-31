# 13.3 The Sleuth Kit timeline, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

The Sleuth Kit was not installed on our laptop, so these answers describe what the lesson's virtual machine showed.

1. `truncate -s 64M disk.raw`, `mkfs.ext4 -I 256 disk.raw`, then mount it and make three files, for instance `docs/report.txt`, `docs/note.txt` and `docs/plan.txt`. 256-byte inodes have room for the birth time.
2. `touch -d '2020-03-01 10:00' /mnt/docs/note.txt` sets only its access and modification times, and `rm /mnt/docs/plan.txt` deletes the plan. Unmount before you read the image.
3. ```
   fls -r -m / disk.raw > body.txt
   mactime -b body.txt -z UTC -y
   ```

   The body file holds every time of every name; mactime sorts them into one timeline, in UTC with `-z UTC` and with ISO dates with `-y`.
4. `fls -r -d -p disk.raw` lists only deleted entries. The plan appears with a star as `$OrphanFiles/OrphanFile-16`, by its inode number, because ext4 had cleared its name from the folder. The note shows modified and accessed times in 2020, while its changed and born times are today; touch cannot set those, so the gap between them gives the backdating away.
5. `istat -z UTC disk.raw` with the note's inode number lists four times under Inode Times, Accessed and File Modified in 2020, Inode Modified and File Created today. istat on 16 shows the plan's inode with its deletion time.
