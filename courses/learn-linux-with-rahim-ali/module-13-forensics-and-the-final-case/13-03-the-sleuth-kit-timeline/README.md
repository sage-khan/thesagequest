# 13.3 The Sleuth Kit timeline

*Every file time on a disk, in one sorted list*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 13](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Times on a disk

This lesson is about the Sleuth Kit timeline. A timeline lets you read a disk like a story.

> **A timeline puts every file time on the disk in order, so the story can be read from top to bottom**  
> Autopsy builds one too. Here we make it by hand, so we know what is in it.

On ext4, each file carries four times.

**Four times per file on ext4**

| Letter | Time | Changes when |
|---|---|---|
| m | modified | the content is written |
| a | accessed | the file is read, if the system records it |
| c | changed | the inode changes: owner, permissions, times |
| b | born | the file is created |

And not all of them can be trusted.

> **File times can be wrong, and some can be set by hand**  
> NIST SP 800-86 warns of wrong clocks and changed times. Lesson 10.8 kept a time while changing the content.

Three commands build the timeline.

**Three commands**

1. fls lists every name in the file system, deleted ones too.
2. fls -r -m / writes all of them, with their times, to a body file.
3. mactime -b sorts the body file into a timeline, here in UTC.

## In the lab

Now a practice disk.

> **A practice disk holds a report, a note backdated to 2020, and a plan that was deleted**  
> An ext4 file system made with room in each inode for the birth time.

List the names.

![fls reads the names straight from the image. A star marks a deleted file. Here its name is gone, so fls lists it as an orphan, by its inode, 16.](images/tsk-00-fls.png)

*fls reads the names straight from the image. A star marks a deleted file. Here its name is gone, so fls lists it as an orphan, by its inode, 16.*

Only the deleted ones.

![With -d it lists only the deleted entries, i.e. our plan, known now by its inode number.](images/tsk-01-deleted.png)

*With -d it lists only the deleted entries, i.e. our plan, known now by its inode number.*

Write the body file.

![The body file has one line per file, with times as numbers.](images/tsk-02-body.png)

*The body file has one line per file, with times as numbers.*

Then we sort it into a timeline.

![mactime sorts them. Each line says which of m, a, c and b happened then.](images/tsk-03-timeline.png)

*mactime sorts them. Each line says which of m, a, c and b happened then.*

Next comes the file with the backdated times.

![The note claims 2020 for modified and accessed. But changed and born say today. touch cannot set those.](images/tsk-04-backdated.png)

*The note claims 2020 for modified and accessed. But changed and born say today. touch cannot set those.*

The inode agrees.

![istat shows the same four times from the inode itself.](images/tsk-05-istat.png)

*istat shows the same four times from the inode itself.*

Then clean up.

![Lab files and tools removed.](images/tsk-06-clean.png)

*Lab files and tools removed.*

That gap is the finding.

> **When m says 2020 and b says today, someone set the time by hand**  
> One time alone proves little. The four together, and the logs beside them, tell the story.

A timeline does not lie, but each time in it can. Next, the final case.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make an ext4 practice disk and put three files on it.
2. Backdate one with touch, and delete another.
3. Build the timeline with fls and mactime, and find both.

## Check yourself

1. Which of these times can touch -d not set on ext4?

   - modified
   - accessed
   - born
   - all of them

   <details><summary>Answer</summary>born. Born and changed come from the system clock.</details>

2. What does fls -m produce?

   - a disk image
   - a body file for mactime
   - a report
   - a hash

   <details><summary>Answer</summary>a body file for mactime. mactime sorts it into a timeline.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- fls, mactime and istat manuals (The Sleuth Kit)
- NIST SP 800-86, section 4.2.3: file modification, access and creation times

---

Previous: [13.2 Autopsy](../../module-13-forensics-and-the-final-case/13-02-autopsy/) · Next: [13.4 Final case: press01](../../module-13-forensics-and-the-final-case/13-04-final-case-press01/)
