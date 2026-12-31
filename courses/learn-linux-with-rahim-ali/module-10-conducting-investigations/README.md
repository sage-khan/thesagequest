# Module 10. Day two: conducting investigations

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions |
|---|---|---|---|
| [10.1](10-01-where-to-start/) | Investigating a phone, a laptop, a server: where to start | 3 | 2 |
| [10.2](10-02-what-disappears-first/) | Approaching the problem: what disappears first, notes, chain of custody | 3 | 2 |
| [10.3](10-03-a-forensic-copy/) | A forensic copy with hashes; `ddrescue` for a failing drive | 3 | 2 |
| [10.4](10-04-first-steps-of-malware-analysis/) | Analysing the evidence: first steps of malware analysis on a harmless lab program | 3 | 2 |
| [10.5](10-05-getting-back-to-normal/) | Getting back to normal: containment choices, cleaning, lessons learned | 3 | 2 |
| [10.6](10-06-the-computer-system-for-an-investigator/) | The computer system for an investigator: boot, firmware, where traces live | 3 | 2 |
| [10.7](10-07-file-systems-by-hand/) | File systems by hand: FAT, NTFS, ext4, a lost partition table, TRIM, slack space | 3 | 2 |
| [10.8](10-08-the-hex-exercise/) | The hex exercise: find a book inside a disk image, change a file without changing its time | 3 | 2 |
| [10.9](10-09-memory/) | Memory: what is in it and how it is read (Volatility 3 on our own capture) | 3 | 2 |

## What you practise

**[10.1](10-01-where-to-start/) Investigating a phone, a laptop, a server: where to start**

1. Write your first three steps for a phone, a laptop and a server.
2. For each, name who decides whether it may be switched off.
3. On your lab machine, run who, last, ps and ss, and save the output with the time.

**[10.2](10-02-what-disappears-first/) Approaching the problem: what disappears first, notes, chain of custody**

1. Write the order in which you would collect from a running Linux server, using the RFC list.
2. Draw up a one-page chain of custody form.
3. Fill it in for a USB stick you hand to a colleague.

**[10.3](10-03-a-forensic-copy/) A forensic copy with hashes; `ddrescue` for a failing drive**

1. Make a small disk file with a file system, as in the lesson.
2. Attach it read-only, hash it, image it with dd and with ddrescue.
3. Hash both images and write one note line with the time in UTC.

**[10.4](10-04-first-steps-of-malware-analysis/) Analysing the evidence: first steps of malware analysis on a harmless lab program**

1. Decode the sample's hidden part without running it, and write what it would do.
2. Run it under strace, and find the two system calls that matter.
3. List every place on your system where a program could start by itself.

**[10.5](10-05-getting-back-to-normal/) Getting back to normal: containment choices, cleaning, lessons learned**

1. For the print shop of lesson 8.6, write a containment choice using NIST's six criteria.
2. Write the recovery steps, in order, with the lesson for each.
3. Wipe a small loop device with zeros, verify it, and write the record.

**[10.6](10-06-the-computer-system-for-an-investigator/) The computer system for an investigator: boot, firmware, where traces live**

1. Make a 64 MB file with an MBR table of three partitions.
2. Find each entry with hexdump, and work out its first sector by hand.
3. Make a GPT file and find both copies of its header.

**[10.7](10-07-file-systems-by-hand/) File systems by hand: FAT, NTFS, ext4, a lost partition table, TRIM, slack space**

1. Make a FAT32 image, write two files and delete one. Find its entry with E5.
2. Overwrite sector 0, then find the partition again and rebuild the table.
3. Write down every value you read, with its offset.

**[10.8](10-08-the-hex-exercise/) The hex exercise: find a book inside a disk image, change a file without changing its time**

1. Make your own image with a text from the public domain, and give its byte range with a hash as proof.
2. Write a sentence into unused space and find it again.
3. Overwrite the first letters of a note with your own first name, keeping its time; then show the change with a hash.

**[10.9](10-09-memory/) Memory: what is in it and how it is read (Volatility 3 on our own capture)**

1. Start a program that holds a text only in memory.
2. Capture the VM's memory from the host, and hash the capture.
3. Run Volatility's banners, and find your text in the capture.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [Disks, file systems and memory for the investigator](reading/disks-files-and-memory.md), lessons 10.6 and 10.7 and 10.8 and 10.9
- [Evidence, from the first look to a clean machine](reading/evidence-from-scene-to-clean-machine.md), lessons 10.1 and 10.2 and 10.3 and 10.4 and 10.5

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
