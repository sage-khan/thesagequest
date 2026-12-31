# 13.2 Autopsy

*A case, a data source, and what the modules find*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 13](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The tool

This lesson is about Autopsy. It is the tool Rahim's lab guide was written for.

> **Autopsy is a graphical front end for The Sleuth Kit, free and open source**  
> Apache 2.0, from Sleuth Kit Labs. On Ubuntu it installs with sudo snap install autopsy. Rahim's lab guide was its manual.

The work has a fixed order.

**The order of work**

1. Create a case with a name, a folder, a case number and the examiner.
2. Add a data source, such as a disk image, a local disk, or files.
3. Choose the ingest modules that analyse it.
4. Review the results, and tag what matters.
5. Generate a report.

A case is the unit of work.

> **One case open at a time, and reports are made per case**  
> From the Autopsy documentation. Group data sources into cases with that in mind.

A data source can take three forms.

**What a data source can be**

| Source | Note |
|---|---|
| a disk image | E01 or raw; choose the first file of a set |
| a local disk | a snapshot of its file list; may need root |
| logical files | single files or folders |

The modules do the analysis.

**Some ingest modules**

| Module | Finds |
|---|---|
| Recent Activity | browser and system traces; runs RegRipper on Windows hives |
| Hash Lookup | known files to skip, known bad files to flag |
| File Type Identification | the real type, from the file's own bytes |
| Extension Mismatch | a name that lies about the type |
| Embedded File Extraction | files inside archives and Office documents |
| Keyword Search | words, in every file it can index |
| Email Parser | mbox and PST mailboxes, lesson 12.2 |

## In the lab

Now a practice disk on the lab machine.

> **On the lab machine sits a practice disk with three things planted in it**  
> A document renamed to .jpg, a deleted note, and the word invoice in a text file.

Create the case.

![A new case gets a name and a folder.](images/aut-00-case.png)

*A new case gets a name and a folder.*

Add the image.

![The data source is our E01.](images/aut-01-source.png)

*The data source is our E01.*

Pick the modules.

![The ingest modules to run.](images/aut-02-ingest.png)

*The ingest modules to run.*

Watch the results come in.

![Results arrive in the tree on the left.](images/aut-03-tree.png)

*Results arrive in the tree on the left.*

The first planted file.

![Named .jpg, but its bytes say it is a document.](images/aut-04-mismatch.png)

*Named .jpg, but its bytes say it is a document.*

The second.

![The deleted note, still readable.](images/aut-05-deleted.png)

*The deleted note, still readable.*

And now the third planted file.

![A keyword hit, with the line around it.](images/aut-06-keyword.png)

*A keyword hit, with the line around it.*

Then the report.

![An HTML report of the results, for the forensic report.](images/aut-07-report.png)

*An HTML report of the results, for the forensic report.*

One more thing about results.

> **Every result points back to a file, and to where it sits on the disk**  
> Check the important ones by hand with The Sleuth Kit, next lesson. A tool's finding is a lead until you confirm it.

Autopsy shows you where to look. You still confirm what you found. Next, The Sleuth Kit timeline.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Install Autopsy from the snap and create a case.
2. Add your image from lesson 13.1, with a few files you planted, and run the modules.
3. Find each planted file, tag it, and generate a report.

## Check yourself

1. Which module flags a file whose name lies about its type?

   - Keyword Search
   - Extension Mismatch
   - Hash Lookup
   - Email Parser

   <details><summary>Answer</summary>Extension Mismatch. It compares the name with the real type.</details>

2. What is the Hash Lookup module for?

   - skipping known files and flagging known bad ones
   - making an image
   - reading email
   - finding deleted files

   <details><summary>Answer</summary>skipping known files and flagging known bad ones. Hash sets such as the NSRL.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Autopsy 4.22 user documentation: quick start, ingest modules, reporting (sleuthkit.org)
- Autopsy snap 4.22.1 (snapcraft.io)
- Rahim's lab guide (Autopsy 4.19.2 user manual)

---

Previous: [13.1 Imaging a disk on Linux](../../module-13-forensics-and-the-final-case/13-01-imaging-a-disk-on-linux/) · Next: [13.3 The Sleuth Kit timeline](../../module-13-forensics-and-the-final-case/13-03-the-sleuth-kit-timeline/)
