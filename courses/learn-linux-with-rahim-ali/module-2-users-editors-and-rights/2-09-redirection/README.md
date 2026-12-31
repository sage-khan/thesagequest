# 2.9 Redirection: output into files

*You do not need to open a file to write into it*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cd; rm -rf redirect; mkdir redirect; cd redirect
```

## Output into a file

Rahim told his class you do not need to open a file to write into it. His own history from that day shows how. First, the list of every installed package, into a file.

```bash
dpkg -l > packages.txt
```

Nothing on the screen. The arrow sent it all into packages dot text. The arrow can point the other way too. Here the file goes into the program, and W C -l counts its lines.

```bash
wc -l < packages.txt
```

## One arrow or two

One arrow writes a new file, and two arrows add to the end of the file.

```bash
echo one > notes.txt
echo two >> notes.txt
cat notes.txt
```

Two lines. Now one arrow again.

```bash
echo three > notes.txt
cat notes.txt
```

Only three is left. One arrow throws away what was there before, without asking. Be careful with it on files you care about.

## Where errors go

A program has three streams. Input, numbered zero, output, numbered one, and errors, numbered two. Output and errors both show on your screen, but they are separate.

**Three streams**

| Number | Stream |
|---|---|
| 0 | standard input, what a program reads. Your keyboard |
| 1 | standard output, the normal answer. Your screen |
| 2 | standard error, the error messages. Also your screen |

In his class, Rahim typed a command that does not exist and sent it into a file.

```bash
gibrish > output.txt
```

The error still came to the screen, and the file is empty. The arrow only caught stream one, and there was no output.

```bash
ls -l output.txt
```

He tried a few spellings next. One of them was this.

```bash
gibrish &>2
ls
```

There is now a file called two. Bash read the two as a file name and sent everything there. The ones that work are two arrow, for errors only, and ampersand arrow, for both.

```bash
gibrish 2> errors.txt
cat errors.txt
```

The error is in the file.

**His tries, and what the shell made of them**

| Typed | Result |
|---|---|
| gibrish > output.txt | an empty file. The error is not output |
| gibrish &>2 | both streams into a file named 2 |
| gibrish &> output.txt | the error in the file. This is the one |

## All the signs

Here they all are on one page.

**The signs**

| You write | It does |
|---|---|
| > file | output into the file. The old content is gone |
| >> file | output added to the end of the file |
| < file | the program reads the file instead of the keyboard |
| 2> file | only the errors into the file |
| &> file | output and errors together. The same as > file 2>&1 |

Ampersand arrow is short for arrow file, two arrow ampersand one. You will see the long form in many scripts. It means, send errors to wherever output goes. And one more you will meet everywhere. Two arrow slash dev slash null throws the errors away.

> **2> /dev/null throws the errors away**  
> The character device from lesson 2.1 swallows whatever is written to it. Use it when you have read the errors once and know you do not need them.

## Notes as you go

Redirection has one more use. Someone who investigates a machine has to show later what they ran and what it said.

> **If it was not written down, it did not happen**  
> An investigator sends output to the screen and the notes at once with date -u | tee -a notes.txt, then each command the same way. tee -a adds, it never overwrites.

One arrow writes, two arrows add. In the next lesson, the special rights beyond r, w and x.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Save dpkg -l into a file and count its lines with wc -l <.
2. Write two lines into notes.txt with > and >>, then overwrite it with >.
3. Run a command that does not exist with >, then with 2>, then with &>. Look at each file.
4. Find which of your tries made a file with a strange name.

## Check yourself

1. notes.txt holds ten lines. You run this. What is in it now?

   ```
   echo hi > notes.txt
   ```

   - eleven lines
   - one line, hi
   - nothing
   - an error

   <details><summary>Answer</summary>one line, hi. One sign overwrites. Two signs add.</details>

2. Which line saves only the error messages of a command?

   - cmd > err.txt
   - cmd >> err.txt
   - cmd 2> err.txt
   - cmd &>2 err.txt

   <details><summary>Answer</summary>cmd 2> err.txt. 2 is the number of the error stream.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- bash manual, REDIRECTION: >, >>, <, 2>, &>, 2>&1
- Rahim Ali, command history of the class, InstructorWork

---

Previous: [2.8 Permissions in letters and numbers](../../module-2-users-editors-and-rights/2-08-permissions/) · Next: [2.10 Special rights and access lists](../../module-2-users-editors-and-rights/2-10-special-rights-and-acls/)
