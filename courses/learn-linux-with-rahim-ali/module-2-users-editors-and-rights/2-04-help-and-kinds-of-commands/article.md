# Who You Gonna Call?

*An article to go with lesson 2.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's point in this class was a simple one. One day you will need help with a command and there will be no Google, perhaps in a data centre, perhaps on a machine with no network. The system itself still knows a great deal about its own commands, and this lesson is about how to ask it.

## A Name Is Not a Signature

He liked to say that every file has a signature. The ending of the name, `.doc` or `.txt`, is a label someone typed, and it decides nothing about what is inside. Windows leans on that label. Linux mostly ignores it.

The `file` command reads the content instead. Its manual says there are "three sets of tests, performed in this order: filesystem tests, magic tests, and language tests" (file project, file(1)) [1]. On our lab machine, a plain text file copied under a `.doc` name still came back as text.

Point the same command at `/usr/bin/ls` on Ubuntu 26.04 and you get a surprise. It is a link. Ubuntu's release notes explain why, saying that "the core utilities of the operating system are now provided by the rust-coreutils package" (Canonical, documentation.ubuntu.com, 2026) [2]. The commands you type every day were rewritten in the Rust language. The classic GNU versions stay installed beside them, with `gnu` in front of the name, so `gnuls` still runs the old `ls` [2].

## Four Ways to Ask

You met `man` in Part 1. It has three companions, and each answers a different question.

| You type | You get |
|---|---|
| `man ls` | the manual page of a program |
| `info ls` | the GNU manual, longer, with links between pages |
| `whatis ls` | one line from the manual page |
| `help cd` | help on a command built into bash |

`info` is described in its own manual simply as a reader for "documentation in Info format" (GNU Texinfo, info(1)) [3]. Inside it the arrows move, Enter follows a link, and `q` leaves. For GNU programs the Info manual is often the full book, and the man page is the summary on the back cover.

`whatis` is the quickest of the four. Every manual page carries a one-line description, and `whatis` "searches the manual page names and displays the manual page descriptions of any name matched" (man-db, whatis(1)) [4]. Run it on three commands you half remember and you have a small glossary in a second.

## Five Kinds of Command

Not everything you type is a program on the disk. Rahim taught four kinds. Bash itself names five, and its manual gives the list in one sentence. The `type -t` option prints "one of alias, keyword, function, builtin, or file" (GNU Bash, bash(1)) [5].

| Kind | What it is |
|---|---|
| file | a program on the disk, such as `/usr/bin/ls` |
| alias | a short name for a longer command |
| builtin | a command inside bash itself, such as `cd` |
| function | a few commands saved under one name |
| keyword | a word of the bash language, such as `if` |

The keyword is the one his list missed. Words such as `if`, `then` and `while` are grammar, the way "and" is grammar in a sentence.

```
type cd pwd ls if
```

On our machine `cd` and `pwd` were builtins, and `if` a keyword. `ls` was an alias. Ubuntu puts the line `alias ls='ls --color=auto'` into the `.bashrc` file that every new home folder gets, which is where your colours come from.

## Where Does cd Live?

`which` answers a narrower question. Its manual says it finds the files "which would be executed in the current environment" by "searching the PATH for executable files" (Debian, which(1)) [6]. For `ls` it prints `/usr/bin/ls`. For `cd` it prints nothing.

His notes explained that the shell's own commands are kept in the home folder. They are not. A builtin lives inside the bash program itself, so there is no `cd` file anywhere on the disk for `which` to find. It has a practical reason too. `cd` changes the folder of the shell you are typing into, and a separate program could only change its own.

## When man Has Nothing

Try `man cd`. The answer on our machine was "No manual entry for cd". There is simply no separate page, because `cd` is part of bash.

For builtins, ask bash. The bash manual describes `help` as a command that will "display helpful information about builtin commands" [5]. `help cd` explains the options, and `help` alone lists every builtin there is. Hence Rahim's point. With no Google in sight, a terminal that answers questions about itself is still a well-stocked library, as long as you know which shelf to try.

## Trust, but Type

`type` has one more use, and on a strange machine it may be the most important one. On a machine you did not set up, it tells you what a familiar name really runs.

MITRE ATT&CK, the public catalogue of attack techniques, describes the trick as T1574.007. An attacker can "place a malicious program in an earlier entry in the list of directories stored in the PATH environment variable", so that the system runs it instead of the real one (MITRE ATT&CK, attack.mitre.org, 2026) [7]. An alias in a startup file does the same job with less effort. Either way, the name you typed is no longer the program you meant.

`type -a ls` prints every place that holds something called `ls`, and the bash manual notes that this "includes aliases and functions" [5]. On a clean machine you see the alias and `/usr/bin/ls`. A second file in a folder such as `/tmp` or your own home folder is worth a long look before you type anything else on that machine.

## Exercises

Allow fifteen minutes.

1. Copy a text file to a name ending in `.doc` and run `file` on both.
2. Run `type` on `cd`, `ls`, `echo` and `if`.
3. Run `which` on `ls` and on `cd`, and explain why `cd` gives nothing.
4. Run `whatis` on three commands you know.
5. Read `help cd`, then open `info ls` and leave it with `q`.
6. Run `type -a ls` and count the places it lists.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. `type cd` says it is a shell builtin. Where does `cd` live?
   <details><summary>Answer</summary>Inside the bash program. That is why `which cd` finds nothing.</details>
2. `man cd` says there is no manual entry. What do you try?
   <details><summary>Answer</summary>`help cd`. It explains the commands built into bash.</details>
3. On a server you were asked to check, `type -a sudo` lists `/home/student/.local/bin/sudo` before `/usr/bin/sudo`. Should you type `sudo`?
   <details><summary>Answer</summary>No. The first one is what runs, and a fake sudo can collect your password. Investigate that file first.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Ask the system first, and ask `type` what you are really running. In the next lesson we open the file that holds every user.

## References

1. file project (Ian Darwin, Christos Zoulas and others), "file(1): determine file type," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. Canonical, 2026, "Summary for LTS users," Ubuntu 26.04 release notes, section rust-coreutils, https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/. Accessed 20 December 2026.
3. GNU Texinfo, "info(1): read Info documents," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
4. man-db, "whatis(1): display one-line manual page descriptions," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
5. GNU Bash, "bash(1): GNU Bourne-Again SHell," section Shell Builtin Commands, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
6. Debian, "which(1): locate a command," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
7. MITRE ATT&CK, 3 November 2026, "Hijack Execution Flow: Path Interception by PATH Environment Variable, T1574.007," https://attack.mitre.org/techniques/T1574/007/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
