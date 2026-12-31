# 1.3 Root, sudo and packages

*The account that can do anything, how to borrow its power for one command, and where programs come from*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 1](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The account that can do anything

Every Linux system has one account that can do everything. It is called root.

> **Root can do anything, and never asks**  
> Delete the wrong folder as root and it is gone. There is no undo and no question first.

Root can delete any file, change any setting and stop any program. And it never asks you first. If you remove the wrong folder as root, it is gone, and there is no undo. That is why we do not work as root. We work as a normal user, and borrow the power of root only when we need it.

## Small and capital letters

Before we borrow anything, one habit that will save you hours. Type Date, with a capital D.

![Date with a capital D is not a command. Linux tells small and capital letters apart. It even guesses that you meant date, in small letters.](images/cmd-01-case.png)

*Date with a capital D is not a command. Linux tells small and capital letters apart. It even guesses that you meant date, in small letters.*

Command not found. Linux tells small and capital letters apart. Date and date are two different words, and a file called File is not the file called file. The system even guesses what you meant. The command is date, all in small letters.

## Borrowing root with sudo

Now let us look into the home folder of root. ls slash root.

![The folder of root is closed to a normal user.](images/cmd-02-denied.png)

*The folder of root is closed to a normal user.*

Permission denied. A normal user may not look there. Put sudo in front. It means, run this one command as root.

![sudo asks for your own password, not the password of root.](images/cmd-03-password.png)

*sudo asks for your own password, not the password of root.*

It asks for a password. It wants your own password, not the password of root. Only users that the system trusts may use sudo. On Ubuntu 26.04 a star appears for each letter. Many other systems show nothing while you type, and that is normal too.

![Ubuntu 26.04 shows a star for each letter. Many other systems show nothing at all.](images/cmd-03b-typed.png)

*Ubuntu 26.04 shows a star for each letter. Many other systems show nothing at all.*

Press enter, and for this one command you are root. The folder opens.

![For this one command you were root, and the folder opened.](images/cmd-04-root-files.png)

*For this one command you were root, and the folder opened.*

Rahim used to say that sudo remembers you for five minutes. On Ubuntu it is fifteen. The manual says so. After that, it asks for the password again.

![After the password, sudo trusts you for 15 minutes on Ubuntu. Then it asks again.](images/cmd-09b-timeout.png)

*After the password, sudo trusts you for 15 minutes on Ubuntu. Then it asks again.*

So there are two ways to be powerful. Root is powerful all the time. Sudo is powerful for one command.

**Two ways to be powerful**

|   | What it means |
|---|---|
| root | the administrator account. Every command runs with full power |
| sudo command | only this one command runs as root, after your own password |

And sudo does not forget. Every time someone uses it, the system writes a line, and the journal shows us the last one.

![Every sudo leaves a line that says who ran it, from which terminal, in which folder, as whom, and the command.](images/cmd-10-sudo-journal.png)

*Every sudo leaves a line that says who ran it, from which terminal, in which folder, as whom, and the command.*

It says who it was, from which terminal, in which folder, as which user, and the exact command. When something changed on a server and nobody remembers doing it, this is where an investigator looks first. On Ubuntu these lines are also kept in a file, slash var slash log slash auth dot log. A normal user may not read it, so we count the sudo lines with sudo. On this lab machine there are six hundred and sixty two.

![The same lines go to /var/log/auth.log, which a normal user may not read. 662 sudo commands on this lab machine so far.](images/cmd-11-auth-log.png)

*The same lines go to /var/log/auth.log, which a normal user may not read. 662 sudo commands on this lab machine so far.*

## Where programs come from

Let us ask for a calendar. Type cal.

![No calendar yet. The answer even says which package holds it.](images/cmd-05-cal-missing.png)

*No calendar yet. The answer even says which package holds it.*

Not found, but the answer already tells us how to get it. sudo apt install ncal. On Windows you would search the web for an installer. Linux works differently. Your distribution keeps a repository, a large collection of programs, checked and ready.

**Where programs come from**

1. A repository is a collection of programs, kept by your distribution
2. Each program comes in a package, .deb on Ubuntu and Debian and .rpm on Red Hat and Fedora
3. apt fetches the package, checks it and puts every file in its place

Each program comes in a package. Ubuntu and Debian use dot deb files, Red Hat and Fedora use dot r p m. And apt is the tool that fetches a package, checks it, and puts every file where it belongs. First we tell apt to read the newest lists, with sudo apt update.

![apt update reads the lists of the repositories. resolute is the name of Ubuntu 26.04, main and universe are parts of the archive. It installs nothing. It only learns what is new.](images/cmd-06-update.png)

*apt update reads the lists of the repositories. resolute is the name of Ubuntu 26.04, main and universe are parts of the archive. It installs nothing. It only learns what is new.*

Each line here is one list from the repository. Resolute is the name of Ubuntu 26.04. Main and universe are parts of the archive, and a m d 64 is the kind of processor. At the end it says how many packages could be upgraded. It installed nothing. It only learned what is new. Now the install. We type sudo apt install ncal, and apt does the rest.

![There is one package to install, ncal. It comes from the universe part of the archive, 20.8 kB. Set up. Done.](images/cmd-07-install.png)

*There is one package to install, ncal. It comes from the universe part of the archive, 20.8 kB. Set up. Done.*

One small package, from the universe part of the archive. Unpacked, set up, done. Now type cal once more.

![And now cal answers.](images/cmd-08-cal.png)

*And now cal answers.*

And there is the month. Four apt commands carry you a long way. Update, search, install and remove.

**Four commands for packages**

| You type | It does |
|---|---|
| sudo apt update | fetches the new lists. Installs nothing |
| apt search ncal | looks for a package by name or word |
| sudo apt install ncal | fetches the package and installs it |
| sudo apt remove ncal | takes it off again |

Borrow root for one command, never more. In the next lesson we look around our own system.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Type Date with a capital D, then date. Read both answers.
2. Try ls /root, then sudo ls /root.
3. Run sudo apt update and count the packages that can be upgraded.
4. Install ncal and look at this month with cal.

## Check yourself

1. You type sudo apt install ncal. Whose password does sudo want?

   - the password of root
   - your own password
   - no password at all
   - the password of the repository

   <details><summary>Answer</summary>your own password. sudo asks for your own password, and only users it trusts may use it.</details>

2. What does sudo apt update install?

   - all new versions
   - the package you name
   - nothing
   - a new kernel

   <details><summary>Answer</summary>nothing. It only fetches the new lists. sudo apt upgrade installs the new versions.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- journalctl _COMM=sudo and /var/log/auth.log on the lab machine, Ubuntu 26.04, 2026-12-22
- man sudoers (sudo-rs 0.2.13, timestamp_timeout, the default is 15)
- man apt
- Ubuntu package ncal, packages.ubuntu.com/resolute/ncal
- Debian packages use .deb, Red Hat .rpm

---

Previous: [1.2 Terminal and shell](../../module-1-meeting-linux/1-02-terminal-and-shell/) · Next: [1.4 Looking at your own system](../../module-1-meeting-linux/1-04-looking-at-your-system/)
