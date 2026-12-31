# Many Small Tools, One Long Pipe

*An article to go with lesson 3.6 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

One idea from Rahim's class runs through this lesson, that in Linux almost everything is a text file. Users, groups, settings and logs all sit in plain lines you can read. If the system is text, then the small programs that read text are tools for the whole system, and four of them joined in a row answer questions that would take an afternoon in a spreadsheet.

This lesson had no live chapter, so it is built from his notes and from the exercises in his manual on text processing. His exercises ran on data sets from course material we cannot share, so every example here runs on `/etc/passwd`, which every Linux machine has, and on a small log file we write ourselves.

## The Pipe

A pipe, the `|` sign, takes what the command on its left prints and hands it to the command on its right as input. Neither program knows the other exists. The bash manual describes a pipeline as commands in which "the output of each command in the pipeline is connected via a pipe to the input of the next command" (GNU Bash, bash(1)) [1].

```
cat -n /etc/passwd | head -4
cut -d: -f1 /etc/passwd | head -4
```

Each line of `/etc/passwd` is one account, split by colons into seven fields, namely the name, a password mark, the user number, the group number, a comment, the home folder and the shell. `cut -d: -f1` keeps the first field of every line, and `head -4` lets only four lines through. Swap `-f1` for `-f7` and you get the shells instead.

## Searching with grep

His notes spell the name out, and the GNU manual tells the same story. The old Unix editor `ed` printed every matching line with the command `g/re/p`, short for "global/regular expression/print" (GNU grep manual, Usage) [2]. grep does only that one job, on whole files.

```
grep student /etc/passwd
grep -c nologin /etc/passwd
grep -v nologin /etc/passwd
```

The first prints the lines that hold `student`, the second only counts them, and `-v` turns the test round, so the third prints the lines without `nologin`. Two more options earn their place early. `-i` ignores the difference between small and capital letters, and `-w` keeps only whole words. The manual's test for a word is that the match must sit at the start of the line or after a character that is not a letter, digit or underscore, and the same at its end [3].

```
echo "the cat sat on the catalogue" | grep -o cat | wc -l
echo "the cat sat on the catalogue" | grep -ow cat | wc -l
```

Two hits without `-w`, because `catalogue` begins with `cat`, and one with it.

## The Two Traps in His Notes

In class he searched a long listing for a script called `Shell script` and got an error back.

```
ls | grep Shell script
```

grep answered that there is no file called `script`. The shell had split the line at the space before grep ever saw it, so grep took `Shell` as the pattern and `script` as the name of a file to read. Quotes keep the two words together, as `grep 'Shell script'`.

The second trap is quieter, because it gives no error. His notes look for zip files with `grep .zip`, and in a folder holding `report.zip` and `notes-zip.txt` both names come back. In a pattern, a dot stands for any one character, so the hyphen in `notes-zip` matched it. The safe form escapes the dot and ties it to the end of the line.

```
ls | grep '\.zip$'
```

These signs make up a regular expression. A caret ties the pattern to the start of a line and a dollar sign to its end, a dot is any character, `\.` is a real dot, `[0-9]` is one digit, and a star repeats what stands before it any number of times, none included. Put the pattern in single quotes every time, so that the shell leaves every one of these signs alone for grep.

```
grep '^s' /etc/passwd | cut -d: -f1
grep -c 'sh$' /etc/passwd
```

## Sort Before You Count

Which shells does the machine use, and how often? The obvious pipe gives a strange answer.

```
cut -d: -f7 /etc/passwd | uniq -c
```

`/usr/sbin/nologin` appears several times, each with its own count. The uniq manual explains it in its first line, since uniq is meant to "filter adjacent matching lines" [4]. Adjacent is the word that matters. Lines that are the same but not neighbours stay apart, so sort has to bring them together first.

```
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -rn
```

`sort` gathers the same shells side by side, `uniq -c` counts each run, and `sort -rn` puts the largest number on top, `-n` comparing as numbers and `-r` reversing the order [5]. Without `-n`, sort compares text, and the text 100 comes before 9.

```
printf '10\n9\n100\n' | sort
printf '10\n9\n100\n' | sort -n
```

sort can also order whole lines by one field. `-t:` sets the colon as the separator and `-k3,3n` sorts on the third field alone, as a number. The lesson wrote `-k3 -n`, which works here because the number comes first in what is left of the line, but `-k3,3n` says exactly which field you mean.

```
sort -t: -k3,3n /etc/passwd | tail -2
```

## Changing Text on Its Way Through

`tr` swaps characters one for one, and `-d` deletes them. His manual's exercise made names capital.

```
echo "learn linux with rahim" | tr a-z A-Z
head -1 /etc/passwd | tr : ' '
```

`sed` edits a stream of lines. `s/old/new/` replaces the first match on each line, and a `g` at the end replaces every match.

```
head -1 /etc/passwd | sed 's/root/ROOT/'
head -1 /etc/passwd | sed 's/root/ROOT/g'
```

The file itself does not change, since sed printed an edited copy. It writes into the file only with `-i`, and the manual adds that it "makes backup if SUFFIX supplied" [6]. Try that on a copy, never on `/etc/passwd`.

```
cp /etc/hostname h.txt
sed -i.bak 's/^/host=/' h.txt
cat h.txt h.txt.bak
```

`awk` splits every line into fields and can test them before it prints. On a fresh Ubuntu the `awk` command is mawk, which the package system marks as required, so it is always there [7].

```
awk -F: '$3 >= 1000 {print $1, $3}' /etc/passwd
awk -F: '$7 ~ /bash/ {n++} END {print n, "accounts use bash"}' /etc/passwd
```

The first prints every account with a number of 1000 or more, which on Ubuntu are the people. The second counts the lines whose seventh field holds `bash`, and prints the count once, at the end.

## Reading an Attack Out of a Log

This is where the small tools stop being an exercise. Save these lines as `auth.log`. They have the shape of the lines the SSH server writes on Ubuntu, with documentation addresses in place of real ones.

```
Dec 22 10:01:02 lab sshd[1201]: Failed password for root from 203.0.113.7 port 51234 ssh2
Dec 22 10:01:04 lab sshd[1201]: Failed password for root from 203.0.113.7 port 51236 ssh2
Dec 22 10:01:07 lab sshd[1203]: Failed password for invalid user admin from 203.0.113.7 port 51240 ssh2
Dec 22 10:02:11 lab sshd[1210]: Failed password for student from 198.51.100.23 port 40022 ssh2
Dec 22 10:02:30 lab sshd[1212]: Accepted password for student from 198.51.100.23 port 40030 ssh2
Dec 22 10:03:01 lab sshd[1220]: Failed password for invalid user oracle from 192.0.2.44 port 60001 ssh2
Dec 22 10:03:02 lab sshd[1220]: Failed password for invalid user oracle from 192.0.2.44 port 60003 ssh2
```

```
grep 'Failed password' auth.log | grep -oE 'from [0-9.]+' | sort | uniq -c | sort -rn
```

On our machine it printed three failures from 203.0.113.7, two from 192.0.2.44 and one from 198.51.100.23. `-o` prints only the part that matched, and `-E` allows the `+`, which means one or more. On a real server facing the internet, the top line often shows hundreds of tries from one address, which is someone guessing passwords. The line with `Accepted` matters more than all of them. One failure and then a success from the same address may be a user who mistyped, or a guess that worked, and only the person behind the account can tell you which.

A real machine keeps these lines in `/var/log/auth.log`, readable with sudo, and the journal holds them too, as `journalctl -u ssh` shows.

## Exercises

Allow thirty minutes. Work in a folder of your own, for instance `~/text`.

1. Count the accounts on your machine whose shell is `nologin`, then list the others by name only.
2. Count how many accounts use each shell, largest number first, and say why `uniq -c` alone gave the wrong answer.
3. Make `report.zip`, `notes-zip.txt` and `Shell script.txt` with `touch`, then find the real zip files with grep, and the file with a space in its name.
4. Print the account with the highest user number, using `sort` on the third field and `tail`.
5. Print the user names in capitals, one per line, using `cut` and `tr`.
6. Save the `auth.log` above, count the failed logins per address, and list the user names that were tried, with how often each was tried.
7. Copy `/etc/hostname` to a file of your own, put `host=` in front of its line with `sed -i.bak`, and show both files.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A folder holds `report.zip` and `notes-zip.txt`. What does `ls | grep .zip` print?
   <details><summary>Answer</summary>Both names. The dot means any one character, so the hyphen in notes-zip matches. Use '\.zip$'.</details>
2. Why does `cut -d: -f7 /etc/passwd | uniq -c` list one shell several times?
   <details><summary>Answer</summary>uniq merges only neighbouring lines. Sort first, as sort | uniq -c.</details>
3. After `sed 's/bash/zsh/' /etc/passwd`, which shell does root have in the file?
   <details><summary>Answer</summary>Still bash. sed printed a changed copy; only -i writes into the file.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Pick, sort, count, then change. In the next lesson we join whole commands, one after another or in the background.

## References

1. GNU Bash, "bash(1): GNU Bourne-Again SHell," section Pipelines, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
2. GNU grep manual, section Usage, question 16, "What do grep, -E, and -F stand for?", as installed with Ubuntu (`info grep`). Accessed 31 December 2026.
3. GNU grep, "grep(1): print lines that match patterns," option -w, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
4. GNU coreutils, "uniq(1): report or omit repeated lines," Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
5. GNU coreutils, "sort(1): sort lines of text files," Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
6. GNU sed, "sed(1): stream editor for filtering and transforming text," option -i, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
7. Ubuntu package archive, mawk 1.3.4, Priority required, as shown by `apt-cache show mawk` on Ubuntu 24.04. Accessed 31 December 2026.

*Dedicated to my late mentor Rahim Ali.*
