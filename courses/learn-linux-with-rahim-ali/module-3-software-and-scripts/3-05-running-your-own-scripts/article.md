# A Command of Your Own

*An article to go with lesson 3.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Everything from the last three lessons goes into a file today. Rahim's first script was a toy that printed random numbers in a loop. His real subject was the road it travelled, from a few lines in an editor to a command any user on the machine can type from any folder. Every step on that road teaches something about how Linux decides what may run.

## The First Line

He wrote the script in nano.

```
nano rolls.sh
```

```
#!/bin/bash
for i in {1..5}; do echo "$i:$RANDOM"; done
```

Ctrl and O saves, Ctrl and X leaves. The first line names the program that will read the file. The Linux manual for `execve`, the call that starts every program, describes it exactly. An interpreter script is "a text file that has execute permission enabled and whose first line is of the form `#!interpreter [optional-arg]`" (Linux man-pages, execve(2)) [1]. The kernel reads those two characters, starts the program named after them, and hands it the script. The env manual calls these "shebang lines", which is the name you will hear in every office (GNU coreutils, env(1)) [2]. `#!/bin/bash` means bash reads it, `#!/usr/bin/perl` means Perl, `#!/usr/bin/python3` means Python.

## Allowed to Run

`./` means this folder. Try to run the script.

```
./rolls.sh
```

The answer is "Permission denied". A new file gets no x, as lesson 2.8 showed. The `execve` text has the reason in it, since the file must have "execute permission enabled" [1]. You can still hand the script to bash yourself, and then only read permission matters, because bash opens it as a text file.

```
bash rolls.sh
chmod u+x rolls.sh
./rolls.sh
```

Five numbers each time. `chmod u+x` gives the owner, you, the right to run it.

## Why ls Works Everywhere

You can type `ls` in any folder, but not `rolls`. Bash looks for commands only in the folders listed in `PATH`.

```
echo $PATH
```

One of them is `/usr/local/bin`, empty on our fresh lab machine. The hier manual says `/usr/local` is "where programs which are local to the site typically go", and `/usr/local/bin` holds "binaries for programs local to the site" (Linux man-pages, hier(7)) [3]. It is the right home for your own commands, kept apart from the programs your packages install.

Rahim copied his script in with sudo, and it was refused, exactly as in his class.

```
sudo cp rolls.sh /usr/local/bin/rolls
ls -l /usr/local/bin/rolls
rolls
```

On our lab machine the copy came out as `-rwxr--r--`, owned by root. Only the owner has x, and the owner is root. You fall under others, with read only, so bash finds the file and the kernel refuses to run it for you.

```
sudo chmod 755 /usr/local/bin/rolls
rolls
```

Now it runs for everyone, from any folder.

## Why Not 777

Rahim warned his class against 777, and the warning holds. The video adds that on a web server 777 lets anyone in the world write into your files. That goes a step too far, and the real reach is narrower but still bad. The chmod manual describes the last digit as the permissions for "other users not in the file's group" (GNU coreutils, chmod(1)) [4]. So 777 lets every account on that machine change the file. On a web server one of those accounts is the web server's own. If a single site on it is broken into, the attacker runs as that account and can rewrite any 777 file, including your scripts, which then run with your rights. Write access for others is almost never what you want. Give 755 to programs and 644 to ordinary files.

## How Random Is Random

A student asked where the numbers come from. Rahim guessed the temperature of the processor. It was a fair guess for a man thinking about hardware, and it was wrong. We tested it.

```
RANDOM=42; echo $RANDOM $RANDOM
RANDOM=42; echo $RANDOM $RANDOM
```

The same two numbers, twice. The bash manual explains. Each time `RANDOM` is read "it expands to a random integer between 0 and 32767", and "assigning a value to RANDOM initializes (seeds) the sequence of random numbers" (GNU Bash, bash(1)) [5]. It is a formula. Give it the same seed and the same sequence comes back.

That is fine for a dice game. For anything secret it is useless, since 32768 possible values can be tried in less time than it takes to read this sentence. Newer versions of bash also have `SRANDOM`, a 32-bit number that, the manual says, "cannot be seeded" [5]. On a system with `/dev/urandom`, each one has "no relationship to the numbers preceding it" [5]. Even so, passwords and keys come from tools built for them, never from a shell variable.

## Script or Program

Rahim also opened files in `/usr/bin` with nano and found a screen of strange symbols. Those are compiled programs, built for the processor and never meant for people to read. Close the editor without saving, since one saved keystroke can break the program.

Some files there are scripts, though.

```
head -1 /usr/bin/debconf
file /usr/bin/perl
```

The first line of `debconf` is `#!/usr/bin/perl`. Perl reads it. His notes called `/usr/bin/perl` a Perl script, and it is the other way round. `file` reports it as an ELF executable, a compiled program, and it is the program that reads Perl scripts.

To look inside a compiled program, he named a tool his class heard as "githra". It is Ghidra, described by its own README as "a software reverse engineering (SRE) framework created and maintained by the National Security Agency Research Directorate" (NSA, github.com, Ghidra README) [6]. C++, unlike a script, is compiled into such a program before it runs, which is why you need a tool like Ghidra to read it afterwards.

## A Script With a Purpose

Scripts are also how investigators make the same careful steps every time. When a machine is suspected, the first job is to save what will vanish on a reboot, the logged-in users, the running processes and the open connections. RFC 3227, the guideline for collecting evidence, says to go "from the volatile to the less volatile", and its list of tools to prepare includes "scripts to automate evidence collection" (Brezinski and Killalea 2002) [7].

```
#!/bin/bash
out="$1"
[[ -d $out ]] || { echo "usage: collect.sh FOLDER" >&2; exit 1; }
cd "$out" || exit 1
date -u > 00-date.txt
who > 01-who.txt
ps -ef > 02-processes.txt
ss -tunap > 03-connections.txt
sha256sum 0*.txt > SHA256SUMS
```

Run it as root, with the folder on your own collection disk, never on the suspect disk. `ss -tunap` shows TCP and UDP sockets, listening or not, with the process behind each one (iproute2, ss(8)) [8]. `date -u` stamps the folder in UTC. The last line writes a checksum of every file, and `sha256sum -c SHA256SUMS` proves later that nobody changed them (GNU coreutils, sha256sum(1)) [9].

RFC 3227 has one more warning, and it keeps this script humble. "Don't trust the programs on the system", it says, and it adds that rootkits may hide even from careful tools [7]. This script uses the suspect machine's own `ps` and `ss`. Real collectors bring their own copies on read-only media. Ours teaches the shape.

## Exercises

Allow twenty-five minutes.

1. Write `rolls.sh` in nano and run it with `bash rolls.sh`.
2. Run it with `./rolls.sh`, read the error, then make it executable and run it again.
3. Copy it to `/usr/local/bin/rolls`, read its permissions, and make it run for every user.
4. Seed `RANDOM` with the same number twice and compare, then print `$SRANDOM` twice.
5. Read the first line of `/usr/bin/debconf` and run `file` on `/usr/bin/perl`.
6. Save the collector as `collect.sh`, run it on your own machine into a folder in `/tmp`, then check the files with `sha256sum -c`.
7. Remove `/usr/local/bin/rolls` when you are done.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. After `sudo cp`, the copy shows `-rwxr--r-- root root`. You are not root. Can you run it?
   <details><summary>Answer</summary>No. Only the owner, root, has x. You fall under others, with r only. `sudo chmod 755` fixes it.</details>
2. You run `RANDOM=42; echo $RANDOM` twice. What do you see?
   <details><summary>Answer</summary>The same number both times. The same seed gives the same sequence.</details>
3. Why should the collector write to a folder on your own disk?
   <details><summary>Answer</summary>Writing to the suspect disk can overwrite deleted files and change the evidence you came to save.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Write it, allow it, put it in PATH. In the next lesson we meet the tools that work on text.

## References

1. Linux man-pages project, "execve(2): execute program," section Interpreter scripts, Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
2. GNU coreutils, "env(1): run a program in a modified environment," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
3. Linux man-pages project, "hier(7): description of the filesystem hierarchy," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man7/hier.7.html. Accessed 22 December 2026.
4. GNU coreutils, "chmod(1): change file mode bits," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
5. GNU Bash, "bash(1): GNU Bourne-Again SHell," section Shell Variables, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
6. National Security Agency, "Ghidra README," https://github.com/NationalSecurityAgency/ghidra. Accessed 21 December 2026.
7. Brezinski, D. and Killalea, T., February 2002, "Guidelines for Evidence Collection and Archiving," RFC 3227, BCP 55, https://www.rfc-editor.org/rfc/rfc3227.txt. Accessed 22 December 2026.
8. iproute2, "ss(8): another utility to investigate sockets," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/ss.8.html. Accessed 22 December 2026.
9. GNU coreutils, "sha256sum(1): compute and check SHA256 message digest," Linux manual page, https://manpages.ubuntu.com/manpages/noble/man1/sha256sum.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
