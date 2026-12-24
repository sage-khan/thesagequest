# 4.6 Processes

*See what runs, what it costs, and how to stop it*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## What runs

While showing how Linux starts, Rahim opened the list of processes. That list is this lesson.

Every running program is a process.

ps alone shows the processes of this terminal. Start a sleep in the background, and ask for the full form. Its parent is our shell. On the lab machine, the whole list.

![ps aux lists every process: who owns it, its PID, its share of CPU and memory. PID 1 is systemd, the first process. Names in brackets are threads of the kernel itself.](images/proc-06-psaux.png)

*ps aux lists every process: who owns it, its PID, its share of CPU and memory. PID 1 is systemd, the first process. Names in brackets are threads of the kernel itself.*

Number one is systemd. And the kernel runs threads of its own. His notes wrote it with a dash.

The other style shows parents too.

![ps -ef adds PPID, the parent's number. These were all started by process 2.](images/proc-07-psef.png)

*ps -ef adds PPID, the parent's number. These were all started by process 2.*

Here, one parent with many children. ps can also choose its columns and sort them.

![Pick the columns and sort by memory. The desktop takes the most.](images/proc-08-sort.png)

*Pick the columns and sort by memory. The desktop takes the most.*

## What it costs

top keeps the list moving, updated every few seconds.

![top: how long the machine has been up, the load, and how many tasks. Memory and swap. Then the processes, busiest first. Press q to leave.](images/proc-02-top.png)

*top: how long the machine has been up, the load, and how many tasks. Memory and swap. Then the processes, busiest first. Press q to leave.*

Below that, memory. And the busiest processes. In class he used htop, a friendlier top that also runs in the terminal. Ubuntu does not install it. sudo apt install htop adds it.

![which finds top, but not htop. And nproc counts six cores.](images/proc-01-which.png)

*which finds top, but not htop. And nproc counts six cores.*

Keep this number in mind. For memory alone, there is free.

![free -h: memory in human sizes.](images/proc-03-free.png)

*free -h: memory in human sizes.*

One column matters most.

For disk space, df.

![df -h: room left on each file system.](images/proc-04-df.png)

*df -h: room left on each file system.*

And uptime gives the load.

![Load over the last 1, 5 and 15 minutes.](images/proc-05-uptime.png)

*Load over the last 1, 5 and 15 minutes.*

A load means little on its own.

## Stopping a process

To stop a process, we send it a signal.

**Signals you will use**

| Signal | Number | What it asks |
|---|---|---|
| TERM | 15 | please finish, the default of kill |
| INT | 2 | stop, sent by Ctrl+C |
| KILL | 9 | end now, cannot be refused |
| STOP, CONT | 19, 18 | pause and go on |

KILL is the one that cannot be refused. This small script refuses TERM. We start it, and find it with pgrep. The command pkill sends TERM by name. The script answers, and carries on. Now KILL. There is no answer this time. The numbers and names are the same thing. The default signal, TERM, is what ended our sleep from earlier.

## A process without a file

Processes also tell an investigator where a program came from.

## Your turn

Now on your own machine.

A short check. Which signal can a program not catch?

KILL. free shows two point seven free and four point one available. How much can new programs use?

About four point one. Ask first, force last. Next, services with systemd.

## Your turn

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

## Sources

- man ps, top, free, uptime, kill, signal(7) (Ubuntu manpages)
- manual 2.4 Job control
- Basics lecture 10
