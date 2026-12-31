# With Great Power Comes a Password Prompt

*An article to go with lesson 1.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Every Linux system has one account that can do anything. It is called root. Rahim's way of describing it was blunt. Root can do anything, and root never asks.

Root can delete any file, change any setting and stop any program. If you remove the wrong folder as root, it is gone, with no undo and no "are you sure" first. Uncle Ben's line to Peter Parker applies almost word for word. That is why we do not work as root. We work as an ordinary user and borrow root's power only for the one command that needs it.

## Date Is Not date

Before we borrow anything, one habit that saves hours. Type `Date` with a capital D.

The shell answers that the command was not found, and on our lab machine it even suggested the right spelling, `date` in small letters. Linux tells small and capital letters apart. `Date` and `date` are two different words, and a file called `File` is a different file from `file`. Windows users trip over this for a week, then never again.

## Borrowing Root With sudo

Now try to look into root's own home folder.

```
ls /root
sudo ls /root
```

The first answer is "Permission denied". An ordinary user may not look there. The second adds `sudo` in front, which means run this one command as root, and it asks for a password. It wants your own password, the one you chose at installation. The sudo-rs manual, the version Ubuntu 26.04 ships, says that it "validates the invoking user's credentials, not the target user's (or root's) credentials" (Trifecta Tech Foundation, sudo-rs sudoers(5)) [1]. Only users the system trusts may use it at all.

On Ubuntu 26.04 a star appears for each letter you type. Many other systems show nothing while you type, which is normal too. Press Enter, and for this single command you are root, and the folder opens.

Rahim used to tell his class that sudo remembers you for five minutes. On Ubuntu 26.04 it is fifteen. The sudo-rs manual says a user "may then use sudo without a password for a short period of time (15 minutes unless overridden by the timestamp_timeout option)" [1]. Ubuntu's manual for the classic sudo gives 15 as well (Sudo project, manpages.ubuntu.com) [5]. His five minutes may well have been true on another system he worked on, which is exactly why it pays to read the manual of the system in front of you. The same page adds a detail worth knowing. Each terminal gets its own record, so a second window asks for the password again [1].

## sudo Does Not Forget

Here is the part that turns a convenience into a control. Every use of sudo is written down. The sudo-rs manual says it "logs both successful and unsuccessful attempts (as well as errors)" [1], and on our lab machine the journal showed the last one in a single line. Who it was, from which terminal, in which folder, as which user, and the exact command.

```
journalctl _COMM=sudo -n 1
sudo grep -c sudo /var/log/auth.log
```

On Ubuntu the same lines also go to `/var/log/auth.log`, which an ordinary user may not read, so counting them takes sudo. On our lab machine the count stood at 662. When something changed on a server and nobody remembers doing it, this is where an investigator looks first.

## Where Programs Come From

In lesson 1.2, `ncal` was missing. Type `cal` now and the answer is more helpful, because it names the package to install. On Windows you would search the web for an installer and hope the site was honest. Linux does it differently.

1. A repository is a collection of programs that your distribution keeps and checks.
2. Each program comes as a package. Ubuntu and Debian use `.deb` files, while Fedora's package manager handles RPM packages (DNF5 project, github.com) [2].
3. `apt` fetches a package, checks it and puts every file in its place.

The package list for Ubuntu 26.04 confirms the little mystery of the name. The package `ncal` installs both `/usr/bin/cal` and `/usr/bin/ncal` (Canonical, packages.ubuntu.com) [3].

## Update, Then Install

First apt reads the newest lists, then it installs.

```
sudo apt update
sudo apt install ncal
cal
```

`apt update` prints one line per list from the repository. On our machine they named `resolute`, the code name of Ubuntu 26.04, and parts of the archive called main and universe. At the end it says how many packages could be upgraded, and it installs nothing. The apt manual describes `update` as the command that "is used to download package information from all configured sources" (APT team, manpages.ubuntu.com) [4]. It is the shop's catalogue, not the shopping.

`sudo apt install ncal` then fetched one small package from universe, unpacked it and set it up. `cal` answered with the month.

Four apt commands carry you a long way.

| You type | It does |
|---|---|
| `sudo apt update` | fetches the new lists, installs nothing |
| `apt search ncal` | looks for a package by name or word |
| `sudo apt install ncal` | fetches the package and installs it |
| `sudo apt remove ncal` | takes it off again |

## Exercises

Allow fifteen minutes.

1. Type `Date` with a capital D, then `date`. Read both answers.
2. Try `ls /root`, then `sudo ls /root`.
3. Run `sudo apt update` and note how many packages can be upgraded.
4. Install `ncal` and look at this month with `cal`.
5. Run `journalctl _COMM=sudo -n 3` and find your own commands from this exercise.

Do not run commands as root that you do not understand.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You type `sudo apt install ncal`. Whose password does sudo want?
   <details><summary>Answer</summary>Your own. sudo checks the person who asks, and only users it trusts may use it.</details>
2. What does `sudo apt update` install?
   <details><summary>Answer</summary>Nothing. It fetches the new lists. `sudo apt upgrade` installs the new versions.</details>
3. A setting on a server changed overnight and nobody admits to it. Where do you look first?
   <details><summary>Answer</summary>The sudo lines in the journal or in /var/log/auth.log. Each one names the user, the terminal, the folder and the exact command.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Borrow root for one command, never more. In the next lesson we look around our own system.

## References

1. Trifecta Tech Foundation, "sudoers(5)," sudo-rs documentation, https://github.com/trifectatechfoundation/sudo-rs. Accessed 22 December 2026.
2. DNF5 project, "README," https://github.com/rpm-software-management/dnf5. Accessed 21 December 2026.
3. Canonical, "File list of package ncal in resolute of architecture amd64," Ubuntu packages, https://packages.ubuntu.com/resolute/amd64/ncal/filelist. Accessed 21 December 2026.
4. APT team, "apt(8): command-line interface," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man8/apt.8.html. Accessed 22 December 2026.
5. Sudo project, "sudoers(5): default sudo security policy plugin," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/noble/man5/sudoers.5.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
