# Module 12. Day four: threats, email, reports, systems

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions |
|---|---|---|---|
| [12.1](12-01-identifying-threats/) | Identifying threats: the common kinds, and the signs on a system | 3 | 2 |
| [12.2](12-02-email-as-evidence/) | Email as evidence: headers, attachments, mailboxes, a PST on Linux | 3 | 2 |
| [12.3](12-03-writing-the-report/) | Writing the report | 3 | 2 |
| [12.4](12-04-windows-for-the-investigator/) | Windows for the investigator: structure, logs, registry, USB history | 3 | 2 |
| [12.5](12-05-linux-for-the-investigator/) | Linux for the investigator: a summary pointing back to Modules 1 to 8 | 3 | 2 |

## What you practise

**[12.1](12-01-identifying-threats/) Identifying threats: the common kinds, and the signs on a system**

1. Plant a harmless file, an autostart entry and a cron line.
2. Write their hash, address and name into indicator files, and sweep for each.
3. Change one byte, sweep again, then find it by its behaviour.

**[12.2](12-02-email-as-evidence/) Email as evidence: headers, attachments, mailboxes, a PST on Linux**

1. Set up local mail, and send yourself a message with an attachment.
2. Read its headers from the bottom up, and decode the attachment; compare hashes.
3. Send one with a forged From, and find what gives it away.

**[12.3](12-03-writing-the-report/) Writing the report**

1. Take your notes from the lesson 11.5 exercise.
2. Write a one-page executive summary and a timeline in UTC.
3. List each piece of evidence with its hash, and give it to a classmate to check.

**[12.4](12-04-windows-for-the-investigator/) Windows for the investigator: structure, logs, registry, USB history**

1. Attach a USB stick, or a virtual one, to a Linux machine.
2. Find its vendor, product and serial number in the kernel log.
3. Remove it, and find both moments in the journal afterwards.

**[12.5](12-05-linux-for-the-investigator/) Linux for the investigator: a summary pointing back to Modules 1 to 8**

1. Write a script that runs the commands from this lesson.
2. It saves each output to its own file in a case folder, with the time in UTC.
3. It ends by hashing every file. Run it, and check the hashes on another machine.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [Threats, email and the written report](reading/threats-email-and-reports.md), lessons 12.1 and 12.2 and 12.3

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
