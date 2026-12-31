# Ask First, Force Last

*An article to go with lesson 4.6 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

While showing how Linux starts, Rahim opened the list of processes and let the class look. That list is this lesson. Every running program is a process with a number of its own and a parent that started it. Knowing how to read the list, what each program costs, and how to stop one politely or otherwise, covers most of what an administrator does on a slow day and a bad one.

## Every Program Has a Number

The number of a process is its PID. Start with the processes of your own terminal.

```
ps
sleep 600 &
ps -f
```

The ps manual explains the short answer. "By default, ps selects all processes with the same effective user ID (euid=EUID) as the current user and associated with the same terminal as the invoker" (procps, ps(1)) [1]. After the `sleep`, `ps -f` adds the full form, and the PPID column shows that the parent of the sleep is our shell.

For the whole machine there are two spellings.

```
ps aux | head
ps -ef | head
```

His notes wrote it `ps -aux`, with a dash. The manual warns against it. Commands "such as ps -aux are not recommended as it is a confusion of two different standards" [1]. `ps aux` is the BSD style, `ps -ef` the standard one, and both work.

On the lab machine `ps aux` showed the owner, the PID and each process's share of processor and memory. PID 1 is systemd, as in lesson 4.3. Some names sit in square brackets. Those are threads of the kernel itself, and the manual's rule covers them, since when "the process args will be unavailable", ps prints "the executable name in brackets" [1]. `ps -ef` adds the parent's number, and there a long run of kernel threads all share one parent, process 2.

```
ps -eo pid,user,%mem,comm --sort=-%mem | head
```

ps can also choose its columns and sort them. On our lab machine the desktop took the most memory.

## What It Costs

`top` keeps the list moving, updated every few seconds. Its first lines give how long the machine has been up, the load, and the number of tasks. Then memory and swap, then the processes, busiest first. Press q to leave.

In class Rahim used htop, a friendlier top. It is not graphical, as his notes said. It runs in the terminal like top does. On our fresh Ubuntu 26.04 lab machine `which htop` found nothing, so it needs `sudo apt install htop` first.

```
free -h
df -h
uptime
nproc
```

`free` shows memory, and one column deserves more attention than the rest. Linux fills spare memory with a cache of files and hands it back when a program needs it. The manual defines `available` as an "estimation of how much memory is available for starting new applications, without swapping" (procps, free(1)) [2]. That is the number to watch. `free` alone looks alarming on any machine that has been up for a while.

`df -h` gives the room left on each file system. `uptime` gives the load over the last 1, 5 and 15 minutes, and here a number means little on its own. Set it against `nproc`, which counted six cores on our lab machine. A load of 6 there would keep every core busy, while on a two-core laptop it would mean a long queue.

The film describes the load as processes running or waiting to run, and on Linux that leaves out one group. The uptime manual says the load averages count processes "either in a runnable or uninterruptable state", and that an uninterruptable one "is waiting for some I/O access, eg waiting for disk" (procps, uptime(1)) [3]. So a high load with idle processors often points to a slow disk or a stuck network share, and the processor is not to blame.

## Stopping a Process

To stop a process, you send it a signal.

| Signal | Number | What it asks |
|---|---|---|
| TERM | 15 | please finish, the default of kill |
| INT | 2 | stop, sent by Ctrl+C |
| KILL | 9 | end now, cannot be refused |
| STOP, CONT | 19, 18 | pause and go on |

The numbers in the table are the ones for x86 and ARM, the machines you will meet. The signal manual lists a few other architectures where some numbers differ (Linux man-pages, signal(7)) [4]. The names are the same everywhere, so scripts should use the names.

The kill manual says that "the default signal for kill is TERM" (procps, kill(1)) [5]. TERM is a request, and a program may catch it. On the desk we wrote a small script that does exactly that.

```
#!/bin/bash
trap "echo TERM received, I carry on" TERM
while :; do sleep 1; done
```

```
./stubborn.sh &
pgrep -a stubborn
pkill stubborn
pgrep -a stubborn
pkill -9 stubborn
pgrep -a stubborn || echo gone
```

`pkill` sends TERM by name. The script prints its line and keeps running. With `-9` there is no answer, because the signal manual states that "the signals SIGKILL and SIGSTOP cannot be caught, blocked, or ignored" [4]. The kernel ends the process, and the program never gets a say.

```
kill -l 9 15
kill %1
jobs
```

The names and the numbers are the same thing, as `kill -l` shows. `kill %1` uses the shell's own kill, which takes a job number, and the bash manual gives it the same default. "If sigspec is not present, then SIGTERM is assumed" (GNU Bash, bash(1)) [7]. That is what ended our sleep from the start of the lesson.

Use them in that order. TERM gives a program the chance to save its work and close its files. KILL is for the program that will not listen.

## A Process Without a File

Processes also tell an investigator where a program came from. A program can keep running after its file has been deleted from the disk, and Linux still shows it. The proc manual says that if the file "has been unlinked, the symbolic link will contain the string ' (deleted)' appended to the original pathname" (Linux man-pages, proc_pid_exe(5)) [6].

```
sudo ls -l /proc/*/exe 2>/dev/null | grep deleted
sudo cp /proc/1234/exe recovered-1234
```

Here 1234 stands for the PID you found. Intruders often delete their tools once they are running, and the copy in memory can still be saved this way. The film shows the first line without sudo. As an ordinary user you only see your own processes there, since reading the link of another user's process is governed by "a ptrace access mode PTRACE_MODE_READ_FSCREDS check" [6]. On a machine you are examining, run it with sudo.

## Exercises

Allow twenty minutes.

1. Find the PID of your shell with `echo $$`.
2. Start `sleep 300` in the background and find it with `pgrep`.
3. End it with `kill` and its PID.
4. Run `top`, read the load, and leave with q.
5. Compare the load from `uptime` with the number from `nproc`.
6. Run `free -h` and find the available column.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which signal can a program not catch or ignore, TERM, INT, KILL or HUP?
   <details><summary>Answer</summary>KILL. STOP cannot be caught either. Both go straight to the kernel.</details>
2. free shows 2.7 Gi free and 4.1 Gi available. About how much can new programs use?
   <details><summary>Answer</summary>About 4.1 Gi. available includes the cache that Linux will hand back.</details>
3. The load is 8 on a machine with eight cores, and the processors are mostly idle. Where would you look?
   <details><summary>Answer</summary>At processes waiting for disk or network. Linux counts them in the load too.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Ask with TERM first, use KILL last. In the next lesson we meet the services that systemd keeps running.

## References

1. procps, "ps(1): report a snapshot of the current processes," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/ps.1.html. Accessed 21 December 2026.
2. procps, "free(1): Display amount of free and used memory in the system," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/free.1.html. Accessed 21 December 2026.
3. procps, "uptime(1): Tell how long the system has been running," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/uptime.1.html. Accessed 21 December 2026.
4. Linux man-pages, "signal(7): overview of signals," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man7/signal.7.html. Accessed 21 December 2026.
5. procps, "kill(1): send a signal to a process," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/kill.1.html. Accessed 21 December 2026.
6. Linux man-pages, "proc_pid_exe(5): symbolic link to program pathname," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/proc_pid_exe.5.html. Accessed 22 December 2026.
7. GNU Bash, "bash(1): GNU Bourne-Again SHell," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
