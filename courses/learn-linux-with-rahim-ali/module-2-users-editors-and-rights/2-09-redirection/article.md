# One Arrow Writes, Two Arrows Add

*An article to go with lesson 2.9 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim told his class that you do not need to open a file to write into it. Then he proved it, and the command history he left behind from that day shows every step, including the attempts that went wrong. Those wrong attempts are the best part of this lesson. Each one teaches how the shell reads a line, which is more useful than a rule learnt by heart.

## No Need to Open the File

His first example saved the list of every installed package.

```
dpkg -l > packages.txt
```

Nothing appears on the screen. The arrow sent all of it into `packages.txt`. The bash manual describes what happens behind the arrow. The file "is opened for writing", and "if the file does not exist it is created; if it does exist it is truncated to zero size" (GNU Bash, bash(1)) [1].

The arrow can point the other way too.

```
wc -l < packages.txt
```

Now the file goes into the program. The manual calls this redirecting input, and the file is "opened for reading" on standard input [1]. `wc -l` counts the lines it receives.

## One Arrow or Two

One arrow writes a new file, and two arrows add to the end of it.

```
echo one > notes.txt
echo two >> notes.txt
cat notes.txt
echo three > notes.txt
cat notes.txt
```

After the second line, the file holds one and two. After the fourth, only three is left. That truncation in the manual's sentence is literal. One arrow empties the file first, without asking, and only then writes. Be careful with it on files you care about. A habit worth having is to type `>>` whenever you are not sure.

## Three Streams

A program has three streams, each with a number.

| Number | Stream |
|---|---|
| 0 | standard input, what a program reads; your keyboard |
| 1 | standard output, the normal answer; your screen |
| 2 | standard error, the error messages; also your screen |

Output and errors both land on your screen, so they look like one thing. They are two. In his class, Rahim typed a command that does not exist and sent it into a file.

```
gibrish > output.txt
ls -l output.txt
```

The error still came to the screen, and `output.txt` is empty. The arrow on its own means stream 1. There was no output, only an error, and the error went down stream 2.

## Rahim's Tries

His history shows what came next. He tried several spellings before one worked, and none of them was a silly idea. They were wrong spellings of a right idea. We ran each one on our own machine to see what the shell made of it.

| Typed | What the shell did |
|---|---|
| `gibrish > output.txt` | an empty file; the error is not output |
| `gibrish &2> output.txt` | the lone `&` sent the command into the background, and `2> output.txt` became a second, empty command that only made an empty file |
| `gibrish &>2` | both streams into a new file named 2 |
| `gibrish 1&>2` | the same, with 1 passed to the command as a word |
| `gibrish &> output.txt` | the error in the file; this is the one |

The file named 2 surprises everyone the first time. The manual explains it. Bash has two ways to send both streams to a file, `&>word` and `>&word`, and only the second treats a number as a stream. For `>&word` the manual adds that "word may not expand to a number or -", because a number there points at another stream [1]. In `&>2`, the 2 is simply a file name.

The forms that work are short. `2>` sends only the errors, and `&>` sends both. The manual calls `&>` the preferred form and says it is "semantically equivalent to >word 2>&1" [1]. You will see the long form in many scripts. Read it aloud as "output to the file, then errors to wherever output goes".

## Order Matters

That long form hides one trap. The manual warns that "the order of redirections is significant" and gives the example in two lines [1].

```
ls > dirlist 2>&1
ls 2>&1 > dirlist
```

The first sends both streams to the file. The second sends only the output there. Its `2>&1` came first, at a moment when output still meant the screen, so the errors were pointed at the screen and stay there. The shell works from left to right, one arrow at a time.

## Into the Void

One more you will meet everywhere.

```
find / -name passwd 2> /dev/null
```

`/dev/null` is one of the character devices from lesson 2.1. Its manual says that "data written to the /dev/null and /dev/zero special files is discarded" (Linux man-pages, null(4)) [2]. `2> /dev/null` throws the errors away, here the hundreds of "Permission denied" lines that `find` meets in folders you may not read. Use it when you have read those errors once and know you do not need them. Hiding errors you have never looked at is how a real problem stays invisible.

## If It Was Not Written Down

Redirection has one more use, and investigators lean on it daily. Someone who examines a machine has to show later what they ran and what it said. If it was not written down, it did not happen.

`tee` does both at once. Its manual describes it as a command to "copy standard input to each FILE, and also to standard output", and `-a` tells it to "append to the given FILEs, do not overwrite" (GNU coreutils, tee(1)) [3].

```
date -u | tee -a notes.txt
id | tee -a notes.txt
```

The answer shows on the screen and lands in the notes. `date -u` stamps the notes in UTC, so nobody has to argue later about time zones. Never use `tee` without `-a` on your notes, since one forgotten letter would wipe them.

## Exercises

Allow fifteen minutes.

1. Save `dpkg -l` into a file and count its lines with `wc -l <`.
2. Write two lines into `notes.txt` with `>` and `>>`, then overwrite it with `>`.
3. Run a command that does not exist with `>`, then with `2>`, then with `&>`. Look at each file.
4. Find which of your tries made a file with a strange name, and remove it.
5. Start a notes file with `date -u | tee -a notes.txt` and add the output of three commands to it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. `notes.txt` holds ten lines. You run `echo hi > notes.txt`. What is in it now?
   <details><summary>Answer</summary>One line, hi. One arrow overwrites, two arrows add.</details>
2. Which line saves only the error messages of a command?
   <details><summary>Answer</summary>`cmd 2> err.txt`. 2 is the number of the error stream.</details>
3. After `gibrish &>2`, a file called 2 has appeared. Why?
   <details><summary>Answer</summary>In the `&>` form, the word after the arrow is always a file name, so both streams went into a file called 2.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. One arrow writes, two arrows add, and a 2 in front catches the errors. In the next lesson we meet the special rights beyond r, w and x.

## References

1. GNU Bash, "bash(1): GNU Bourne-Again SHell," section Redirection, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. Linux man-pages project, "null(4): data sink," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
3. GNU coreutils, "tee(1): read from standard input and write to standard output and files," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
