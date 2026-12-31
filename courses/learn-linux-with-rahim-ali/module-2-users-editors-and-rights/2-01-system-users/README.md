# 2.1 System users and passwords

*Who else lives on your machine, what the numbers mean, and why root has no password*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Tab, twice

First, a small trick. Type ls, and press Tab twice, quickly.

![Type ls and press Tab twice to see every command that starts with ls.](images/users-01-tabtab.png)

*Type ls and press Tab twice to see every command that starts with ls.*

Every command that starts with l s. When you do not remember a name, this is often faster than searching.

## Who else lives here

One of them is ls logins. It lists every user on the machine. Let us try it.

> **"Command 'lslogins' not found, but can be installed with: sudo apt install util-linux-extra"**  
> The answer of Ubuntu 26.04. You learned what to do in lesson 1.3.

Not installed. On Ubuntu 26.04 it comes in a package called util linux extra. You already know how to install a package. And here they are. Not only you and root. Many more.

![lslogins lists every user. root is number 0 and runs most processes. lp, the user of the printing service.](images/users-02-lslogins.png)

*lslogins lists every user. root is number 0 and runs most processes. lp, the user of the printing service.*

Most of them are not people. Every service on the machine runs as its own user. L P handles printing. syslog writes the logs, and underscore apt fetches packages.

![_apt fetches packages, syslog writes the logs.](images/users-02-lslogins.png)

*_apt fetches packages, syslog writes the logs.*

Why? If a service is broken into, the attacker gets only what that user may touch, not the whole machine. And when a system is attacked, these quiet accounts are often the way in, because nobody looks at them. With minus u, the list shrinks to the accounts people use. Root, and student, the account we made when we installed.

![lslogins -u keeps only the accounts people use, root and student.](images/users-03-lslogins-u.png)

*lslogins -u keeps only the accounts people use, root and student.*

## The numbers

Every user has a number, the user id. Type id.

![id shows your number, 1000, the first person on this machine. Group 27, sudo. That is why student may use sudo.](images/users-04-id.png)

*id shows your number, 1000, the first person on this machine. Group 27, sudo. That is why student may use sudo.*

One thousand. And in the list of groups, number twenty seven, sudo. That is why this account may use sudo. The rule is simple. Root is always zero. System users have numbers below one thousand. People start at one thousand.

**What the numbers mean**

| User id | Who |
|---|---|
| 0 | root, always |
| 1 to 999 | system users, one for each service |
| 1000 and up | people. The first account you make gets 1000 |

Where does one thousand come from? From a settings file, slash etc slash login dot defs.

![useradd gives people numbers from 1000 to 60000. The range can be changed in this file.](images/users-05-ranges.png)

*useradd gives people numbers from 1000 to 60000. The range can be changed in this file.*

Rahim told his class that a machine cannot have more than about sixty five thousand users. That was true long ago, when user ids had sixteen bits.

> **Long ago user ids had 16 bits. Since Linux 2.4 they have 32**  
> 16 bits end at 65,535. 32 bits give over four billion. Large organisations still keep their users in one central directory, such as LDAP or Active Directory.

Since Linux 2.4 they have thirty two bits, over four billion. Large organisations still keep their users in one central directory, such as LDAP or Active Directory, and the machines ask it who may log in.

## The file behind it

All of this is written in one text file, slash etc slash passwd.

![Each user gets one line with the name, x for the password kept elsewhere, user id, group id, a comment, home folder and shell. System users get nologin as their shell. They run services, but nobody can log in as them. And student, 1000, with a home folder and bash.](images/users-06-passwd.png)

*Each user gets one line with the name, x for the password kept elsewhere, user id, group id, a comment, home folder and shell. System users get nologin as their shell. They run services, but nobody can log in as them. And student, 1000, with a home folder and bash.*

One line for each user. The name, an x, which means the password is kept in another file, the user id, the group id, a comment, the home folder, and the shell. Look at the shell of the system users. No login. They can run a service, but nobody can log in as them. And student, with number one thousand, a home folder and bash.

## Root and passwords

Does root have a password? Ask passwd minus capital S.

![L means locked. On Ubuntu, root has no password, so nobody can log in as root. You use sudo instead.](images/users-07-root-locked.png)

*L means locked. On Ubuntu, root has no password, so nobody can log in as root. You use sudo instead.*

L, for locked. On Ubuntu root has no password at all, so nobody can log in as root. That is why we borrow its power with sudo. Rahim was strict about passwords. Never share root, and give every account a strong password. One thing needs a correction. A lost password is not the end of the machine.

> **A lost password is not the end of the machine**  
> Whoever holds the machine can set a new one from a live stick. Only an encrypted disk stops that, and if you lose its passphrase, the data is lost with it.

Whoever holds the machine can set a new password from a live stick. Only an encrypted disk stops that. And if you lose the passphrase of the encryption too, the data is lost with it.

## Two kinds of devices

One last question from his class. Why does ls -l in slash dev show a b or a c at the front?

![b marks a block device. The disk reads and writes in blocks. c stands for a character device. A serial port sends one character after another.](images/users-08-devices.png)

*b marks a block device. The disk reads and writes in blocks. c stands for a character device. A serial port sends one character after another.*

B is a block device. A disk reads and writes in blocks. C is a character device. A serial port sends one character after another. That is how Linux tells its hardware apart.

## A number worth checking

One more thing about the number zero. The system does not care about the name, only the number, so an intruder who adds an account with id zero has made a second root.

> **Only root should have user id 0. A second account with 0 is a backdoor**  
> The system treats it as root, whatever its name. A single line, awk -F: '$3==0' /etc/passwd, lists every such account.

Every program runs as someone. In the next lesson we open our first text editors.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Type ls and press Tab twice.
2. Install util-linux-extra and run lslogins. Which users can log in?
3. Run id. Which groups are you in?
4. Find your own line in /etc/passwd.
5. Look at ls -l /dev and find one b and one c.

## Check yourself

1. Which user id does root have?

   - 1
   - 0
   - 1000
   - 65535

   <details><summary>Answer</summary>0. Root is always 0. The first person on the machine gets 1000.</details>

2. A system user has /usr/sbin/nologin as its shell. What does that mean?

   - it has no password
   - nobody can log in as this user
   - it is deleted
   - it is root

   <details><summary>Answer</summary>nobody can log in as this user. It can still run a service, but it cannot open a session.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man lslogins, man id, man passwd
- man 5 login.defs (UID_MIN 1000, UID_MAX 60000)
- man 2 setuid (32-bit ids since Linux 2.4)
- man 5 passwd

---

Previous: [1.5 The tree of folders](../../module-1-meeting-linux/1-05-the-tree-of-folders/) · Next: [2.2 Text editors: nano and vi](../../module-2-users-editors-and-rights/2-02-nano-and-vi/)
