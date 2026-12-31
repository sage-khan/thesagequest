# 2.5 Inside the file of users

*Seven fields, a hidden twin, and a folder that every new user copies*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
sudo userdel -r trainee 2>/dev/null; cd
```

## One line per user

Rahim asked the class to print one file with cat, and said we would spend the evening on it. slash etc slash passwd.

![Two lines of /etc/passwd, for root and the lab's own user.](images/users3-01-passwd.png)

*Two lines of /etc/passwd, for root and the lab's own user.*

One line per user, the fields separated by colons. He called it a table you could open in a spreadsheet.

**Seven fields, separated by colons**

| Field | In student's line |
|---|---|
| 1 name | student |
| 2 password | x, meaning: look in /etc/shadow |
| 3 user number, UID | 1000. root is always 0 |
| 4 group number, GID | 1000, the user's own group |
| 5 comment | Student. Commas split it into name, room, phone |
| 6 home | /home/student |
| 7 shell | /bin/bash |

The name, then the letter x, the user number, the group number, a comment, the home folder and the shell. root is always number zero.

## Where the passwords went

In old Unix systems the password hash stood in the second field. Everyone may read this file, so the hashes moved.

![Everyone may read /etc/passwd. /etc/shadow is open to root and the shadow group only.](images/users3-02-perms.png)

*Everyone may read /etc/passwd. /etc/shadow is open to root and the shadow group only.*

Into slash etc slash shadow, which only root and the shadow group can read. Here is the start of the line for this lab's user. The six between dollar signs means SHA five twelve. That came from the file that installed this lab.

![The start of a hash. $6$ is SHA-512, set by the lab's install file.](images/users3-03-hash.png)

*The start of a hash. $6$ is SHA-512, set by the lab's install file.*

A password set the normal way today looks different. Let us make a new user, trainee, and give that user a password with the command passwd. The typing stays invisible, and then we look at the start of its line in the shadow file.

```bash
sudo useradd -m -s /bin/bash trainee
sudo passwd trainee
sudo grep trainee /etc/shadow | cut -c1-12
```

Dollar y dollar means yescrypt, the method Ubuntu uses today.

**The start tells the method**

| Starts with | Method |
|---|---|
| $y$ | yescrypt, what Ubuntu uses today |
| $6$ | SHA-512, older but still found |
| $1$ | MD5, weak, should not be found any more |
| * or ! | no password login, the account is locked |

He said that with the shadow file and some skill, you could reverse the hashes. That is not how it works. Nobody reverses a hash. They guess.

> **A hash is not reversed. It is guessed**  
> An attacker hashes word after word and compares. That is why /etc/shadow is closed, and why slow methods like yescrypt exist.

## Who am I

When the prompt does not show your name, as in some forensic shells or on a phone, one command tells you.

```bash
whoami
```

## How a new user is made

The command useradd takes its defaults from slash etc slash default slash useradd. On Ubuntu, the shell there is sh, not bash.

![Among the defaults of useradd, the shell is /bin/sh.](images/users3-06-defaults.png)

*Among the defaults of useradd, the shell is /bin/sh.*

So a plain useradd gives a user with sh, and no home folder at all.

![No name in the comment, the shell is sh. And without -m, no home folder at all.](images/users3-07-plain.png)

*No name in the comment, the shell is sh. And without -m, no home folder at all.*

With minus m it makes a home, and copies into it everything in slash etc slash skel. On a fresh system that is three hidden files.

![/etc/skel holds three hidden files, nothing else.](images/users3-05-skel.png)

*/etc/skel holds three hidden files, nothing else.*

Put a folder there, and every new user gets it. Here we added Projects, then made the user rahim, with his name in the comment.

![useradd -m with a comment puts Rahim Ali in field 5. The new home got everything in /etc/skel, the Projects folder too.](images/users3-08-useradd.png)

*useradd -m with a comment puts Rahim Ali in field 5. The new home got everything in /etc/skel, the Projects folder too.*

Projects is in his home. Documents, Music and Pictures do not come from here. The desktop makes them at the first login.

## Changing and removing

To change any field later, use usermod. Rahim liked to keep numbers in series, for example the three thousands for one kind of user, so that the number tells you the kind.

![usermod changed field 3 to 3000 and field 5 to two parts.](images/users3-09-usermod.png)

*usermod changed field 3 to 3000 and field 5 to two parts.*

The comment now has two parts, split by a comma. usermod refuses to change the name, the number or the home folder while that user still runs a program. userdel -r removes the user and the home folder.

![userdel -r takes the home folder too. The warning only says there was no mail, and the 0 says no line for rahim is left.](images/users3-10-userdel.png)

*userdel -r takes the home folder too. The warning only says there was no mail, and the 0 says no line for rahim is left.*

One line per user, and the secrets kept apart. Next, the shell and its environment.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Read your own line in /etc/passwd and name its seven fields.
2. Compare ls -l of /etc/passwd and /etc/shadow.
3. Run whoami.
4. Put a folder into /etc/skel, make a user with useradd -m, and look inside the new home.
5. Change that user's comment with usermod -c, then remove the user with userdel -r.

## Check yourself

1. The second field of a line in /etc/passwd is x. What does it mean?

   - no password
   - the password is x
   - the hash is in /etc/shadow
   - the account is locked

   <details><summary>Answer</summary>the hash is in /etc/shadow. Once, the hash stood there. Now it lives in /etc/shadow, which only root reads.</details>

2. Where do Documents and Pictures in a new home come from on Ubuntu?

   - /etc/skel
   - useradd -m
   - xdg-user-dirs, at the first desktop login
   - /etc/default/useradd

   <details><summary>Answer</summary>xdg-user-dirs, at the first desktop login. /etc/skel gives the hidden files and anything you add.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man passwd (5), man shadow (5), man login.defs, man crypt (5), man useradd, man usermod, man userdel, man xdg-user-dirs-update

---

Previous: [2.4 Help, man pages and kinds of commands](../../module-2-users-editors-and-rights/2-04-help-and-kinds-of-commands/) · Next: [2.6 The shell and its environment](../../module-2-users-editors-and-rights/2-06-shell-and-environment/)
