# Seek and You Shall Find

*An article to go with lesson 3.9 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Sooner or later every Linux user loses a file, a config, a log, a download with a name half remembered. My notes from Rahim's class hold his answer in a few lines, `which ls`, `find ~ -iname 'report*'`, `find ~ -type f -empty`, `find . -mtime -2`, `find . -size +5M`, and `locate -i '*.iso'` after installing plocate. They also hold one line without quotes, `find / -name *.zip 2> /dev/null`, which is the most common mistake people make with find. This article goes through all of them, and adds the searches an investigator runs on the first day.

## Where a Command Lives

`which` answers one narrow question, which file would run if you typed this name. It looks only in the folders of `PATH`.

```
which ls lscpu
type -a ls
```

`type -a` knows more, since it also reports aliases, functions and commands built into bash, and every copy it finds. On Ubuntu `ls` shows up as an alias, then as `/usr/bin/ls`, then as `/bin/ls`, which is the same file reached through a link, because `/bin` points to `/usr/bin` on current systems.

## find Walks the Tree

For any other file there is `find`. First the place where it starts, then the tests.

```
find /usr -name lscpu
find /usr/bin/lscpu
```

The first walks every folder below `/usr` and prints each path whose name is `lscpu`. The second has no test at all, so find only checks that one path and prints it back, which is what the lesson's slides showed by mistake.

Started at the root, find reports every folder you are not allowed to open. His notes send those errors to `/dev/null`, as lesson 2.9 taught.

```
find / -name passwd 2>/dev/null
```

## The Star Trap

Here is his line from the notes, in a folder that holds `a.zip` and `b.zip`.

```
find . -name *.zip
```

GNU find answers "paths must precede expression" and even suggests the cause, "possible unquoted pattern after predicate -name". Bash had turned `*.zip` into `a.zip b.zip` before find started, so find received one name too many. In a folder with exactly one zip file it is worse, because there is no error. Bash puts that one name in, and find searches every folder for that name only, silently missing every other zip on the disk. With no zip in the folder at all, bash leaves the star alone and the search happens to work, which is why the mistake survives in so many notes.

```
find . -name '*.zip'
```

With quotes, find gets the star and matches it against every name in every folder below. The same goes for `/var/log/*.log` written as a place. The shell fills in the files of that one folder, and find never looks deeper. On our test machine `find /etc/*.conf | wc -l` counted 19 files and `find /etc -name '*.conf'` counted 101.

## Tests

Each test keeps the files that pass, and several tests in a row must all pass.

```
find ~ -iname 'report*'
find ~ -type f -empty
find . -type d
find /usr/bin -size +5M
find . -mtime -2
find . -mtime +30
```

`-iname` ignores the case of letters, `-type f` keeps files and `-type d` folders, `-empty` keeps empty ones, and `-size +5M` keeps anything bigger than five mebibytes. The times need a closer look. The manual explains that find counts whole periods of 24 hours and that "any fractional part is ignored" (GNU findutils, find(1)) [1]. So `-mtime +30` means at least 31 full days, and a file changed 30 days and 2 hours ago is `-mtime 30`, not `+30`. We tested it with three files dated 40 days, 31 days and 30 days and two hours back, and the third one did not appear. When an hour matters, use `-mmin` with minutes instead.

## Acting on What It Finds

`-exec` runs a command on each file. `{}` stands for the file, and `\;` ends the command.

```
find . -mtime +30 -exec ls -l {} \;
find . -name '*.zip' -exec ls -l {} +
```

The second form, with `+`, puts many names on one command line, so `ls` runs once instead of once per file. The manual compares it to the way xargs builds its command lines [1]. If you do use xargs, pass the names with `-print0` and `-0`, because a name with a space in it breaks a plain pipe into two wrong names.

```
find . -name '*.txt' -print0 | xargs -0 ls -l
```

Rahim's slides deleted old logs with find, and his warning was right. Print the list first, read it, and only then delete. The manual's own warning is blunt, since find reads the line as an expression and "putting -delete first will make find try to delete everything below the starting points you specified" [1].

```
find . -mtime +30 -print
find . -mtime +30 -delete
```

On a real server, logrotate cleans logs on a schedule, and lesson 4.8 sets it up.

## locate, the Fast One

`locate` does not walk the disk at all. On Ubuntu it comes in the plocate package, which "finds all files on the system matching the given pattern" by means of "an index made by updatedb" (plocate, plocate(1)) [2].

```
sudo apt install plocate
locate -i '*.iso'
sudo updatedb
```

The package also installs a systemd timer that rebuilds the index once a day. So locate is fast but only as fresh as its index, and a file made an hour ago is missing until `updatedb` runs again. It also shows only what you could open yourself, since plocate shows "all files visible to the calling user" and none that are not [2].

## Searching Like an Investigator

The same tool is the first thing many of us reach for on a machine we do not trust. Three searches matter on the first day.

```
sudo find / -xdev -mmin -60 -type f 2>/dev/null
sudo find / -xdev -newer /etc/hostname -type f 2>/dev/null
sudo find / -xdev -perm -4000 -type f 2>/dev/null
```

The first lists the files changed in the last hour. `-xdev` keeps find on one file system, so it does not wander into `/proc` or a mounted backup disk. The second uses a reference file instead of a number, and keeps files changed after that file was. Pick a file whose time you trust, for instance one you know was last touched at installation. The third lists programs with the setuid bit, which lesson 2.10 explained. A setuid program runs with its owner's rights, often root's, so a new one in an odd folder is worth a close look. Compare the list with that of a clean machine of the same version.

One caution goes with all three. A careful intruder can set a file's times back with `touch`, which lesson 10.8 does on purpose. find tells you what the file system says, and an investigation checks that against logs and other sources.

## Exercises

Allow twenty-five minutes. Work in a folder of your own, for instance `~/finds`.

1. Find every file named `passwd` on the disk, without the error messages, and explain what each one is.
2. Count the `.conf` files below `/etc`, once with `find /etc/*.conf` and once with `find /etc -name '*.conf'`, and explain the difference.
3. Make `a.zip` and `b.zip` in one folder and `c.zip` in a folder below it. Run `find . -name *.zip` there, then in a folder with only one zip, then with quotes, and explain the three results.
4. Make three files dated 40 days, 31 days and 30 days and 2 hours back with `touch -d`, and find out which of them `-mtime +30` keeps.
5. List the programs in `/usr/bin` bigger than 5 MB with their sizes, using `-exec ls -lh {} +`.
6. Install plocate, make a new file, and show that `locate` cannot find it until you run `sudo updatedb`.
7. List the setuid programs on your machine, and look up two of them to say why they need the bit.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Your folder holds `a.zip` and `b.zip`. What does `find . -name *.zip` do?
   <details><summary>Answer</summary>It fails with "paths must precede expression", because bash turned *.zip into a.zip b.zip. Quote the pattern.</details>
2. A file was changed 30 days and 5 hours ago. Does `find . -mtime +30` list it?
   <details><summary>Answer</summary>No. find ignores the fractional part, so this file counts as 30 days old, and +30 means more than 30.</details>
3. You made a file a minute ago and `locate` does not find it. Why?
   <details><summary>Answer</summary>locate searches an index, which updatedb rebuilds about once a day. Run sudo updatedb, or use find.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The place first, the pattern in quotes, and delete last. In the next lesson we put the whole of Module 3 to work on real data.

## References

1. GNU findutils, "find(1): search for files in a directory hierarchy," sections TESTS (-atime, -mtime, -perm, -newer) and ACTIONS (-delete, -exec), Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
2. plocate, "plocate(1): find files by name, quickly," Linux manual page, plocate 1.1.19 as packaged for Ubuntu 24.04, with its plocate-updatedb.timer. Accessed 31 December 2026.

*Dedicated to my late mentor Rahim Ali.*
