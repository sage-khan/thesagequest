# There and Back Again

*An article to go with lesson 1.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

When you move to a new city, the first thing you need is a map. This lesson draws the map of a Linux system, and then walks through it twice, once with the mouse and once with the keyboard. The lesson insists on both walks, because the moment you see that they are the same walk, the terminal stops being frightening.

## One Slash to Start With

Everything in Linux starts with one forward slash. Windows gives each drive its own letter, C: and D: and so on. Linux has one single tree, and every drive you connect becomes a branch of it. The slash at the top is called the root, and all other folders hang below it.

Here are the branches you will visit most, with the description that the `hier` manual gives where it has one (Linux man-pages, hier(7)) [1].

| Folder | What lives there |
|---|---|
| `/home` | one folder per user; the manual says home directories "are usually beneath this directory" |
| `/etc` | settings, "configuration files which are local to the machine", nearly all plain text |
| `/var` | "files which may change in size, such as spool and log files" |
| `/dev` | "special or device files, which refer to physical devices" |
| `/usr/bin` | "the primary directory for executable programs" |
| `/tmp` | "temporary files which may be deleted with no notice" |

The strange one is `/dev`. Your disk, your keyboard and your terminal appear there as if they were files. In lesson 1.1 you met one of them already, `/dev/pts/0`.

## A Convention Is a Promise

Rahim made a point here that stuck with me. These names are conventions. If you put your settings somewhere else, the computer will not crash. But ten other people work on the same machine, and they will look for the settings in `/etc`. A convention is valuable exactly because everyone follows it.

## Where Am I, and What Is Here?

Open the file manager on the left of your screen and a terminal on the right. Both look at the same disk.

```
pwd
ls
```

`pwd` answers `/home/student`. Read it from the left. Start at the root, go into home, then into student. The file manager shows the same place and simply calls it Home. `ls` lists what is there, and the two sides agree, the same six folders once as pictures and once as words.

Now walk in. With the mouse you double-click on shop. In the terminal you type `cd shop`, change directory. The prompt changes to tell you where you stand, and the little wave in it, `~`, is the short sign for your home folder. `ls -l` adds a line of detail per entry, and the first letter of each line tells you its kind. A `d` means directory, a dash an ordinary file.

To prove it is one place, make a folder in the terminal and watch the window.

```
mkdir returns
```

It appears on the left without your touching the mouse.

## Hidden Is Not Secret

Some files do not show themselves. A name that begins with a dot is left out of the list. The `ls` manual describes the option `-a` as "do not ignore entries starting with ." (GNU coreutils, ls(1)) [2], and with it our shop folder showed a file called `.old-prices`. The file manager shows it too once you ask it to show hidden files.

Hidden does not mean protected. Anybody who may read the folder may read that file. The dot only keeps the list tidy, and an attacker who hides a tool behind a dot is counting on nobody typing `-a`.

## Four Short Names

`ls -a` also showed two odd entries, one dot and two dots. That gives four short names worth knowing by heart.

| You type | It means |
|---|---|
| `/` | the root of the tree |
| `~` | your home folder |
| `.` | the folder you are in now |
| `..` | the folder above this one |

With those, moving is quick. `cd orders/2026` goes down two levels at once, with a slash between the names. `cd ../..` climbs two levels. And `cd` on its own brings you home from anywhere, because the bash manual says that if no folder is given, "the value of the HOME shell variable is used" (GNU Project, bash(1)) [3]. When you are lost, remember that one. Bilbo needed a whole book to get there and back again. You need two letters.

## Three Doors Left Open

Three folders in the tree are open to every account on the machine.

```
ls -ld /tmp /var/tmp /dev/shm
```

The rights end in `rwxrwxrwt`, which means anyone may write there. The final `t` is the restricted deletion flag, which the `chmod` manual says "prevents unprivileged users from removing or renaming a file in the directory unless they own the file or the directory", and it is "commonly found on world-writable directories like /tmp" (GNU coreutils, chmod(1)) [4]. So you may write there, and you may not delete your neighbour's files.

Write access for everyone is also why intruders like these folders. A tool dropped there needs no special rights. That is why an investigator lists all three early, hidden names included. `/dev/shm` deserves extra attention. Its manual says shared memory objects live "in a (tmpfs(5)) virtual filesystem, normally mounted under /dev/shm" (Linux man-pages, shm_overview(7)) [5]. It is held in memory, so whatever sits there is gone after a restart, which makes it one more thing to collect before anyone switches the machine off.

## Exercises

Allow ten minutes. The lesson's setup gives you a folder called shop with orders, stock and staff inside it.

1. Go to your home folder.
2. Go into shop, then orders, then 2025, with one single command.
3. Print the path of the place where you are now.
4. Go up two levels and list what is there, hidden files too.
5. Run `ls -ld /tmp /var/tmp /dev/shm` and find the `t` at the end of each line.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You are in `/home/student/shop`. Where does `cd ..` take you?
   <details><summary>Answer</summary>To /home/student, one step up.</details>
2. Which command also shows files whose name starts with a dot?
   <details><summary>Answer</summary>`ls -a`. A hidden file is only out of the way. It is not protected.</details>
3. Why does an investigator look in `/dev/shm` before the machine is restarted?
   <details><summary>Answer</summary>It is a file system in memory, open to every account, so anything an intruder left there disappears at the next restart.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The folder in the window and the folder in the terminal are the same folder. That ends Part 1, and Part 2 begins with the other users who share your machine.

## References

1. Linux man-pages project, "hier(7): description of the filesystem hierarchy," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man7/hier.7.html. Accessed 22 December 2026.
2. GNU coreutils, "ls(1): list directory contents," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
3. GNU Project, "bash(1): GNU Bourne-Again SHell," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man1/bash.1.html. Accessed 22 December 2026.
4. GNU coreutils, "chmod(1): change file mode bits," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
5. Linux man-pages project, "shm_overview(7): overview of POSIX shared memory," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man7/shm_overview.7.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
