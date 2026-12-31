# Autopsy Shows You Where to Look

*An article to go with lesson 13.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's lab guide for this part of his programme was the Autopsy user manual, written for version 4.19.2. Autopsy is a graphical front end for The Sleuth Kit, free and open source. The current snap is 4.22.1, published by Sleuth Kit Labs under the Apache-2.0 licence (Snapcraft, autopsy) [1], and on Ubuntu it installs with sudo snap install autopsy. We ran it on a second lab machine, Ubuntu 26.04.1, against a practice disk with three things planted in it.

## The Order of Work

1. Create a case, with a name, a folder, a case number and the examiner.
2. Add a data source, such as a disk image, a local disk or a set of files.
3. Choose the ingest modules that analyse it.
4. Review the results, and tag what matters.
5. Generate a report.

Two rules from the documentation shape everything else. "You can have only one case open at a time," and "Reports are generated at a case-level" (Autopsy 4.22.0 user documentation, Quick Start Guide) [2]. Group your data sources into cases with that in mind.

| Data source | Note |
|---|---|
| a disk image | E01 or raw; for a set, choose the first file and Autopsy finds the rest |
| a local disk | a snapshot of its file list taken when added, and it may need root |
| logical files | single files or folders, added recursively |

For a local disk the guide warns that Autopsy adds "the current view of the disk" as a snapshot of the metadata, while "the individual file content (not meta-data) does get updated with the changes made to the disk" [2]. A disk that is still changing makes poor evidence, which is one more reason to image it first, as lesson 13.1 did.

## The Ingest Modules

| Module | Finds |
|---|---|
| Recent Activity | browser and system traces, and it "also runs Regripper on the registry hive" [2] |
| Hash Lookup | "known files from the NIST NSRL" to ignore, and known bad files to flag [2] |
| File Type Identification | the real type, from signatures in the file's own bytes |
| Extension Mismatch Detector | files whose extension is "not traditionally associated with the file's detected type" [2] |
| Embedded File Extractor | files inside ZIP, RAR and Office documents |
| Keyword Search | words from keyword lists, in every file it can index |
| Email Parser | Thunderbird MBOX and PST files, lesson 12.2 |

## The Practice Disk

We made a 64 MB FAT disk labelled EVIDENCE and planted three things in it. A small PDF renamed photos/holiday.jpg, a note saying "move the money on Friday" that we then deleted, and letters/letter.txt with the word invoice in it. Then we imaged it with ewfacquire to disk.E01, as in lesson 13.1, with the case number LAB-02.

## A Case and a Data Source

The New Case dialog took the name LAB-02 and the base folder /home/student/cases, and showed where the case data would live, /home/student/cases/LAB-02. The case was single-user.

The Add Data Source wizard pointed at /home/student/cases/disk.E01. Two settings on that page deserve a second look. One is a box to ignore orphan files in FAT file systems, which we left clear, because an orphan is exactly what a deleted file may become. The other is the time zone, here (GMT+5:00) Asia/Karachi, the lab machine's own. FAT keeps no time zone, so this choice decides how every FAT time in the case is read.

On the Configure Ingest page every module was ticked, from Recent Activity, Hash Lookup and File Type Identification down to PhotoRec Carver, Virtual Machine Extractor, Data Source Integrity and the Android Analyzer. Data Source Integrity is worth keeping on for an E01, because it "computes a checksum on E01 files and compares with the E01 file's internal checksum" [2].

## Three Finds

Results arrive in the tree on the left while the modules run. Under Analysis Results, Extension Mismatch Detected showed one entry, holiday.jpg. The hex view of its first bytes began 25 50 44 46 2D 31 2E 34, which reads %PDF-1.4, followed by /Type/Catalog and /Pages. Named as a photo, it is a document.

Under Deleted Files, File System, there was one entry, notes.txt, marked with a red cross. Its text tab still read "move the money on Friday." Deleting a file on FAT marks its directory entry free and leaves the data where it was until something overwrites it, the behaviour lesson 10.7 took apart by hand.

The times on that row are worth reading slowly. Modified 2026-12-24 09:25:02 PKT, created 09:25:03 PKT, accessed 2026-12-24 00:00:00 PKT, and change time 0000-00-00 00:00:00. FAT has no change time at all, so Autopsy shows zeros. Its access time is a date only, since the specification says "there is no last access time, only a date" (Microsoft 2000) [3]. And the PKT on each line comes from our choice in the wizard. Lesson 10.7 found our Linux writing UTC onto FAT, so these times may well be five hours early. Check them against a moment you know before any of them goes into a timeline.

The keyword search for invoice found one hit, letter.txt, at /img_disk.E01/letters/letter.txt, with the line around the word, a short made-up letter about an invoice for posters, with a total of 900.

## The Report

Generate Report wrote an HTML report into the case's Reports folder, under the name LAB-02 HTML Report 12-24-2026-17-52-01, and the progress window ended with Complete. The guide lists "HTML, XLS, KML, and other formats" [2]. The HTML report goes into the forensic report of lesson 12.3 as an exhibit, with its own hash.

## A Lead, Not a Finding

Every result in Autopsy points back to a file and to where it sits on the disk. Check the important ones by hand with The Sleuth Kit, next lesson. Until you have, a tool's finding is a lead.

## Exercises

Allow an hour, in a virtual machine.

1. Install Autopsy with sudo snap install autopsy, and create a case with a name, a number and an examiner.
2. Plant a renamed document, a deleted note and a keyword on a practice disk, and image it as in lesson 13.1.
3. Add the E01 as a data source, think about the time zone, and run the modules.
4. Find each planted file, tag it, and generate an HTML report.
5. Write down how far the FAT times are off, and how you found out.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which module flags a file whose name lies about its type?
   <details><summary>Answer</summary>The Extension Mismatch Detector, using the result of File Type Identification.</details>
2. What is the Hash Lookup module for?
   <details><summary>Answer</summary>Skipping known files, such as those in the NIST NSRL, and flagging known bad ones.</details>
3. Why did the deleted note show no change time?
   <details><summary>Answer</summary>FAT does not record one, so there is nothing for Autopsy to show.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Autopsy shows you where to look, and you still confirm what you found. In the next lesson we build a timeline with The Sleuth Kit by hand.

## References

1. Snapcraft, "autopsy," snap 4.22.1, Sleuth Kit Labs, https://snapcraft.io/autopsy. Accessed 22 December 2026.
2. Sleuth Kit Labs, "Quick Start Guide," Autopsy 4.22.0 user documentation, CC BY-SA 3.0 US, https://sleuthkit.org/autopsy/docs/user-docs/4.22.0/quick_start_guide.html. Accessed 22 December 2026.
3. Microsoft 2000, "Microsoft Extensible Firmware Initiative FAT32 File System Specification," version 1.03, 6 December 2000, https://download.microsoft.com/download/1/6/1/161ba512-40e2-4cc9-843a-923143f3456c/fatgen103.doc. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
