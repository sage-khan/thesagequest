# A Root by Any Other Name

*An article to go with lesson 2.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

You may think you are alone on your laptop. You are not. Part 2 opens with the other residents of your machine, the accounts nobody logs in with, and the numbers that tell the system who is who. Rahim started this class with a small trick, so let us do the same.

## Tab, Twice

Type `ls` and press Tab twice, quickly. The shell lists every command that starts with those two letters. When you half remember a name, this is often faster than searching the web.

One of the names in that list is `lslogins`, which lists every user on the machine. On Ubuntu 26.04 it is not installed. The shell's answer on our lab machine said the command "can be installed with: sudo apt install util-linux-extra", and since lesson 1.3 you know exactly what to do with that line.

## Who Else Lives Here

Once installed, `lslogins` shows far more than you and root. On our machine the list included `lp`, which handles printing, `syslog`, which writes the logs, and `_apt`, which fetches packages. Most of the entries are not people at all. Every service runs as its own user.

The reason is containment. If a service is broken into, the attacker gets only what that service's user may touch, and the rest of the machine stays out of reach. The flip side matters to defenders. These quiet accounts are often the way in during an attack, precisely because nobody looks at them.

`lslogins -u` shrinks the list to the accounts people use. On our machine that was root and student, the account we made at installation.

## The Numbers Behind the Names

Every user has a number, the user id. Type `id`.

On our machine it said 1000, and among the groups it listed number 27, sudo. That group membership is the reason this account may use sudo at all.

| User id | Who |
|---|---|
| 0 | root, always |
| 1 to 999 | system users, one for each service |
| 1000 and up | people; the first account you make gets 1000 |

The 1000 is not magic. It comes from a settings file, `/etc/login.defs`, whose manual gives the range for "the creation of regular users by useradd" and says "the default value for UID_MIN (resp. UID_MAX) is 1000 (resp. 60000)" (shadow-utils, login.defs(5)) [1]. You can change the range in that file.

## Sixty-Five Thousand Users?

Rahim told his class that a Linux machine cannot hold more than about sixty-five thousand users. That was true once. The manual for the system call that sets a user id records the history. "The original Linux setuid() system call supported only 16-bit user IDs. Subsequently, Linux 2.4 added setuid32() supporting 32-bit IDs" (Linux man-pages, setuid(2)) [2]. Sixteen bits end at 65,535. Thirty-two bits give over four billion.

Large organisations still keep their users in one central directory, such as LDAP or Active Directory, and each machine asks it who may log in.

## The File Behind It All

All of this is written in one plain text file, `/etc/passwd`. Its manual says it "contains one line for each user account, with seven fields delimited by colons" (shadow-utils, passwd(5)) [3].

1. the login name
2. the password field, normally just an `x`
3. the numerical user id
4. the numerical group id
5. a comment, often the full name
6. the home folder
7. the command interpreter, the shell

The `x` is a pointer. The manual explains that if the field is a lower-case x, "the encrypted password is actually stored in the shadow(5) file instead" [3]. That file, in the words of its own manual, "must not be readable by regular users if password security is to be maintained" (shadow-utils, shadow(5)) [7].

Look at the last field of the system users. It says `/usr/sbin/nologin`. The `nologin` manual describes it as a program that will "politely refuse a login", meant "as a replacement shell field for accounts that have been disabled" (util-linux, nologin(8)) [4]. The service still runs, but nobody can open a session as that user.

## Root Has No Password

Does root have a password on Ubuntu? Ask with `sudo passwd -S root`. The second field of the answer was `L`. The `passwd` manual says that field shows whether the account "has a locked password (L), has no password (NP), or has a usable password (P)" (shadow-utils, passwd(1)) [5]. Root is locked, so nobody can log in as root at all, and you borrow its power through sudo instead.

Rahim was strict about passwords, and rightly so. Never share root, and give every account a strong password. One thing he told the class needs a correction, though. A lost password is not the end of the machine. Whoever holds the computer can start it from a live stick and set a new password, much as we stepped inside a broken system with `chroot` in lesson 0.12. Only disk encryption stops that, and if the passphrase of the encryption is lost too, the data is lost with it.

## B for Block, C for Character

One more question from his class. Why does `ls -l /dev` show a `b` or a `c` at the front of each line? The kernel sorts every device into one of two kinds, and its official list of device numbers is organised the same way, with entries such as "8 block SCSI disk devices" and "4 char TTY devices" (Linux kernel documentation, docs.kernel.org) [6]. A disk reads and writes in blocks. A serial port sends one character after another.

## The Number That Matters

Here is the forensic point of the lesson. The system does not care about the name of an account, only its number. So an intruder who adds a second account with user id 0 has made a second root, whatever innocent name it carries. One line lists every such account.

```
awk -F: '$3==0' /etc/passwd
```

It prints each line whose third field, the user id, is 0. On a clean machine you see root and nothing else. Anything more is worth an urgent question.

## Exercises

Allow fifteen minutes.

1. Type `ls` and press Tab twice.
2. Install `util-linux-extra` and run `lslogins`. Which users can log in?
3. Run `id`. Which groups are you in?
4. Find your own line in `/etc/passwd` with `grep student /etc/passwd`, using your own user name.
5. Run `ls -l /dev` and find one `b` and one `c`.
6. Run the `awk` line above and check that only root has user id 0.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which user id does root have?
   <details><summary>Answer</summary>0, always. The first person on the machine gets 1000.</details>
2. A system user has `/usr/sbin/nologin` as its shell. What does that mean?
   <details><summary>Answer</summary>Nobody can log in as this user. It can still run a service.</details>
3. You find an account called backup with user id 0. Is that harmless?
   <details><summary>Answer</summary>No. The system treats any account with id 0 as root, whatever its name. Find out who created it and when.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Every program runs as someone. In the next lesson we open our first text editors.

## References

1. shadow-utils, "login.defs(5): shadow password suite configuration," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. Linux man-pages project, "setuid(2): set user identity," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
3. shadow-utils, "passwd(5): the password file," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man5/passwd.5.html. Accessed 22 December 2026.
4. util-linux, "nologin(8): politely refuse a login," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
5. shadow-utils, "passwd(1): change user password," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
6. The Linux kernel documentation, "Linux allocated devices (4.x+ version)," https://docs.kernel.org/admin-guide/devices.html. Accessed 21 December 2026.
7. shadow-utils, "shadow(5): shadowed password file," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
