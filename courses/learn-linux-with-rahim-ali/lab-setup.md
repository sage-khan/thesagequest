# Lab set-up

Part of [Learn Linux with Rahim Ali](README.md).

Every command in this course was run on a real machine, and every picture in the notes was taken from its screen. Your results
will match ours most closely if your practice machine is set up the same way.

## The machine

| | In our lab | What you need at least |
|---|---|---|
| System | Ubuntu 26.04 LTS, desktop image | the same release; on other releases some outputs look different |
| Memory | 6 GB | 4 GB |
| Disk | a virtual disk of its own | 25 GB free |
| User name | `student` | any name, but the notes say `student` |
| Computer name | `linux-lab` | any name |
| Password | chosen at install, never shown | your own, written as `YOUR_PASSWORD` in these notes |

## Setting it up

1. Download the Ubuntu 26.04 LTS desktop image and check its fingerprint (lesson 0.2).
2. Make a virtual machine with at least 4 GB of memory and 25 GB of disk (lesson 0.13 on Windows, lesson 4.1 on Linux). If you
   would rather install on a real computer, Module 0 shows how to keep Windows beside it.
3. Install Ubuntu (lesson 0.7). Make the user `student` and choose a password that you use nowhere else.
4. After the first start, install the updates (lesson 0.11).
5. Take a snapshot of the clean machine and call it `clean`. When a lesson leaves things behind, go back to it.

## Before each lesson

Some lesson notes begin with **Get ready**. Paste those lines into the terminal of your practice machine; they make the folders
and files the lesson starts from, and remove what an earlier try left behind.

Every lab in the course runs on this one machine. Where Rahim's class used a second computer (the copy of a database in 7.2, the
cluster in 8.4), the lesson shows how to do it on the same machine.

## Keep it a practice machine

The security lessons (Modules 8 to 13) open ports, add accounts and, in the final case, break into the machine on purpose. Run them
only on a virtual machine made for the course, never on a computer that holds your own files or faces the internet, and go back to
the `clean` snapshot when you are done.
