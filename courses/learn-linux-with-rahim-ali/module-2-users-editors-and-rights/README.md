# Module 2. Day two: users, editors and rights

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions | Rahim on film |
|---|---|---|---|---|
| [2.1](2-01-system-users/) | System users and passwords: `lslogins`, user id ranges | 5 | 2 | 7.9 min |
| [2.2](2-02-nano-and-vi/) | Text editors: nano, then enough vi to get out | 4 | 2 | 20.5 min |
| [2.3](2-03-copy-move-delete/) | Copy, move and delete | 4 | 2 | 6.2 min |
| [2.4](2-04-help-and-kinds-of-commands/) | Help, man pages and kinds of commands: `type`, `which`, `whatis`, `info` | 4 | 2 | 5.9 min |
| [2.5](2-05-inside-the-file-of-users/) | Inside the file of users: `/etc/passwd`, `/etc/shadow`, `/etc/skel`, `useradd` defaults | 5 | 2 | 14.6 min |
| [2.6](2-06-shell-and-environment/) | The shell and its environment: `$SHELL`, `PATH`, capitals by habit | 4 | 2 | 4.9 min |
| [2.7](2-07-groups-and-ownership/) | Groups and ownership: `groupadd`, `usermod -aG`, `chown` | 4 | 2 | 8.4 min |
| [2.8](2-08-permissions/) | Permissions in letters and numbers | 4 | 2 | 10.5 min |
| [2.9](2-09-redirection/) | Redirection: `>`, `>>`, `2>`, `&>` (from his history) | 4 | 2 | with 2.8 |
| [2.10](2-10-special-rights-and-acls/) | Special bits and access lists: setuid, sticky, `setfacl` (from his history) | 4 | 2 |  |

## What you practise

**[2.1](2-01-system-users/) System users and passwords: `lslogins`, user id ranges**

1. Type ls and press Tab twice.
2. Install util-linux-extra and run lslogins. Which users can log in?
3. Run id. Which groups are you in?
4. Find your own line in /etc/passwd.
5. Look at ls -l /dev and find one b and one c.

**[2.2](2-02-nano-and-vi/) Text editors: nano, then enough vi to get out**

1. Write two lines into a new file with nano and save it.
2. Open the same file with vi and add a word at the start of the first line.
3. Leave vi without saving with :q!, and check with cat that nothing changed.
4. Do it again, and this time save with :wq.

**[2.3](2-03-copy-move-delete/) Copy, move and delete**

1. Make a folder called practice and go into it.
2. Make a file with touch, copy it, and rename the copy with mv.
3. Copy the whole folder with cp -r and look inside the copy.
4. Make a.txt, b.log and README, run rm -i *.* and see which ones it asks about.

**[2.4](2-04-help-and-kinds-of-commands/) Help, man pages and kinds of commands: `type`, `which`, `whatis`, `info`**

1. Run type on cd, ls, echo and if.
2. Run which on ls and on cd. Why does cd give nothing?
3. Run whatis on three commands you know.
4. Read help cd, then open info ls and leave it with q.

**[2.5](2-05-inside-the-file-of-users/) Inside the file of users: `/etc/passwd`, `/etc/shadow`, `/etc/skel`, `useradd` defaults**

1. Read your own line in /etc/passwd and name its seven fields.
2. Compare ls -l of /etc/passwd and /etc/shadow.
3. Run whoami.
4. Put a folder into /etc/skel, make a user with useradd -m, and look inside the new home.
5. Change that user's comment with usermod -c, then remove the user with userdel -r.

**[2.6](2-06-shell-and-environment/) The shell and its environment: `$SHELL`, `PATH`, capitals by habit**

1. Print your name with echo.
2. Print $SHELL, $HOME and $USER.
3. Print $shell in small letters. What comes back?
4. Make your own variable with name=..., then print it inside a sentence.

**[2.7](2-07-groups-and-ownership/) Groups and ownership: `groupadd`, `usermod -aG`, `chown`**

1. Make a group with groupadd and find it with tail -n 1 /etc/group.
2. Make a user and add them with usermod -aG. Check with id.
3. Make a folder with a file in it and look at both with ls -l.
4. Give the folder to the new user and group with chown, then with chown -R.

**[2.8](2-08-permissions/) Permissions in letters and numbers**

1. Make hello.sh, try to run it, and read the error.
2. chmod u+x and run it again.
3. Try chmod 300 and chmod 000. What happens?
4. Put it back with chmod 755 and read ls -l.

**[2.9](2-09-redirection/) Redirection: `>`, `>>`, `2>`, `&>` (from his history)**

1. Save dpkg -l into a file and count its lines with wc -l <.
2. Write two lines into notes.txt with > and >>, then overwrite it with >.
3. Run a command that does not exist with >, then with 2>, then with &>. Look at each file.
4. Find which of your tries made a file with a strange name.

**[2.10](2-10-special-rights-and-acls/) Special bits and access lists: setuid, sticky, `setfacl` (from his history)**

1. Find the s in ls -l /usr/bin/passwd and the t in ls -ld /tmp.
2. Make a folder, close it with chmod 700, and try to list it as nobody with sudo -u nobody.
3. Open it for nobody alone with setfacl -m, and read it back with getfacl.
4. Remove the entry with setfacl -x.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [Help beyond the manual pages](reading/help-beyond-the-manual.md), lesson 2.4

**Exercises**

- [Building and clearing a tree of folders](exercises/building-and-clearing.md), lesson 2.3
- [Picking files by pattern](exercises/wildcards.md), lesson 2.3

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
