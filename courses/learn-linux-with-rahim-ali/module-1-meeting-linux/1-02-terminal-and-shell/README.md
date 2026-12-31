# 1.2 Terminal and shell

*The window, the program that listens in it, and your first commands*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 1](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The window and the listener

Most people meet Linux through a black window with a blinking cursor. It looks like one thing. It is two. The window is the terminal. It shows text and passes on what you type. Ubuntu's own Terminal app is one, Konsole is another. They are called terminal emulators, because they play the part of the old terminals we met in the last lesson.

**Two programs, one black window**

|   | What it is |
|---|---|
| Terminal | the window. It shows text and passes on your keys. Ubuntu's Terminal app (Ptyxis), Konsole |
| Shell | the program inside it. It reads your command and asks the kernel to run it. bash |

Inside the window runs the shell. It reads your command, finds the program, and asks the kernel to run it. On Ubuntu the shell is called bash. So the shell sits between you and the kernel. Every command you type passes through it.

**From your finger to the answer**

1. You press a key. The kernel receives it from the keyboard.
2. The terminal shows the letter and hands the line to the shell.
3. The shell finds the program and asks the kernel to start it.
4. The answer comes back as text into the same window.

You press a key, and the kernel receives it from the keyboard. The terminal shows the letter. When you press enter, the shell finds the program and asks the kernel to start it. And the answer comes back as text, into the same window.

## Hands on, the first commands

Let us ask the computer something simple, the date. Type date and press the enter key.

```bash
date
```

Who am I logged in as? The command whoami answers in one word.

```bash
whoami
```

Student. And how long has this computer been running? uptime.

```bash
uptime
```

The time, how long it has been up, and three numbers for how busy it has been. We come back to those numbers when we look at processes. Which shell are we in? The variable SHELL holds the answer.

```bash
echo $SHELL
```

Slash bin slash bash. Bash, as promised.

**Five first commands**

| You type | It answers |
|---|---|
| date | the date and the time |
| whoami | the name you are logged in with |
| uptime | how long the computer has run, and how busy it is |
| locale | your language and region settings |
| type date | what kind of command date is |

## Why the answer was in Urdu

In Rahim's class, one student ran date and got the answer in Urdu. Nothing was broken. The language of the answer comes from the region setting. He had chosen Pakistan and Urdu, so the date came back in Urdu as well.

> **The language of the answer comes from your region setting**  
> Set Pakistan and Urdu, and date answers in Urdu. UTF-8 is the encoding that lets one terminal show every script.

You can see your own setting with locale.

```bash
locale
```

Look at the end of it. U T F eight. That is the encoding, the agreement on how letters become numbers. With U T F eight, one terminal can show English, Urdu and Chinese side by side.

## What kind of command

Rahim liked to say that every command is a package. That is mostly right, and worth one correction. Ask bash with type. Type date.

```bash
type date
```

Date is a program, a file in slash usr slash bin. It came with a package.

**Not every command is a program**

| You type | Bash says |
|---|---|
| type date | date is /usr/bin/date, a program from a package |
| type ls | ls is /usr/bin/ls, a program as well |
| type cd | cd is a shell builtin, part of bash itself |

Ls is the same, a program on the disk.

```bash
type ls
```

Now type cd.

```bash
type cd
```

Cd is a shell builtin. It is part of bash itself, and there is no file for it on the disk. And what if a program is not there at all? Type ncal, a calendar program.

```bash
ncal
```

Command not found. On Windows you would now look for an installer on a website. Linux works differently. Its programs come from repositories, collections that your distribution keeps for you. We will use one in the next lesson.

## What the shell remembers

Bash also keeps a list of every command you typed in this window.

```bash
history | tail -4
```

When the window closes, the list goes into a file in your home folder.

> **Bash remembers what you typed, and saves it in ~/.bash_history when the window closes**  
> After a break-in it is one of the first files an investigator reads. An empty one is a finding too, since wiping it is a known trick (MITRE ATT&CK T1070.003).

Command not found means the program is not on the machine yet. In the next lesson we become root for a moment and install it.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Open a terminal and run date, whoami and uptime.
2. Run locale and find the line that starts with LANG.
3. Run history and find your first command of the day.
4. Ask type about cd, ls and pwd. Which ones are built in?
5. Type ncal and read what the shell answers.

## Check yourself

1. Which of these is the shell?

   - the Terminal app
   - bash
   - the kernel
   - Konsole

   <details><summary>Answer</summary>bash. The Terminal app and Konsole are windows. Bash is the program inside the window that reads your commands.</details>

2. type cd answers "cd is a shell builtin". What does that mean?

   - cd is broken
   - cd is part of bash itself
   - cd must be installed first
   - cd only works for root

   <details><summary>Answer</summary>cd is part of bash itself. A builtin lives inside the shell. There is no separate program for it on the disk.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man bash (SHELL BUILTIN COMMANDS, type)
- man date, man locale, man uptime, man whoami
- GNOME Terminal help, help.gnome.org/users/gnome-terminal/stable/

---

Previous: [1.1 What Linux is](../../module-1-meeting-linux/1-01-what-linux-is/) · Next: [1.3 Root, sudo and packages](../../module-1-meeting-linux/1-03-root-sudo-packages/)
