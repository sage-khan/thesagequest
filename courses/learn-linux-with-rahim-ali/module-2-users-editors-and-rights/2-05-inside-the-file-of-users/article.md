# The Shadow Knows

*An article to go with lesson 2.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim asked his class to print one file and told them they would spend the whole evening on it. That sounded like an exaggeration for a file of a few dozen lines. By the end of the class nobody thought so. The file was `/etc/passwd`, and behind it stands a second file that only root may read.

## One Line per User

```
cat /etc/passwd
```

In lesson 2.1 we met this file from the side of the numbers. Now we read it field by field. Its manual says it "contains one line for each user account, with seven fields delimited by colons" (shadow-utils, passwd(5)) [1]. Rahim called it a table you could open in a spreadsheet, and he was right, since the colons do the work of the columns.

| Field | In student's line |
|---|---|
| 1 name | student |
| 2 password | x, which means look in /etc/shadow |
| 3 user number, UID | 1000; root is always 0 |
| 4 group number, GID | 1000, the user's own group |
| 5 comment | Student |
| 6 home | /home/student |
| 7 shell | /bin/bash |

The comment field has an old name, gecos, and the manual notes that it "is used by various system utilities, such as finger(1)" [1]. Commas split it into parts. The `chfn` command fills them in, and its manual names them, saying it changes a user's "fullname, office room number, office phone number, and home phone number" (shadow-utils, chfn(1)) [2].

## Where the Passwords Went

The format still allows the hash to sit right in the second field, which the manual calls the "optional encrypted password" [1]. That is a problem, because everyone may read `/etc/passwd`. Programs need it to turn user numbers into names, so it cannot be closed. Hence the hashes moved out.

```
ls -l /etc/passwd /etc/shadow
```

On our lab machine `/etc/passwd` was readable by all, and `/etc/shadow` by root and the group shadow only. The shadow manual puts the reason in one line. The file "must not be readable by regular users if password security is to be maintained" (shadow-utils, shadow(5)) [3].

## The Start Tells the Method

A line in `/etc/shadow` begins with the name and then the hash. The first few characters, between dollar signs, name the method used to make it. The crypt manual lists them (Openwall Project, crypt(5)) [4].

| Starts with | Method | What the manual says |
|---|---|---|
| `$y$` | yescrypt | "Recommended for new hashes" |
| `$6$` | sha512crypt | "Acceptable for new hashes" |
| `$1$` | md5crypt | "should not be used for new hashes" |
| `!` or `*` | none | no password login is possible |

On the last row, the shadow manual says that a field "which starts with an exclamation mark means that the password is locked" [3], and that with a string such as ! or * "the user will not be able to use a unix password to log in" [3]. On our lab machine root's field was a single star. That is the `L` we saw for root in lesson 2.1.

Our lab user showed `$6$`. That came from the file that installed the lab, and it is not what a normal Ubuntu gives you. To see the normal case, we made a second user, trainee, set a password with `sudo passwd trainee`, and looked at the start of its line. It began with `$y$`. Which method a new password gets is decided by PAM, the login library, and the line for it in `/etc/pam.d/common-password` ends with the word `yescrypt`. The `pam_unix` manual explains that option plainly. "When a user changes their password next, encrypt it with the yescrypt algorithm" (Linux-PAM, pam_unix(8)) [5].

One detail trips people up. `/etc/login.defs` has a setting called `ENCRYPT_METHOD`, yet on Ubuntu its own manual says it applies to group passwords only, because "the generation of user passwords is done by PAM" (shadow-utils, login.defs(5)) [6].

## Guess, Never Reverse

Rahim told the class that with the shadow file and some skill, you could reverse the hashes. That is not how it works. A hash runs one way only. Nobody turns it back into the password. They guess.

The crypt manual says it without drama. "It is always possible for an attacker with access to the hashed passphrases to guess and check possible cleartext passphrases" [4]. The attacker takes a word, hashes it the same way, and compares. Then the next word, and the next, millions of times. Two defences slow this down. Every hash carries a random salt, so "the hash calculation must be repeated for each account" [4]. The methods are also "deliberately engineered to be slow" [4], so each guess costs time. With a strong password and a slow method like yescrypt, the guessing takes too long to pay off.

His underlying point stands, however. Whoever holds a copy of `/etc/shadow` can start guessing offline, with no lockout and no log. That is why the file is closed, and why a copy of it turning up on some other machine is a serious finding.

## Who Am I

When the prompt does not show your name, as in some minimal shells or on a phone terminal, `whoami` answers. It is a small command, and an investigator types it more often than you would think, because the first question on a strange shell is whose powers you are holding.

## The Skeleton in the Folder

`useradd` makes users, and it takes its defaults from `/etc/default/useradd`. On our machine the shell set there was `/bin/sh`, not bash. The manual confirms the order. Without `-s`, "the system will use the SHELL variable specified in /etc/default/useradd" (shadow-utils, useradd(8)) [7]. A plain `useradd` also makes no home folder, since "if this option is not specified and CREATE_HOME is not enabled, no home directories are created" [7].

With `-m`, it makes the home and copies into it everything in the skeleton folder, `/etc/skel` [7]. On a fresh system that is three hidden files, `.bashrc`, `.profile` and `.bash_logout`. Put a folder there, and every new user gets it.

```
sudo mkdir /etc/skel/Projects
sudo useradd -m -s /bin/bash -c "Rahim Ali" rahim
ls -a /home/rahim
```

Projects is there. Documents, Music and Pictures are not, and they do not come from `/etc/skel`. A helper called `xdg-user-dirs-update` makes them, and its manual says it "is normally run automatically at the start of a user session" (xdg-user-dirs, xdg-user-dirs-update(1)) [8]. They appear at the first desktop login.

## Change and Farewell

`usermod` changes any field afterwards. Rahim liked to keep user numbers in series, for example the three thousands for one kind of user, so that the number alone tells you the kind. `sudo usermod -u 3000 -c "Rahim Ali,Lab 2" rahim` changes field 3 and gives the comment two parts.

`usermod` will refuse in one situation. Its manual says the user must not be "executing any processes when this command is being executed if the user's numerical user ID, the user's name, or the user's home directory is being changed" (shadow-utils, usermod(8)) [9]. A running program holds the old number, and changing it under its feet would leave a mess. A new comment has no such risk.

Last, `userdel -r rahim` removes the user, and with `-r` the manual says "files in the user's home directory will be removed along with the home directory itself and the user's mail spool" (shadow-utils, userdel(8)) [10]. Files the user left elsewhere stay behind, owned by a number with no name. An investigator who meets such files has found the footprint of an account that no longer exists.

## Exercises

Allow twenty minutes.

1. Read your own line in `/etc/passwd` and name its seven fields.
2. Compare `ls -l` of `/etc/passwd` and `/etc/shadow`.
3. Run `sudo grep student /etc/shadow | cut -c1-12`, using your own user name, and name the method.
4. Put a folder into `/etc/skel`, make a user with `useradd -m`, and look inside the new home.
5. Change that user's comment with `usermod -c`, then remove the user with `userdel -r`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. The second field of a line in `/etc/passwd` is x. What does it mean?
   <details><summary>Answer</summary>The hash is in `/etc/shadow`, which regular users cannot read.</details>
2. A shadow line starts with `$1$`. What would you advise?
   <details><summary>Answer</summary>That is md5crypt, far too fast to guess against. Have the user set a new password so it gets yescrypt.</details>
3. Where do Documents and Pictures in a new home come from on Ubuntu?
   <details><summary>Answer</summary>From xdg-user-dirs, at the first desktop login. `/etc/skel` gives the hidden files and anything you put there.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. One line per user, and the secrets kept apart. In the next lesson we look at the shell and the values it carries with it.

## References

1. shadow-utils, "passwd(5): the password file," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man5/passwd.5.html. Accessed 22 December 2026.
2. shadow-utils, "chfn(1): change real user name and information," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
3. shadow-utils, "shadow(5): shadowed password file," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
4. Openwall Project, "crypt(5): storage format for hashed passphrases and available hashing methods," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
5. Linux-PAM, "pam_unix(8): module for traditional password authentication," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
6. shadow-utils, "login.defs(5): shadow password suite configuration," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
7. shadow-utils, "useradd(8): create a new user or update default new user information," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
8. xdg-user-dirs, "xdg-user-dirs-update(1): update XDG user dir configuration," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
9. shadow-utils, "usermod(8): modify a user account," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
10. shadow-utils, "userdel(8): delete a user account and related files," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
