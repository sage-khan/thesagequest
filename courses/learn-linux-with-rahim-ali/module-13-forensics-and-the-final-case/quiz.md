# Module 13 quiz

Questions from the lessons of [Module 13](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 13.1

1. Which format keeps the case number inside the image?

   - a) raw dd
   - b) E01
   - c) a zip file
   - d) none

2. What does ewfverify do?

   - a) writes a new image
   - b) recomputes the hash and compares
   - c) mounts the image
   - d) deletes bad sectors

## Lesson 13.2

3. Which module flags a file whose name lies about its type?

   - a) Keyword Search
   - b) Extension Mismatch
   - c) Hash Lookup
   - d) Email Parser

4. What is the Hash Lookup module for?

   - a) skipping known files and flagging known bad ones
   - b) making an image
   - c) reading email
   - d) finding deleted files

## Lesson 13.3

5. Which of these times can touch -d not set on ext4?

   - a) modified
   - b) accessed
   - c) born
   - d) all of them

6. What does fls -m produce?

   - a) a disk image
   - b) a body file for mactime
   - c) a report
   - d) a hash

## Lesson 13.4

7. Which evidence shows how the attacker got in?

   - a) the cron line
   - b) failed then accepted passwords from one address
   - c) the SUID file
   - d) the beacon

8. After finding all this, what is the safe fix?

   - a) delete the files we found
   - b) rebuild from a clean image
   - c) change the kworker name
   - d) reboot

## Lesson 13.5

9. Ransomware encrypts a company's files. Which property is hit most directly?

   - a) confidentiality
   - b) integrity
   - c) availability
   - d) none

10. What is a chain of custody for?

   - a) speeding up the analysis
   - b) showing who held the evidence, and when, so it can be trusted
   - c) encrypting evidence
   - d) naming the attacker

11. A server is still running. What do you capture first?

   - a) the disk
   - b) memory
   - c) the printed logs
   - d) photos of the room

12. An image and its source give the same SHA-256. What does that show?

   - a) the copy is identical
   - b) the disk is clean
   - c) the image is compressed
   - d) nothing

13. A file's modified time says 2020, its change time says today. What is most likely?

   - a) the clock is broken
   - b) the time was set by hand
   - c) the file is from 2020
   - d) the disk is failing

14. Which Windows hive records the USB storage devices a computer has seen?

   - a) SAM
   - b) SECURITY
   - c) SYSTEM
   - d) NTUSER.DAT

15. Which of these is not a Windows registry hive?

   - a) SOFTWARE
   - b) SAM
   - c) STORAGE
   - d) SECURITY

16. Windows logon type 10 means what?

   - a) a local logon
   - b) a network share
   - c) a remote desktop logon
   - d) a service

17. A host connects to the same outside address every sixty seconds. What do you suspect?

   - a) a software update
   - b) a beacon to an attacker's server
   - c) a time server
   - d) nothing

18. Which is not a job of a SIEM?

   - a) collecting logs
   - b) keeping them
   - c) raising alerts
   - d) patching the servers

19. The From line names your chief executive. What do you check?

   - a) nothing, it is from the CEO
   - b) Return-Path and the Received lines
   - c) the subject
   - d) the font

20. Which indicator costs an attacker most to change?

   - a) a file hash
   - b) an IP address
   - c) a domain name
   - d) how they work

21. Should an incident report include the root cause?

   - a) yes, it is what prevents the next one
   - b) no, it is private
   - c) only for executives
   - d) only if asked

22. A server was broken into and you found five backdoors. What now?

   - a) delete the five
   - b) rebuild from a clean image
   - c) reboot it
   - d) rename the files
