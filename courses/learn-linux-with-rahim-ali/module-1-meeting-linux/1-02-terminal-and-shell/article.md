# Two Programs, One Black Window

*An article to go with lesson 1.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Most people meet Linux through a black window with a blinking cursor, and it looks like a single thing. Rahim's first move in this class was to split it in two. Once you see the two programs in that window, half the confusion of the first week disappears.

## The Window and the Listener

The window is the terminal. It shows text and passes on what you type, and it is called a terminal emulator because it plays the part of the teletypes we met in lesson 1.1. GNOME Terminal and Konsole are two well-known ones. On Ubuntu 26.04 the window is a newer one, since the release notes say "the Terminal app is now provided by Ptyxis instead of GNOME Terminal" (Canonical, documentation.ubuntu.com, 2026) [1]. For everything in this course the difference does not matter.

Inside the window runs the shell. It reads your command, finds the program and asks the kernel to run it. On Ubuntu that shell is bash.

The path of a single command is worth following once, slowly.

1. You press a key, and the kernel receives it from the keyboard.
2. The terminal shows the letter and, when you press Enter, hands the line to the shell.
3. The shell finds the program and asks the kernel to start it.
4. The answer comes back as text into the same window.

So the shell stands between you and the kernel. Every command you type passes through it.

## Five First Questions

Start with questions whose answers you already know, so the only new thing is the terminal.

```
date
whoami
uptime
echo $SHELL
locale
```

`date` gives the date and time. `whoami` prints the "effective user name" (GNU coreutils, whoami(1)) [2], which on our lab machine is student. `uptime` shows how long the machine has run and three numbers for how busy it has been, which lesson 1.4 explains. `echo $SHELL` answers `/bin/bash`, the shell we were promised.

## Why the Date Came Back in Urdu

In Rahim's class, one student ran `date` and got the answer in Urdu. Nothing was broken. He had chosen Pakistan and Urdu as his region, and programs answer in the language of that setting.

`locale` shows your own setting. Look at the end of the lines, where you will probably see UTF-8. That is the encoding, the agreement on how letters become numbers. Its manual describes it as "an ASCII compatible multibyte Unicode encoding" (Linux man-pages, utf-8(7)) [3]. Because it carries Unicode, one terminal can show English and Urdu side by side, which is exactly what that student saw.

## Not Every Command Is a Program

Rahim liked to say that every command is a package. That is mostly right, and it is worth one correction. Bash will tell you what kind of thing a command is if you ask it with `type`.

```
type date
type ls
type cd
```

The bash manual says `type` shows "how each name would be interpreted if used as a command name" (GNU Project, bash(1)) [4]. For `date` and `ls`, bash names a file in `/usr/bin`. Those are programs, and they came with packages. For `cd` it answers that cd is a shell builtin. There is no file for it on the disk at all. Its entry sits among the shell builtin commands of the bash manual, where it is described as the command to "change the current directory" [4].

Now try a program that is not installed.

```
ncal
```

Command not found. On Windows you would go hunting for an installer on a website. Linux works differently. Its programs come from repositories, collections your distribution keeps and checks for you, and lesson 1.3 uses one.

## What the Shell Remembers

Bash also keeps a list of every command you typed in the window. `history` shows it, and `history | tail -4` the last four lines. When the window closes, the list is written to a file. The bash manual says the variable HISTFILE holds the name of the file "in which command history is saved", and that "bash assigns a default value of ~/.bash_history" [4].

That small file matters far beyond convenience. After a break-in it is one of the first places an investigator reads, because it may hold the attacker's own commands. Attackers know that too. MITRE ATT&CK lists the trick as technique T1070.003, Clear Command History, and describes adversaries "manually clearing the history (history -c) or deleting the bash history file rm ~/.bash_history" (MITRE, attack.mitre.org, 2026) [5]. So an empty history on a busy server is itself a finding. It tells you that someone may have tidied up.

## Exercises

Allow ten minutes.

1. Open a terminal and run `date`, `whoami` and `uptime`.
2. Run `locale` and find the line that starts with LANG.
3. Run `history` and find your first command of the day.
4. Ask `type` about `cd`, `ls` and `pwd`. Write down which ones are built in.
5. Type `ncal` and read what the shell answers. Keep the message for lesson 1.3.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which of these is the shell, GNOME Terminal, bash, the kernel or Konsole?
   <details><summary>Answer</summary>Bash. GNOME Terminal and Konsole are windows. Bash is the program inside the window that reads your commands.</details>
2. `type cd` answers "cd is a shell builtin". What does that mean?
   <details><summary>Answer</summary>cd is part of bash itself. There is no separate program for it on the disk.</details>
3. You examine a server and find `~/.bash_history` empty. Is that good news?
   <details><summary>Answer</summary>Not necessarily. Clearing the history is a known way to hide commands, so an empty file is worth writing down and checking against other logs.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Command not found means the program is not on the machine yet. In the next lesson we borrow the power of root for a moment and install it.

## References

1. Canonical, 2026, "Ubuntu 26.04 LTS summary," Ubuntu release notes, https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/. Accessed 20 December 2026.
2. GNU coreutils, "whoami(1): print effective user name," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
3. Linux man-pages project, "UTF-8(7): an ASCII compatible multibyte Unicode encoding," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
4. GNU Project, "bash(1): GNU Bourne-Again SHell," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man1/bash.1.html. Accessed 22 December 2026.
5. MITRE, 12 May 2026, "Indicator Removal: Clear Command History, T1070.003," MITRE ATT&CK, https://attack.mitre.org/techniques/T1070/003/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
