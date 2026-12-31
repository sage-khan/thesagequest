# 1.1 What Linux is, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop. Your numbers will differ, and the header in answer 4 is a shortened example of its shape.

1. `uname -r` printed `7.0.0-44-generic` on ours. The first numbers are the kernel version, the number after the dash is Ubuntu's build of it, and `generic` is the flavour for ordinary computers.
2. `cat /etc/os-release` gave `NAME="Ubuntu"` and `VERSION="24.04.5 LTS (Noble Numbat)"`. On the course machine the version is 26.04.
3. The first window says something like `/dev/pts/0` and the second `/dev/pts/1`. Each window gets its own pseudoterminal, numbered in the order they were opened.
4. A header might read like this, with the output of each command pasted under it.

   ```
   Examiner: your name
   hostnamectl      ->  Static hostname: your machine's name ...
   cat /etc/os-release ->  PRETTY_NAME="Ubuntu 26.04 LTS" ...
   uname -a         ->  Linux <name> 7.0.0-44-generic ... x86_64 GNU/Linux
   date -u          ->  Thu Dec 31 03:57:26 UTC 2026
   ```

   The time is in UTC so that notes from machines in different time zones can be put in one order.
