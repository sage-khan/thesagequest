# 13.5 The assessment

*Fourteen questions, each answer explained*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The questions

This is the assessment.

Here is how it works.

Ransomware encrypts a company's files. Which property is hit most directly?

Availability. What is a chain of custody for?

Showing who held the evidence, and when, so it can be trusted. A server is still running. What do you capture first?

Memory. An image and its source give the same hash. What does that show?

The copy is identical. A file's modified time says twenty twenty, its change time says today. What is most likely?

The time was set by hand. Which Windows hive records the USB storage devices a computer has seen?

SYSTEM. Which of these is not a Windows registry hive?

STORAGE. Windows logon type ten means what?

A remote desktop logon. A host connects to the same outside address every sixty seconds. What do you suspect?

A beacon. But check it. Which of these tasks does a SIEM not do?

Patching the servers. The From line names your chief executive. What do you check?

Return-Path, and the Received lines. Which indicator costs an attacker most to change?

How they work. Should an incident report include the root cause?

Yes. It is what prevents the next one. A server was broken into and you found five backdoors. What now?

Rebuild from a clean image.

## The end

Now count your answers.

That is the course. Linux, from the first command to a full investigation.

## Check yourself

1. Ransomware encrypts a company's files. Which property is hit most directly?

   - confidentiality
   - integrity
   - availability
   - none

   <details><summary>Answer</summary>availability. The files are there, but cannot be used. Lesson 9.1.</details>

2. What is a chain of custody for?

   - speeding up the analysis
   - showing who held the evidence, and when, so it can be trusted
   - encrypting evidence
   - naming the attacker

   <details><summary>Answer</summary>showing who held the evidence, and when, so it can be trusted. Lesson 10.2.</details>

3. A server is still running. What do you capture first?

   - the disk
   - memory
   - the printed logs
   - photos of the room

   <details><summary>Answer</summary>memory. It disappears first. Lessons 10.2 and 10.9.</details>

4. An image and its source give the same SHA-256. What does that show?

   - the copy is identical
   - the disk is clean
   - the image is compressed
   - nothing

   <details><summary>Answer</summary>the copy is identical. Lessons 10.3 and 13.1.</details>

5. A file's modified time says 2020, its change time says today. What is most likely?

   - the clock is broken
   - the time was set by hand
   - the file is from 2020
   - the disk is failing

   <details><summary>Answer</summary>the time was set by hand. touch cannot set the change time. Lesson 13.3.</details>

6. Which Windows hive records the USB storage devices a computer has seen?

   - SAM
   - SECURITY
   - SYSTEM
   - NTUSER.DAT

   <details><summary>Answer</summary>SYSTEM. Lesson 12.4.</details>

7. Which of these is not a Windows registry hive?

   - SOFTWARE
   - SAM
   - STORAGE
   - SECURITY

   <details><summary>Answer</summary>STORAGE. Lesson 12.4.</details>

8. Windows logon type 10 means what?

   - a local logon
   - a network share
   - a remote desktop logon
   - a service

   <details><summary>Answer</summary>a remote desktop logon. Lesson 11.4.</details>

9. A host connects to the same outside address every sixty seconds. What do you suspect?

   - a software update
   - a beacon to an attacker's server
   - a time server
   - nothing

   <details><summary>Answer</summary>a beacon to an attacker's server. Check it, though: some normal programs poll too. Lesson 11.2.</details>

10. Which is not a job of a SIEM?

   - collecting logs
   - keeping them
   - raising alerts
   - patching the servers

   <details><summary>Answer</summary>patching the servers. It watches; it does not fix. Lesson 11.5.</details>

11. The From line names your chief executive. What do you check?

   - nothing, it is from the CEO
   - Return-Path and the Received lines
   - the subject
   - the font

   <details><summary>Answer</summary>Return-Path and the Received lines. The sender writes From. Lesson 12.2.</details>

12. Which indicator costs an attacker most to change?

   - a file hash
   - an IP address
   - a domain name
   - how they work

   <details><summary>Answer</summary>how they work. The top of the Pyramid of Pain. Lesson 12.1.</details>

13. Should an incident report include the root cause?

   - yes, it is what prevents the next one
   - no, it is private
   - only for executives
   - only if asked

   <details><summary>Answer</summary>yes, it is what prevents the next one. Lesson 12.3.</details>

14. A server was broken into and you found five backdoors. What now?

   - delete the five
   - rebuild from a clean image
   - reboot it
   - rename the files

   <details><summary>Answer</summary>rebuild from a clean image. You cannot be sure there is no sixth. Lessons 10.5 and 13.4.</details>

## Sources

- The lessons of this course, Parts 9 to 13
- Rahim's pre-training skills assessment (topics only)
