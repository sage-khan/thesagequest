# 4.6 Processes

*See what runs, what it costs, and how to stop it*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 4](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
pkill -x sleep 2>/dev/null; pkill -f '[s]tubborn[.]sh' 2>/dev/null; true
cd; printf '#!/bin/bash\ntrap "echo TERM received, I carry on" TERM\nwhile :; do sleep 1; done\n' > stubborn.sh; chmod +x stubborn.sh
```

## What runs

While showing how Linux starts, Rahim opened the list of processes. That list is this lesson. Every running program is a process.

> **A process is a program that is running, with a number of its own**  
> The number is its PID. Every process also has a parent, the process that started it.

ps alone shows the processes of this terminal.

```bash
ps
```

Start a sleep in the background, and ask for the full form. Its parent is our shell.

```bash
sleep 600 &
ps -f
```

On the lab machine, the whole list.

![ps aux lists every process with its owner, its PID, and its share of CPU and memory. PID 1 is systemd, the first process. Names in brackets are threads of the kernel itself.](images/proc-06-psaux.png)

*ps aux lists every process with its owner, its PID, and its share of CPU and memory. PID 1 is systemd, the first process. Names in brackets are threads of the kernel itself.*

Number one is systemd. And the kernel runs threads of its own. His notes wrote it with a dash.

> **Write ps aux or ps -ef, not ps -aux**  
> The dash mixes two styles of options. The ps manual itself warns against it.

The other style shows parents too.

![ps -ef adds PPID, the parent's number. These were all started by process 2.](images/proc-07-psef.png)

*ps -ef adds PPID, the parent's number. These were all started by process 2.*

Here, one parent with many children. ps can also choose its columns and sort them.

![Pick the columns and sort by memory. The desktop takes the most.](images/proc-08-sort.png)

*Pick the columns and sort by memory. The desktop takes the most.*

## What it costs

top keeps the list moving, updated every few seconds.

![top opens with how long the machine has been up, the load, and how many tasks. Memory and swap. Then the processes, busiest first. Press q to leave.](images/proc-02-top.png)

*top opens with how long the machine has been up, the load, and how many tasks. Memory and swap. Then the processes, busiest first. Press q to leave.*

Below that, memory. And the busiest processes. In class he used htop, a friendlier top that also runs in the terminal. Ubuntu does not install it. sudo apt install htop adds it.

![which finds top, but not htop. And nproc counts six cores.](images/proc-01-which.png)

*which finds top, but not htop. And nproc counts six cores.*

Keep this number in mind. For memory alone, there is free.

![free -h gives memory in human sizes.](images/proc-03-free.png)

*free -h gives memory in human sizes.*

One column matters most.

> **Watch available, not free**  
> Linux fills spare memory with a cache of files, and gives it back when a program needs it. available counts that cache, free does not.

For disk space, df.

![df -h shows the room left on each file system.](images/proc-04-df.png)

*df -h shows the room left on each file system.*

And uptime gives the load.

![Load over the last 1, 5 and 15 minutes.](images/proc-05-uptime.png)

*Load over the last 1, 5 and 15 minutes.*

A load means little on its own.

> **Compare the load with the number of cores**  
> The load counts processes running, waiting to run or waiting for the disk. With six cores, a load of 6 keeps every core busy.

## Stopping a process

To stop a process, we send it a signal.

**Signals you will use**

| Signal | Number | What it asks |
|---|---|---|
| TERM | 15 | please finish, the default of kill |
| INT | 2 | stop, sent by Ctrl+C |
| KILL | 9 | end now, cannot be refused |
| STOP, CONT | 19, 18 | pause and go on |

KILL is the one that cannot be refused. This small script refuses TERM. We start it, and find it with pgrep.

```bash
./stubborn.sh &
pgrep -a stubborn
```

The command pkill sends TERM by name. The script answers, and carries on.

```bash
pkill stubborn
pgrep -a stubborn
```

Now KILL. There is no answer this time.

```bash
pkill -9 stubborn
pgrep -a stubborn || echo gone
```

The numbers and names are the same thing.

```bash
kill -l 9 15
```

The default signal, TERM, is what ended our sleep from earlier.

```bash
kill %1
jobs
```

## A process without a file

Processes also tell an investigator where a program came from.

> **A program can keep running after its file is deleted, and Linux still shows it**  
> sudo ls -l /proc/*/exe 2>/dev/null | grep deleted lists such processes, other users' too. Intruders delete their tools after starting them; the copy in memory can still be saved from /proc.

Ask first, force last. Next, services with systemd.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find the PID of your shell with echo $$.
2. Start sleep 300 in the background and find it with pgrep.
3. End it with kill and its PID.
4. Run top, look at the load, and leave with q.
5. Compare the load from uptime with nproc.

## Check yourself

1. Which signal can a program not catch or ignore?

   - TERM
   - INT
   - KILL
   - HUP

   <details><summary>Answer</summary>KILL. KILL, and STOP, go straight to the kernel. The program never gets a say.</details>

2. free shows 2.7 Gi free and 4.1 Gi available. About how much can new programs use?

   - 2.7 Gi
   - 4.1 Gi
   - 5.3 Gi
   - 1.2 Gi

   <details><summary>Answer</summary>4.1 Gi. available includes the cache Linux will hand back.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Watching the disks, and logs in a window](../reading/watching-the-machine.md) (reading)

## Sources

- man ps, top, free, uptime, kill, signal(7) (Ubuntu manpages)
- manual 2.4 Job control
- Basics lecture 10

---

Previous: [4.5 Disks and partitions](../../module-4-hardware-and-start/4-05-disks-and-partitions/) · Next: [4.7 Services and logs](../../module-4-hardware-and-start/4-07-services-and-logs/)
