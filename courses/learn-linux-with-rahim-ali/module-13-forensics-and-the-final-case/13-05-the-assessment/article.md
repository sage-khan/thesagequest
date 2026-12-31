# Fourteen Questions

*An article to go with lesson 13.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim gave his class a skills assessment before his incident response programme began. His questions followed a published book, so they stay with the book. The fourteen below are our own, over the forensics half of this course, and each answer names the lesson to go back to. Two of his items are not carried over in any form, because both are open to argument. One said courtroom testimony is not part of the forensic process, and the other that automated response is not a job of a SIEM, while many SIEMs today do trigger responses. His questions on the registry and on USB history survive in new words, since lesson 12.4 now teaches them.

Pick your answer before you open each one.

## The Questions

1. Ransomware encrypts a company's files. Which property is hit most directly? Confidentiality, integrity, availability, or none?
   <details><summary>Answer</summary>Availability. The files are still there and cannot be used. Some ransomware also copies the files out before locking them, which hits confidentiality as well, lesson 9.1.</details>
2. What is a chain of custody for? Speeding up the analysis, showing who held the evidence and when so it can be trusted, encrypting evidence, or naming the attacker?
   <details><summary>Answer</summary>Showing who held the evidence, and when, so that it can be trusted, lesson 10.2.</details>
3. A server is still running. What do you capture first? The disk, memory, the printed logs, or photos of the room?
   <details><summary>Answer</summary>Memory. It disappears first, lessons 10.2 and 10.9.</details>
4. An image and its source give the same SHA-256. What does that show? That the copy is identical, that the disk is clean, that the image is compressed, or nothing?
   <details><summary>Answer</summary>That the copy is identical. It says nothing about whether the disk is clean, lessons 10.3 and 13.1.</details>
5. A file's modified time says 2020, and its change time says today. What is most likely? A broken clock, a time set by hand, a file from 2020, or a failing disk?
   <details><summary>Answer</summary>The time was set by hand. touch sets the access and modification times, and the change time moves when it does, lesson 13.3.</details>
6. Which Windows hive records the USB storage devices a computer has seen? SAM, SECURITY, SYSTEM or NTUSER.DAT?
   <details><summary>Answer</summary>SYSTEM, beside SetupAPI.dev.log, lesson 12.4.</details>
7. Which of these is not a Windows registry hive? SOFTWARE, SAM, STORAGE or SECURITY?
   <details><summary>Answer</summary>STORAGE, lesson 12.4.</details>
8. What does Windows logon type 10 mean? A local logon, a network share, a remote desktop logon, or a service?
   <details><summary>Answer</summary>A remote desktop logon. Microsoft's name for it is RemoteInteractive, "a user logged on to this computer remotely using Terminal Services or Remote Desktop" (Microsoft, event 4624) [1], lesson 11.4.</details>
9. A host connects to the same outside address every sixty seconds. What do you suspect? A software update, a beacon to an attacker's server, a time server, or nothing?
   <details><summary>Answer</summary>A beacon. Check it, though, since some normal programs poll on a timer too, lesson 11.2.</details>
10. Which of these is not a job of a SIEM? Collecting logs, keeping them, raising alerts, or patching the servers?
    <details><summary>Answer</summary>Patching the servers. A SIEM watches, and fixing is someone else's job, lesson 11.5.</details>
11. The From line names your chief executive. What do you check? Nothing, Return-Path and the Received lines, the subject, or the font?
    <details><summary>Answer</summary>Return-Path and the Received lines, which the servers wrote. The sender writes From, lesson 12.2.</details>
12. Which indicator costs an attacker most to change? A file hash, an IP address, a domain name, or how they work?
    <details><summary>Answer</summary>How they work, the top of the Pyramid of Pain (Bianco 2013) [2], lesson 12.1.</details>
13. Should an incident report include the root cause? Yes, because it prevents the next one; no, it is private; only for executives; or only if asked?
    <details><summary>Answer</summary>Yes. NIST's guide pairs lessons learned with "root cause analysis" as what improves risk management (Nelson et al. 2025) [3], lesson 12.3.</details>
14. A server was broken into and you found five backdoors. What now? Delete the five, rebuild from a clean image, reboot it, or rename the files?
    <details><summary>Answer</summary>Rebuild from a clean image. You cannot be sure there is no sixth, lessons 10.5 and 13.4.</details>

## Counting Up

Twelve or more right, and you are ready to work a real case under someone who has done a few. Fewer, and the answers point you to the lessons to watch again. Either way, do the final case of lesson 13.4 once more, this time without looking at the steps.

## Exercises

Allow two hours, in a virtual machine.

1. Answer the fourteen questions on paper, without the course open.
2. For each wrong answer, watch the lesson it names again, and write one sentence on what you missed.
3. Stage the case of lesson 13.4 on a fresh machine and solve it without the article.
4. Write its one-page executive summary, and give it to someone outside IT to read.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which two lessons would you go back to before your first real case, and why?
   <details><summary>Answer</summary>There is no single right answer. The order of work in lesson 10.2 and the report in lesson 12.3 are good picks, since every case begins with the first and ends with the second.</details>
2. What did the course do, start to finish?
   <details><summary>Answer</summary>Linux, from the first command to a full investigation of a broken-into server.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. That is the course. Rahim's course started with a terminal and a few commands, and it ends with a case you can solve and write up yourself. Hence my own advice, now that the course is done. Keep a virtual machine around, break it on purpose, and go looking for your own tracks.

## References

1. Microsoft, "4624(S): An account was successfully logged on," Microsoft Learn, https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4624. Accessed 22 December 2026.
2. Bianco 2013, "The Pyramid of Pain," Enterprise Detection & Response, 1 March 2013, updated 17 January 2014, https://detect-respond.blogspot.com/2013/03/the-pyramid-of-pain.html. Accessed 22 December 2026.
3. Nelson et al. 2025, "Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile," NIST SP 800-61r3, April 2025, https://doi.org/10.6028/NIST.SP.800-61r3. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
