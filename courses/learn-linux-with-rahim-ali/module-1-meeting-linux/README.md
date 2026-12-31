# Module 1. Day one: meeting Linux

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions | Rahim on film |
|---|---|---|---|---|
| [1.1](1-01-what-linux-is/) | What Linux is and where it comes from: kernel, distribution, open source | 4 | 2 | 12.5 min |
| [1.2](1-02-terminal-and-shell/) | Terminal, shell and first commands | 5 | 2 | 11.8 min |
| [1.3](1-03-root-sudo-packages/) | Root, sudo and the first packages | 4 | 2 | 4.0 min |
| [1.4](1-04-looking-at-your-system/) | Looking at your own system: `lscpu`, `lsmem`, `lsblk`, `/proc`, `free` | 5 | 2 | 20.2 min |
| [1.5](1-05-the-tree-of-folders/) | Folders, paths and the home directory | 4 | 2 | 23.7 min |

## What you practise

**[1.1](1-01-what-linux-is/) What Linux is and where it comes from: kernel, distribution, open source**

1. Open a terminal.
2. Find the version of your kernel and write it down.
3. Find the name and version of your distribution.
4. Ask which terminal you are typing in. Open a second terminal and ask again.

**[1.2](1-02-terminal-and-shell/) Terminal, shell and first commands**

1. Open a terminal and run date, whoami and uptime.
2. Run locale and find the line that starts with LANG.
3. Run history and find your first command of the day.
4. Ask type about cd, ls and pwd. Which ones are built in?
5. Type ncal and read what the shell answers.

**[1.3](1-03-root-sudo-packages/) Root, sudo and the first packages**

1. Type Date with a capital D, then date. Read both answers.
2. Try ls /root, then sudo ls /root.
3. Run sudo apt update and count the packages that can be upgraded.
4. Install ncal and look at this month with cal.

**[1.4](1-04-looking-at-your-system/) Looking at your own system: `lscpu`, `lsmem`, `lsblk`, `/proc`, `free`**

1. Run uptime and nproc. Is your machine busy?
2. Find your kernel version and the code name of your distribution.
3. How much memory is available, and how full is the part mounted on /?
4. Start sleep 100 and stop it with Ctrl+C.
5. Run a command again from history, with ! and its number.

**[1.5](1-05-the-tree-of-folders/) Folders, paths and the home directory**

1. Go to your home folder.
2. Go into shop, then orders, then 2025, with one single command.
3. Print the path of the place where you are now.
4. Go up two levels and list what is there, hidden files too.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Exercises**

- [Finding your way around a tree of folders](exercises/finding-your-way.md), lesson 1.5

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
