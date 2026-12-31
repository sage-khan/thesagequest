# Where do you stand? A self-check before Module 9

Part of [Learn Linux with Rahim Ali](../README.md), [Module 9](./README.md). Goes with lesson [9.1](9-01-what-an-incident-is/).

Rahim began his incident response programme with a short test, so that he knew what his class already brought with them. This is
our version of it, in our own words, for the same ground, which covers response teams and plans, evidence, logs, memory, Windows traces and
reports. Do it before lesson 9.1, without notes and without searching. Then check yourself with [the answers](self-check-answers.md),
which say for every question which lesson teaches it.

Nobody passes or fails this. If you get fewer than ten right, that is normal, because Modules 9 to 13 are where you learn it. Do it
again after lesson 13.5 and compare.

1. A company is putting its incident response team together. Who belongs to the core team that works every incident from start to
   finish?
   - a) the incident coordinator, who runs the response, and the analysts who investigate
   - b) the company's lawyer, who must approve every step
   - c) the press officer, who speaks for the company
2. True or false? A response plan works without tools, spare machines or forensic software ready beforehand, since those can be
   bought once an incident starts.
3. You need to stop an attacker spreading. Which way of separating machines is hardest to carry out well?
   - a) pulling the network cable from one machine
   - b) blocking a range of addresses at the edge firewall
   - c) moving a group of machines into their own network segment
   - d) cutting the machines off logically while they keep running, for example in a virtual environment shared with others
4. An attacker reads the salary file, changes two rows in it and then encrypts the server. Which of the three security goals were hit?
   - a) only confidentiality
   - b) confidentiality and integrity
   - c) confidentiality, integrity and availability
5. Which of these is not one of the working steps of a forensic examination itself?
   - a) finding what may hold evidence
   - b) collecting it in a way that can be checked
   - c) analysing what was collected
   - d) the examiner's appearance as a witness
6. True or false? A written record of who held a piece of evidence, when and why, from the moment it was seized, is what lets others
   trust that it was not changed.
7. You search the logs of a web server only for one address and one hour, instead of reading everything. Is that a filtered review?
8. True or false? Wireshark can show the names of the machines in a capture instead of only their addresses.
9. What can a copy of a machine's memory tell you that its disk often cannot?
   - a) which programs were running
   - b) which network connections were open
   - c) commands that were typed
   - d) all three
10. You look at the network connections in a memory image. Which of these is a separate check, not part of reading the connections?
    - a) the name of the program that owns each connection
    - b) the program that started that program
    - c) whether the system hides processes from its own tools
    - d) the other addresses and names linked to the connection
11. True or false? Saving the files of a suspicious process from a memory image to your own analysis machine can never harm that
    machine.
12. Which of these do most forensic suites, free or paid, give you?
    - a) a view of the raw bytes in hexadecimal
    - b) recovery of email messages from a disk
    - c) the details stored inside files, such as their author and dates
    - d) all three
13. On a Windows machine, where would you look first for the USB drives that were ever plugged in?
    - a) the hive of the user accounts
    - b) the hive of the security policy
    - c) the hive of the system's own settings and devices
    - d) the hive of one user's settings
14. Which of these is not one of the Windows registry hives?
    - a) SYSTEM
    - b) SAM
    - c) STORAGE
    - d) SOFTWARE
15. True or false? Logs carry more weight as evidence when the company kept them as part of its everyday work, not only after the
    incident began.
16. Which of these does a SIEM usually not do by itself?
    - a) keep logs for a set time
    - b) act on its own to repair an attacked machine
    - c) raise an alert when a rule matches
    - d) gather logs from many machines in one place
17. Why do the machines of a network send their logs to a separate collector?
    - a) a collector writes the logs faster than the machine itself
    - b) an intruder on one machine cannot erase the copies on the collector
    - c) the logs take less space on a collector
    - d) the machines no longer need their clocks set
18. True or false? The same incident report can be sent to the board, to the technical team and to a regulator without changes.
19. True or false? An incident report should leave out how the attacker got in, since that belongs only in the forensic report.
20. Which of these does not belong in a forensic report?
    - a) the tools used and their versions
    - b) a list of the exhibits examined
    - c) the examiner's conclusions, marked as opinion
    - d) the examiner's full life story

The answers are in [self-check-answers.md](self-check-answers.md). Try every task first.
