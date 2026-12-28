# 3.5 Running your own scripts

*From a few lines in a file to a command of your own*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## A script of our own

Today everything we learned goes into a file. Rahim's first script printed numbers in a loop. The first line, hash and exclamation mark, names the program that will read the file. Here it is bash.

Save with Ctrl and O, leave with Ctrl and X.

## Allowed to run

Dot slash means this folder. Try to run it. Permission denied. A new file has no x. You can still hand it to bash. Five numbers. Now give yourself the right to run it.

## A command for everyone

Why can you type ls from any folder, but not rolls? Because bash looks for commands in the folders of PATH. slash user slash local slash bin is in that list and is empty on a fresh system. It is there for your own commands. He copied his script into it with sudo. Refused, exactly as in his class. The copy belongs to root, and only root has x. You fall under others, with read only. Seven five five, and it runs for everyone. He warned against seven seven seven. On a web server, that lets every account on the machine write into your files, the web server's own account too.

**From a file to a command**

| You type | Why |
|---|---|
| bash rolls.sh | bash reads it, no permission to run needed |
| chmod u+x rolls.sh | now you may run it yourself |
| ./rolls.sh | the dot slash means: this folder |
| sudo cp rolls.sh /usr/local/bin/rolls | a folder in PATH, owned by root |
| sudo chmod 755 /usr/local/bin/rolls | everyone may read and run it |
| rolls | a command, from any folder |

## How random is random

A student asked where the numbers come from. He guessed the temperature of the processor. Let us test it. The same two numbers. RANDOM is a formula. Give it the same seed and the same sequence comes back.

## Scripts and programs

He also opened files in slash user slash bin with nano and found strange symbols. Those are compiled programs, made for the processor, not for people. Do not save anything there. Some files there are scripts, though. Look at the first line of debconf. Perl reads it. His notes called slash user slash bin slash perl a Perl script. It is the other way round. perl is the compiled program that reads Perl scripts.

**Script or program?**

| File | What it is |
|---|---|
| /usr/bin/debconf | a script. Its first line is #!/usr/bin/perl |
| /usr/bin/perl | a compiled program that reads Perl scripts |
| /usr/bin/ls | compiled, so an editor shows strange symbols |

To look inside a compiled program, he named Ghidra, a reverse engineering tool from the American NSA. C plus plus, unlike a script, is compiled into such a program before it runs.

## A script with a purpose

Your own scripts can do serious work. Here is one investigators rely on.

## Your turn

Now it is up to you. Write the script, run it three ways, put it in PATH, and test the random numbers.

A short check. After sudo cp, the copy shows r w x, r, r, owned by root. Can you run it?

You cannot. Only the owner has x. And RANDOM equals forty two, then two numbers, twice. What do you see?

The same numbers both times. Write it, allow it, put it in PATH. Next, the tools that work on text.

## Your turn

1. Write rolls.sh in nano and run it with bash.
2. Make it executable and run it with ./rolls.sh.
3. Copy it to /usr/local/bin and make it run for every user.
4. Seed RANDOM with the same number twice and compare.
5. Read the first line of /usr/bin/debconf.

## Check yourself

1. After sudo cp, the copy shows this. You are not root. Can you run it?

   - yes, x is there
   - no, x is for the owner only
   - only with ./
   - only from your home

   <details><summary>Answer</summary>no, x is for the owner only. The owner, root, has x. You fall under others, with r only. 755 fixes it.</details>

2. You run this line twice in a row. What do you see?

   - two different numbers
   - the same number twice
   - 42 twice
   - an error

   <details><summary>Answer</summary>the same number twice. The same seed gives the same sequence.</details>

## Sources

- bash manual: RANDOM; man chmod; Ghidra README (github.com/NationalSecurityAgency/ghidra)
