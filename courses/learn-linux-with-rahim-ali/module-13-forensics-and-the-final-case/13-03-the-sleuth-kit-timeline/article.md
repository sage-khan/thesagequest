# A Timeline Does Not Lie, but Its Times Can

*An article to go with lesson 13.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

A timeline puts every file time on a disk in order, so the story can be read from top to bottom. Autopsy builds one for you. Here we build it by hand with The Sleuth Kit, so that we know exactly what is in it and what is not. The lab machine is Ubuntu 26.04.1, and the evidence is a small ext4 practice disk with a report, a note we backdated to 2020, and a plan we deleted.

## Four Times per File

| Letter | Time | Changes when |
|---|---|---|
| m | modified | the content is written |
| a | accessed | the file is read, if the system records it |
| c | changed | the inode changes, such as owner, permissions or times |
| b | born | the file is created |

The inode manual puts the c time plainly. It "is changed by writing or by setting inode information (i.e., owner, group, link count, mode, etc.)," while the birth time "is set on file creation and not changed subsequently" (Linux man-pages, inode(7)) [1]. ext4 can keep the birth time only where the inode has room for it, and its manual says that for the extra fields "the inode size must be 256 bytes in size or larger" (ext4(5)) [2]. Our practice disk was made with 256-byte inodes.

The a time comes with a warning of its own. Since Linux 2.6.30 the kernel defaults to relatime, under which the access time "is only updated if the previous access time was earlier than or equal to the current modify or change time," or when it is "more than 1 day old" (util-linux, mount(8)) [3]. A file read twice in an hour shows only the first read.

## Times Can Be Wrong

NIST SP 800-86 lists the reasons a file time may mislead. The computer's clock may be wrong, the time may be recorded with less detail than expected, and "an attacker may have altered the recorded file times" (Kent et al. 2006) [4]. Lesson 10.8 kept a file's time while changing its content. This lesson goes the other way and asks which times a person can set by hand, and which give the game away.

## Three Commands

1. fls lists every name in the file system, deleted ones too.
2. fls -r -m / writes all of them, with their times, to a body file.
3. mactime -b sorts the body file into a timeline, here in UTC.

## The Names, Deleted Ones Too

```
fls -r -p disk.raw | grep -v lost+found
```

fls read the names straight from the image, without mounting it. -r recurses and -p gives "the full path for each entry" (The Sleuth Kit, fls(1)) [5]. The list held docs as inode 13, docs/report.txt as 14 and docs/note.txt as 15, then a virtual folder $OrphanFiles, inode 16385, and the line `-/r * 16: $OrphanFiles/OrphanFile-16`. The star marks a deleted entry. ext4 had cleared the plan's name from its folder, so fls could list it only as an orphan, by its inode number.

```
fls -r -d -p disk.raw
```

-d is "display deleted entries only" [5], and it printed exactly that one line. Our plan is now known as inode 16, and its name is gone.

## The Body File

```
fls -r -m / disk.raw > body.txt; grep docs body.txt | cut -c1-118
```

-m writes "time machine format so that a timeline can be created" [5]. Each line is one file, fields split by |, with the times as seconds since 1970. The note's line read 0|/docs/note.txt|15|r/rrw-rw-r--|1000|1000|25|1577869200|1577869200|1797932592|1797932592. Matched against the sorted timeline below, the four times come in the order a, m, c, b. 1577869200 is 2020-01-01 09:00:00 UTC, and 1797932592 is 2026-12-22 09:43:12 UTC.

## Sorted

```
mactime -b body.txt -z UTC -y | grep -v 'lost+found\|$OrphanFiles' | cut -c1-118 | tail -14
```

-b names the body file, -z the time zone and -y asks for dates "in ISO8601 format" (The Sleuth Kit, mactime(1)) [6]. Two Perl warnings about an "Old package separator" in /usr/bin/mactime came first. They concern the script's own syntax, and the timeline below them is unaffected.

| Time, UTC | Size | Flags | File |
|---|---|---|---|
| 2020-01-01T09:00:00Z | 25 | ma.. | /docs/note.txt |
| 2026-12-22T09:43:09Z | 4096 | .a.b | /docs |
| 2026-12-22T09:43:09Z | 17 | macb | /docs/report.txt |
| 2026-12-22T09:43:12Z | 25 | ..cb | /docs/note.txt |
| 2026-12-22T09:43:18Z | 4096 | m.c. | /docs |

Each line says which of m, a, c and b happened at that moment. The report was written once and never touched, so all four letters share one line. The folder's last m and c, at 09:43:18, are the latest change to its list of names, which fits the moment the plan was removed from it.

## The Backdated Note

```
mactime -b body.txt -z UTC -y | grep note.txt | cut -c1-118
```

The note claims 2020 for modified and accessed. Its changed and born times say 2026-12-22 09:43:12, today. touch sets "the access and modification times" (touch(1)) [7], and nothing else. Changing them is itself a change to the inode, so the c time moves to the moment touch ran, and the birth time was set when the file was made.

```
I=$(fls -r -p disk.raw | awk '/note.txt/{print $2}' | tr -d :); istat -z UTC disk.raw $I | sed -n '/Inode Times/,/^$/p'
```

istat read the same four times from the inode itself (The Sleuth Kit, istat(1)) [8]. Accessed and File Modified were 2020-01-01 09:00:00.000000000, both with nine zeros after the second. Inode Modified was 2026-12-22 09:43:12.431881971 and File Created 09:43:12.332882454. The file was born a tenth of a second before touch rewrote its times, and a clock reading of exactly 09:00:00.000000000 is what a time typed by a person looks like.

Then we cleaned up. The lab folder was gone, sleuthkit removed and sudo locked.

## The Gap Is the Finding

When m says 2020 and b says today, someone set the time by hand. One time alone proves little. The four together, with the logs beside them, tell the story, and a report should state both readings, as lesson 12.3 asked. A clock that was wrong in 2026 would shift all four times together, so the gap between them is the stronger clue.

## Exercises

Allow forty minutes, in a virtual machine.

1. Make an ext4 practice disk with 256-byte inodes, and put three files on it.
2. Backdate one with touch -d, and delete another.
3. Build the timeline with fls -m and mactime -y in UTC.
4. Find the deleted file by its inode, and the backdated one by the gap between its times.
5. Confirm both with istat.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which of these times can touch -d not set on ext4, modified, accessed or born?
   <details><summary>Answer</summary>Born. The change time cannot be set either, since touch itself changes the inode.</details>
2. What does fls -m produce?
   <details><summary>Answer</summary>A body file, which mactime sorts into a timeline.</details>
3. Why did the deleted plan appear as OrphanFile-16?
   <details><summary>Answer</summary>Its name was gone from the folder, so fls could find it only by its inode, 16.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. A timeline does not lie, but each time in it can. In the next lesson every tool of this course comes together in the final case.

## References

1. Linux man-pages, "inode(7): file inode information," Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man7/inode.7.html. Accessed 22 December 2026.
2. e2fsprogs, "ext4(5)," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/ext4.5.html. Accessed 22 December 2026.
3. util-linux, "mount(8)," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/mount.8.html. Accessed 22 December 2026.
4. Kent et al. 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST SP 800-86, August 2006, section 4.2.3, https://doi.org/10.6028/NIST.SP.800-86. Accessed 22 December 2026.
5. The Sleuth Kit, "fls(1)," Debian manual page, bookworm, https://manpages.debian.org/bookworm/sleuthkit/fls.1.en.html. Accessed 22 December 2026.
6. The Sleuth Kit, "mactime(1)," Debian manual page, bookworm, https://manpages.debian.org/bookworm/sleuthkit/mactime.1.en.html. Accessed 22 December 2026.
7. "touch(1)," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/touch.1.html. Accessed 22 December 2026.
8. The Sleuth Kit, "istat(1)," Debian manual page, bookworm, https://manpages.debian.org/bookworm/sleuthkit/istat.1.en.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
