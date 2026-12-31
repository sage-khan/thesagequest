# One Thing After Another

*An article to go with lesson 3.7 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's notes from class hold the line `sudo apt-get update && sudo apt-get install dbeaver-ce`. The two ampersands in the middle are a decision. The install runs only if the update worked, and the shell takes that decision from a number every command leaves behind. (dbeaver-ce itself comes from DBeaver's own package source, not from Ubuntu's, so on a fresh machine the second half fails until that source is added, as lesson 5.3 shows.)

The lesson has no live chapter. It comes from the part of his manual on command lists and job control, and from two lines of his notes, so everything here was tested again in a terminal of our own.

## Every Command Ends With a Number

When a command finishes, it hands the shell an exit status. Zero means it worked, and anything else means something went wrong. `$?` holds the number of the last command.

```
ls /nosuch
echo $?
ls / > /dev/null
echo $?
```

The first `echo` prints 2 and the second 0. The ls manual lists its numbers, 0 for OK, 1 for minor problems and 2 for "serious trouble", such as a folder that cannot be found (GNU coreutils, ls(1)) [1]. Each program chooses its own, so read its manual before you rely on one. grep, for instance, gives 0 when a line was selected, 1 when none was and 2 when an error occurred (GNU grep, grep(1)) [2]. That makes 1 from grep a perfectly normal answer, not a failure of the program. Bash adds one more that you will meet often, since a command that is not found "returns a status of 127" (GNU Bash, bash(1)) [3].

```
grep -q zzz /etc/hostname; echo $?
nosuchcommand; echo $?
```

## Four Ways to Join Commands

A semicolon runs commands one after the other, whatever happens. The bash manual says the shell "waits for each command to terminate in turn" [3].

```
ls /nosuch; echo after
```

Two ampersands make an AND list, in which the second command "is executed if, and only if, command1 returns an exit status of zero" [3]. Two bars make an OR list, the opposite, where the second runs only when the first failed.

```
ls /nosuch && echo found
ls /nosuch || echo "no such folder"
mkdir -p backup && cp /etc/hostname backup/ && echo copied
```

A chain of `&&` stops at its first failure, which is exactly what you want when each step needs the one before it. His other note shows the habit on a real folder, `cd /etc/grub.d && ls -lh`. If the `cd` fails, nothing is listed from the wrong place. On our test machine, a container without a boot loader, that folder did not exist, and the chain stopped politely.

The habit matters most with commands that delete. Compare these two, written with `echo` so that nothing is harmed.

```
cd /nosuch; echo rm -rf ./*
cd /nosuch && echo rm -rf ./*
```

With a semicolon, the shell stays where it was when the `cd` fails, and the second command runs in your home folder instead. With `&&`, it never runs.

The single ampersand is the fourth join. It sends a command to run in the background, and the prompt comes back at once.

## A Trap in a && b || c

People often write `a && b || c` and read it as "if a, then b, else c". It is not quite that, because the lists are read from left to right. If `a` works and `b` fails, `c` runs as well.

```
true && false || echo "c ran although a worked"
```

For a real choice between two branches, write an `if`, which lesson 3.3 introduced. Keep `&& ... ||` for cases where `b` cannot fail, such as an `echo`.

## Grouping Commands

Round brackets run a list in a subshell, a copy of your shell, and the manual warns that variable assignments and commands such as `cd` "do not remain in effect after the command completes" [3]. Curly braces run the list in your own shell. They need a space after `{` and a semicolon before `}`.

```
( cd /tmp && pwd ); pwd
x=1; ( x=2 ); echo $x
{ x=3; }; echo $x
{ echo one; echo two; } > both.txt
```

The brackets leave you where you were and `x` at 1. The braces change `x` to 3. The last line sends the output of both commands into one file with a single redirection, which is the usual reason to group.

## Jobs

A long task need not hold your prompt. `sleep` waits a number of seconds, so it stands in here for a long copy or a download.

```
sleep 300 &
sleep 200 &
jobs
jobs -l
```

Each background command gets a job number in square brackets and a process number. `jobs -l` shows both. A `+` marks the current job, the one `fg` and `bg` act on when you give them no number, and a `-` marks the one before it.

Start one more in front, with `sleep 100`, and the prompt does not come back. Control and Z stops it. The manual describes this exactly, as the process being "stopped" with control returned to bash, after which `bg` continues it in the background, `fg` in the foreground, and `kill` ends it [3].

```
bg
jobs
kill %1
fg %2
```

The `%` sign introduces a job number, so `kill %1` means job 1, not process 1. `fg %2` brings job 2 to the front, and Control and C ends it. Output from a background job lands in the middle of whatever you are typing, so send it to a file when it matters, for instance `long-task > task.log 2>&1 &`.

## When You Close the Window

Jobs belong to the shell that started them. When you close the terminal, the shell receives a hangup signal and, before it exits, passes it on to its jobs, and most programs end on it. Two ways keep one alive. `nohup` runs a command "ignoring hangup signals" (GNU coreutils, nohup(1)) [4], and `disown` removes a job from the shell's table, or with `-h` marks it so that the hangup is not sent [3].

```
nohup sleep 600 > /dev/null 2>&1 &
sleep 500 &
disown -h %2
```

For work that must survive a lost connection to a server, tmux or screen is the better habit, since you can come back to the same session later.

## What jobs Does Not Show

The lesson ends on a warning that matters to anyone who looks after a machine. `jobs` lists the jobs of the shell you are in, and nothing else. A program that someone else started, or that you started in another window and left with `nohup`, never appears in it. To see everything that runs, ask `ps`.

```
ps -ef | grep sleep
```

When you investigate a machine, `jobs` in your own fresh shell will always look clean. That proves nothing about the machine. `ps -ef` and, in lesson 4.6, `pstree` show what is really there.

## Exercises

Allow twenty minutes.

1. Print the exit status of `ls /`, of `ls /nosuch`, of `grep -q root /etc/passwd` and of `grep -q nosuchname /etc/passwd`, and explain each number.
2. Write one line that makes a folder `~/backup`, copies `/etc/hostname` into it and prints `copied`, but stops at the first failure. Run it twice, then once with a wrong source file.
3. Write one line that prints `no such folder` only when `~/archive` is missing.
4. Show with `true && false || echo c` that `c` can run although the first command worked, then write the same choice as an `if`.
5. Use braces to send the output of `date` and `uptime` into one file with a single `>`.
6. Start two sleeps in the background, stop a third one with Ctrl+Z, let it go on with `bg`, then end all three by job number.
7. Start `nohup sleep 600 &`, close the terminal, open a new one, and find the sleep with `ps`. Then end it with `kill` and its process number.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does `ls /nosuch && echo found` print?
   <details><summary>Answer</summary>Only the error from ls. The listing failed, so && skips the echo.</details>
2. The list `a && b || c` runs, `a` works and `b` fails. Does `c` run?
   <details><summary>Answer</summary>Yes. The OR list looks at the status of b, the last command run, and that was not zero.</details>
3. You open a new terminal on a server and `jobs` prints nothing. Does that mean nothing runs in the background?
   <details><summary>Answer</summary>No. jobs shows only the jobs of this shell. ps -ef shows every process on the machine.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Join with `&&` when each step needs the last, with `;` when it does not, and send the long ones behind. In the next lesson we make the shell our own.

## References

1. GNU coreutils, "ls(1): list directory contents," section Exit status, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
2. GNU grep, "grep(1): print lines that match patterns," section EXIT STATUS, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
3. GNU Bash, "bash(1): GNU Bourne-Again SHell," sections Lists, Compound Commands, EXIT STATUS, JOB CONTROL and the disown builtin, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
4. GNU coreutils, "nohup(1): run a command immune to hangups, with output to a non-tty," Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.

*Dedicated to my late mentor Rahim Ali.*
