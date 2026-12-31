# 2.1 System users and passwords, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 3, 5 and 6 on an Ubuntu 24.04 laptop, where `lslogins` was already installed. For answer 1 we used `compgen -c ls`, which prints the same list that Tab offers.

1. Tab twice lists every command that starts with `ls`. Ours showed among others `ls`, `lsblk`, `lscpu`, `lslogins`, `lsmod`, `lsof`, `lspci` and `lsusb`.
2. `sudo apt install util-linux-extra`, then `lslogins`. Most lines are service accounts, such as `lp`, `syslog` and `_apt`, whose shell is `/usr/sbin/nologin` or `/bin/false`. `lslogins -u` keeps the user accounts, usually root and the one you made at installation. Note that root cannot log in with a password on Ubuntu, because it has none until you set one.
3. `id` prints your number, your main group and every group. Ours listed among others `27(sudo)`, which is what lets the account use sudo, and `4(adm)`, which may read many logs.
4. `grep student /etc/passwd` prints one line such as `student:x:1000:1000:Student,,,:/home/student:/bin/bash`. Lesson 2.5 names the seven fields.
5. `ls -l /dev` shows the type in the first letter. A `b` is a block device, such as a disk partition (ours was `dm-0`, an encrypted volume), and a `c` is a character device, such as `tty0` or `null`.
6. `awk -F: '$3==0' /etc/passwd` printed exactly one line, `root:x:0:0:root:/root:/bin/bash`. A second line with 0 in the third field would be a second root account, a classic sign of an intruder.
