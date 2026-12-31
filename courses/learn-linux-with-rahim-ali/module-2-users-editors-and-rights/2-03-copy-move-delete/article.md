# Gone, but Not Without a Trace

*An article to go with lesson 2.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Four commands carry most of the daily traffic in a Linux terminal. You make a folder, you copy, you move, you delete. Rahim taught all four in one sitting, and he used his own name for every example, so the folder was called Rahim and the file rahim.txt. We kept both. The fifth thing he taught that evening was fear of the last command, and that one we kept too.

## A Home for Rahim

```
mkdir Rahim
touch rahim.txt
ls
```

`mkdir` makes a directory. `touch` makes an empty file when the name does not exist yet. Now copy the file. `cp`, the file, then the new name.

```
cp rahim.txt copy.txt
```

## Copy That

A folder is a different matter. Give `cp` a folder on its own and it refuses, with a message that it is omitting the directory. It wants `-r`, which its manual describes in four words, "copy directories recursively" (GNU coreutils, cp(1)) [1].

```
touch Rahim/notes.txt
cp -r Rahim Backup
ls Backup
```

The copy called Backup holds the same notes.txt. Recursive simply means that `cp` walks into every folder inside the folder and copies that too, all the way down.

## Move It, Move It

`mv` moves. Give it a file and a folder, and the file goes into the folder.

```
mv rahim.txt Documents/
```

Give it a second name that is not a folder, and the file moves to that name. Its manual puts both jobs in one line, "Rename SOURCE to DEST, or move SOURCE(s) to DIRECTORY" (GNU coreutils, mv(1)) [2]. So `mv copy.txt notes.txt` is how you rename in the terminal.

Rahim's class was told that Linux has no rename command. On a fresh Ubuntu 26.04 that is closer to the truth than you might expect. Two exist, and neither comes with the system. The package rename sits in the universe part of the archive (Ubuntu package archive, rename) [3], and a smaller one called `rename.ul` ships in util-linux-extra (Ubuntu package archive, util-linux-extra) [4], the same package that gave us `lslogins` in lesson 2.1. Its manual says it will "rename the specified files by replacing the first occurrence of expression in their name by replacement" (util-linux, rename(1)) [5]. That is for a hundred names at once. For one file, `mv` is what you will type every day.

## No Recycle Bin

```
rm notes.txt
rm -r Backup
```

`rm` removes a file. With `-r` it will "remove directories and their contents recursively" (GNU coreutils, rm(1)) [6]. It does not ask, and there is no recycle bin to fish things out of. What it removes is gone from the folder.

Rahim's warning was strict. Never run `rm -r` with sudo unless you are sure of every letter. One wrong folder name, and you may be installing Linux again.

If you want a question before each file, add `-i`, which the manual describes as "prompt before every removal" [6]. `rm` asks on its own in one case only. If a file is write-protected, you sit at a terminal and you did not give `-f`, it checks with you first [6]. Do not count on that. Count on `-i`.

## Star Dot Star

One more line from his notes. `rm *.*`, he wrote, removes everything in the folder. Let us test it with three files.

```
touch a.txt b.log README
rm -i *.*
```

It asks about a.txt and b.log. README is still there afterwards. The star belongs to the shell, which turns the pattern into a list of names before `rm` ever sees it, and `*.*` only matches names with a dot inside them.

Hidden files escape as well. The bash manual says that a dot "at the start of a name or immediately following a slash must be matched explicitly, unless the shell option dotglob is set" (GNU Bash, bash(1)) [7].

| Name | Removed by `rm *.*`? |
|---|---|
| a.txt, b.log | yes, the name has a dot |
| README | no, there is no dot in the name |
| .bashrc | no, a leading dot must be matched explicitly |

So the pattern removes less than his notes promised. That is the comforting half. The worrying half is that `rm *` removes README too, and still leaves the hidden files, which is exactly where many settings live.

## The Clock Remembers

Copying has a side you cannot see in the file manager. Every file carries times, and `stat notes.txt` shows them. A plain `cp` makes a new file, so the copy gets new times.

`cp -a` is "same as -dR --preserve=all" [1], and the list of attributes it keeps includes "'timestamps' for file timestamps" along with mode and ownership (GNU coreutils, cp(1), Ubuntu 26.04) [8]. That is why investigators copy with `-a`. Their timeline is built from those times.

One time cannot be carried over. The inode manual describes the change time, ctime, as the moment that "is changed by writing or by setting inode information (i.e., owner, group, link count, mode, etc.)" (Linux man-pages, inode(7)) [9]. The system sets it, and you cannot pick it. A copy made with `cp -a` keeps its old modification time, yet its change time is the minute you made the copy.

The same rule catches a common trick. `touch -d` sets a file's modification time to any date you like (GNU coreutils, touch(1)) [10]. Someone who wants a dropped file to look old can make it say 2019. Writing that date is itself a change to the file's information, so ctime jumps to now. A file whose modification time is years older than its change time deserves a closer look.

Deleting leaves traces as well. The `rm` manual is honest about it. "If you use rm to remove a file, it might be possible to recover some of its contents, given sufficient expertise and/or time" [6]. For you, that means `rm` is no way to destroy a secret. For an investigator, it means a deleted file is not always a lost one. We return to that in Part 10.

## Exercises

Allow fifteen minutes.

1. Make a folder called practice and go into it with `cd`.
2. Make a file with `touch`, copy it, and rename the copy with `mv`.
3. Copy the whole practice folder with `cp -r` and look inside the copy.
4. Make a.txt, b.log and README, run `rm -i *.*`, and note which ones it asks about.
5. Copy one file with `cp` and another with `cp -a`, then compare both with `stat`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. How do you rename notes.txt to plan.txt?
   <details><summary>Answer</summary>`mv notes.txt plan.txt`. Moving a file to a new name is a rename.</details>
2. A folder holds a.txt, README and .bashrc. What does `rm *.*` remove?
   <details><summary>Answer</summary>Only a.txt. README has no dot, and names that start with a dot are skipped.</details>
3. A file's modification time says 2019, and its change time says this morning. What could have happened?
   <details><summary>Answer</summary>Its information was changed this morning, perhaps by `touch -d`, a `chmod`, or a copy with `cp -a`. Find out which.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Copy freely. Delete carefully, with `-i` when you are tired. In the next lesson we ask Linux itself for help.

## References

1. GNU coreutils, "cp(1): copy files and directories," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. GNU coreutils, "mv(1): move (rename) files," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
3. Canonical, "Details of package rename in resolute," Ubuntu package archive, https://packages.ubuntu.com/resolute/rename. Accessed 28 December 2026.
4. Canonical, "File list of package util-linux-extra in resolute," Ubuntu package archive, https://packages.ubuntu.com/resolute/amd64/util-linux-extra/filelist. Accessed 28 December 2026.
5. util-linux, "rename(1): rename files," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
6. GNU coreutils, "rm(1): remove files or directories," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
7. GNU Bash, "bash(1): GNU Bourne-Again SHell," section Pattern Matching, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
8. GNU coreutils, "cp(1): copy files and directories," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man1/cp.1.html. Accessed 22 December 2026.
9. Linux man-pages project, "inode(7): file inode information," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man7/inode.7.html. Accessed 22 December 2026.
10. "touch(1): change file timestamps," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man1/touch.1.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
