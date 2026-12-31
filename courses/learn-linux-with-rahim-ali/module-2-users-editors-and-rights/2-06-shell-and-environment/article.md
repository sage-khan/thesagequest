# Show Me the Dollar Sign

*An article to go with lesson 2.6 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Every terminal you open carries a small bag of values with it. Your name, your home folder, the shell you logged in with, the list of places to look for programs. Rahim spent this class on that bag and on the one character that opens it, the dollar sign. Jerry Maguire shouted "Show me the money." In bash you write `$` and the shell shows you the value.

## Two Shells

The oldest Unix shell is called sh. Bash came later, and its full name is the Bourne-Again Shell. Its manual opens by calling it "an sh-compatible command language interpreter" (GNU Bash, bash(1)) [1]. Everything sh can do, bash can do, plus a good deal more.

```
echo $SHELL
ls -l /bin/sh
```

On our lab machine the first line printed `/bin/bash`. The second showed that `/bin/sh` still exists, as a link to dash. Its manual describes dash as "the standard command interpreter for the system" (Debian, dash(1)) [2], and in Ubuntu 26.04 the package is marked essential (Ubuntu package archive, dash) [3]. Dash is small and fast, and any script that starts with `#!/bin/sh` runs in it. You still type into bash.

One detail about this variable is easy to miss. `SHELL` holds your login shell, the one written in field seven of `/etc/passwd`, and not necessarily the shell you are typing into now. The bash manual says that if the variable is not already set, bash "assigns to it the full pathname of the current user's login shell" [1]. Start `sh` from bash and run `echo $SHELL` inside it, and it still says bash.

## Echo, Echo

`echo` repeats whatever you give it.

```
echo My name is Rahim
echo $HOME $USER
```

Text comes back as text. A dollar sign in front of a name tells the shell to put the value there before `echo` runs, so the second line prints your home folder and your user name.

These are environment variables. They are set when you log in, and every program you start receives a copy. That is how a program knows where your home is without asking you.

## Capitals Count

Rahim told his class that small letters work too, so `$shell` would print the same as `$SHELL`. Let us try.

```
echo "[$shell]"
```

Empty brackets. Linux keeps capitals and small letters apart, and POSIX, the standard that Unix-like systems follow, says so in plain words. In POSIX, upper and lower case letters "shall retain their unique identities and shall not be folded together" (The Open Group, POSIX.1-2024, Base Definitions, chapter 8) [4]. So `shell` in small letters is simply another variable, and nobody has set it. The shell does not complain about an unset variable. It quietly puts nothing there, which is why a typo in a script can cost you an afternoon.

His real point stands, however. Capitals are the habit for environment variables, and the same chapter reserves the other half for you. "The name space of environment variable names containing lowercase letters is reserved for applications" [4]. Use small letters for your own variables, and you will never overwrite one the system needs.

## Your Own Variables

```
name=Rahim
echo "My teacher is $name"
```

No spaces around the equals sign. With a space, bash would try to run a command called `name`. The dollar sign reads the value back, even in the middle of a sentence, as long as the sentence is in double quotes.

Such a variable lives in this shell only. A program you start from here does not see it until you mark it with `export`, which the bash manual describes as marking names "for automatic export to the environment of subsequently executed commands" [1]. Compare these two.

```
bash -c 'echo "[$name]"'
export name
bash -c 'echo "[$name]"'
```

The first prints empty brackets, the second prints `[Rahim]`. Hence the difference between a shell variable and an environment variable is one word.

## PATH, the Map

One variable does more quiet work than all the others.

```
echo $PATH
```

A list of folders, separated by colons. The bash manual defines it as "a colon-separated list of directories in which the shell looks for commands" [1]. When you type `ls`, bash walks through those folders in order until it finds a program called `ls`, in `/usr/bin`. That is why `ls` works from any folder you stand in, and why a program you just wrote in your home folder does not run as `hello.sh`, only as `./hello.sh`.

The order is also a weakness, as we saw with `type` in lesson 2.4. Whatever comes first in PATH wins.

## Where It All Starts

These values do not appear from nowhere. A few files set them each time a shell starts, and the bash manual lists which file runs when [1].

| Kind of shell | Reads |
|---|---|
| a login shell, for example over SSH | `/etc/profile`, then the first of `~/.bash_profile`, `~/.bash_login` and `~/.profile` |
| an interactive shell that is not a login shell, such as a new terminal window | `/etc/bash.bashrc` and `~/.bashrc` |
| a script | none of these |

On Ubuntu the two halves meet. The `.profile` that every new user gets contains a few lines that run `.bashrc` as well, so your aliases and colours follow you into an SSH session too.

That convenience is also a door. MITRE ATT&CK lists it as technique T1546.004, noting that adversaries "may establish persistence through executing malicious commands triggered by a user's shell" (MITRE ATT&CK, attack.mitre.org, 2026) [5]. One added line in `~/.bashrc` runs again every time the user opens a terminal. Its own examples include malware that adds "a command to the .bashrc file that executes a binary" hidden in the home folder [5]. So when you check a machine, compare these files with a clean copy from `/etc/skel`, line by line.

## Exercises

Allow fifteen minutes.

1. Print your name with `echo`.
2. Print `$SHELL`, `$HOME` and `$USER`.
3. Print `$shell` in small letters inside brackets. What comes back?
4. Make your own variable with `name=...`, print it inside a sentence, then try it in `bash -c` before and after `export`.
5. Run `echo $PATH` and find the folder that holds `ls`.
6. Compare your `~/.bashrc` with `/etc/skel/.bashrc` using `diff`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. `echo $shell` prints an empty line. Why?
   <details><summary>Answer</summary>Names are case-sensitive. `$SHELL` in capitals holds the value, and `shell` in small letters is not set.</details>
2. You type `ls`. Where does bash look for the program?
   <details><summary>Answer</summary>In the folders listed in PATH, in order, until it finds one.</details>
3. A user's `~/.bashrc` ends with a line that starts a program from a hidden folder in their home. Why should that worry you?
   <details><summary>Answer</summary>The line runs every time they open a terminal. It is a known way to come back after a break-in, T1546.004.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. A dollar sign reads a value. In the next lesson we put users into groups and give files their owners.

## References

1. GNU Bash, "bash(1): GNU Bourne-Again SHell," sections Invocation, Shell Variables and Shell Builtin Commands, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. Debian, "dash(1): command interpreter (shell)," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
3. Canonical, "Details of package dash in resolute," Ubuntu package archive, https://packages.ubuntu.com/resolute/dash. Accessed 28 December 2026.
4. The Open Group, 2024, "Environment Variables," POSIX.1-2024, Base Definitions, chapter 8, https://pubs.opengroup.org/onlinepubs/9799919799/basedefs/V1_chap08.html. Accessed 21 December 2026.
5. MITRE ATT&CK, 12 May 2026, "Event Triggered Execution: Unix Shell Configuration Modification, T1546.004," https://attack.mitre.org/techniques/T1546/004/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
