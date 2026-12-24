# 2.9 Redirection: output into files

*You do not need to open a file to write into it*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Output into a file

Rahim told his class you do not need to open a file to write into it. His own history from that day shows how. First, the list of every installed package, into a file. Nothing on the screen. The arrow sent it all into packages dot text. The arrow can point the other way too. Here the file goes into the program, and W C -l counts its lines.

## One arrow or two

One arrow writes a new file, and two arrows add to the end of the file. Two lines. Now one arrow again. Only three is left. One arrow throws away what was there before, without asking. Be careful with it on files you care about.

## Where errors go

A program has three streams. Input, numbered zero, output, numbered one, and errors, numbered two. Output and errors both show on your screen, but they are separate.

**Three streams**

| Number | Stream |
|---|---|
| 0 | standard input, what a program reads. Your keyboard |
| 1 | standard output, the normal answer. Your screen |
| 2 | standard error, the error messages. Also your screen |

In his class, Rahim typed a command that does not exist and sent it into a file. The error still came to the screen, and the file is empty. The arrow only caught stream one, and there was no output. He tried a few spellings next. One of them was this. There is now a file called two. Bash read the two as a file name and sent everything there. The ones that work are two arrow, for errors only, and ampersand arrow, for both. The error is in the file.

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

## Notes as you go

Redirection has one more use. Someone who investigates a machine has to show later what they ran and what it said.

## Your turn

Now it is up to you. Save a list into a file, count it, write and add lines, and try the error stream with each sign.

A short check. notes dot text holds ten lines, and you run echo hi with one arrow. What is in it now?

One line, hi. And which line saves only the error messages?

Two arrow. One arrow writes, two arrows add. In the next lesson, the special rights beyond r, w and x.

## Your turn

1. Save dpkg -l into a file and count its lines with wc -l <.
2. Write two lines into notes.txt with > and >>, then overwrite it with >.
3. Run a command that does not exist with >, then with 2>, then with &>. Look at each file.
4. Find which of your tries made a file with a strange name.

## Check yourself

1. notes.txt holds ten lines. You run this. What is in it now?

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

## Sources

- bash manual, REDIRECTION: >, >>, <, 2>, &>, 2>&1
- Rahim Ali, command history of the class, InstructorWork
