# How the Shell Runs a Command

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). Goes with lessons [3.2](../3-02-variables/) and [3.5](../3-05-running-your-own-scripts/).

Rahim's manual spent a chapter on what happens between pressing Enter and seeing the output. The lessons of Module 3 use the
results of that chapter all the time, so here it is on its own.

## Finding the Program

When you type `ls -l`, bash first expands the line (variables, wildcards, braces, as in lesson 3.2), then splits it into words,
and then decides what the first word is. In this order it checks for an alias, a shell keyword such as `if`, a function, a
builtin such as `cd` or `echo`, and only then for a program on disk. `type -a ls` shows every match in that order.

For a program, bash looks through the folders listed in `PATH`, from left to right, and runs the first file of that name it finds.
It remembers where it found each one, which `hash` shows, so a program moved to another folder may need `hash -r` before the
shell finds it again. A name with a slash in it, such as `./backup.sh` or `/usr/bin/ls`, skips the search, which is why your own
script in the current folder is run as `./backup.sh` (lesson 3.5). Putting `.` into `PATH` would let a file called `ls` left in
a shared folder run in place of the real one.

## Fork and Exec

To run a program, the shell makes a copy of itself, a child process (this is the fork), and the child then replaces itself with
the program (the exec). The shell waits for the child to end and keeps its exit status in `$?` (lesson 3.7). The child gets a
copy of the exported variables, which is the environment, and changes it makes never reach the parent. That is why a script
that runs `cd` leaves your shell where it was, and why `source script.sh` exists, since it runs the script inside the current shell,
without a child. `exec program` replaces the shell itself, and when the program ends, so does the session.

`ps -o pid,ppid,cmd` shows the chain, since your terminal's shell is the parent of every command you start from it. The same
chain is what an investigator reads in lesson 10.4, where a shell whose parent is a web server is a warning.

## Text Straight into a Command

A here-document feeds several lines into a command's standard input without a file:

```
cat > hello.txt <<END
Salaam, $USER
Today is $(date +%A)
END
```

The word after `<<` marks the end. Variables and `$( )` are expanded inside, unless the marker is quoted (`<<'END'`), which keeps
the text as it is, the right choice when you write a script that itself contains `$`. With `<<-` the lines may be indented with
tabs.

A here-string feeds one string, as in `tr a-z A-Z <<< "$name"` or `bc <<< "2^10"`. It saves an `echo` and a pipe, and the
exercises of Module 3 use it often.

## Watching a Script Run

`bash -x script.sh`, or `set -x` inside a script, prints each command after expansion, with a `+` in front, before it runs. It is
the quickest way to see why a variable is empty or a wildcard matched nothing; `set +x` turns it off again. Two more options
make scripts fail loudly instead of carrying on after a mistake. `set -e` stops at the first command that fails, and `set -u`
stops when a variable that was never set is used. Many scripts begin with `set -euo pipefail`, where `pipefail` makes a pipeline
fail when any part of it fails, not only the last. Each of them has exceptions described in the bash manual, so use them as a
safety net, not as a substitute for checking what matters.

## Sources

- GNU Bash Reference Manual, sections Simple Command Expansion, Command Search and Execution, Redirections (Here Documents,
  Here Strings) and The Set Builtin.
- `execve(2)` and `fork(2)`, Linux manual pages.
