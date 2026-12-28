# 2.6 The shell and its environment

*The values your terminal carries with it, and the dollar sign that reads them*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Two shells

The oldest Unix shell is called sh. Bash came later, as a much bigger sh, and it is the shell you log in with on Ubuntu.

**Two shells**

| Name | What it is |
|---|---|
| sh | the old Unix shell. On Ubuntu, /bin/sh is dash, a small and fast sh |
| bash | the Bourne Again Shell, sh with much more. Your login shell |

Your login shell is kept in a variable called SHELL. echo prints it. Slash bin slash bash. And slash bin slash sh still exists. On Ubuntu it points to dash, a small, fast sh that runs system scripts.

## echo and variables

echo repeats whatever you give it. Text comes back as text. With a dollar sign in front of a name, echo prints the value instead. These are environment variables. They are set when you log in, and every program you start can read them.

## Capitals count

Rahim told his class that small letters work too. Let us try. Empty brackets. Linux keeps capitals and small letters apart, so shell in small letters is simply another variable, and nobody has set it.

His real point stands. Capitals are the habit for environment variables, so you can tell them apart at once. For your own variables, use small letters. Make one. name equals Rahim, with no spaces around the equals sign. The dollar sign reads it back, even inside a sentence.

## PATH

One more variable does a lot of quiet work. PATH. A list of folders, separated by colons. When you type a command, bash looks through these folders in this order until it finds the program.

That is why L S works from anywhere. It lives in slash usr slash bin, and that folder is on the list.

## Where the environment is set

These values do not appear from nowhere. A few files set them each time a shell starts.

## Your turn

Now it is up to you. Print your name, your shell, your home folder, then try the small letters, and make a variable of your own.

A short check. echo dollar shell, in small letters, prints an empty line. Why?

Names are case-sensitive. That one is not set. And where does bash look for the program when you type L S?

In the folders listed in PATH. A dollar sign reads a value. In the next lesson we put users into groups and give files their owners.

## Your turn

1. Print your name with echo.
2. Print $SHELL, $HOME and $USER.
3. Print $shell in small letters. What comes back?
4. Make your own variable with name=..., then print it inside a sentence.

## Check yourself

1. This prints an empty line. Why?

   - the shell is broken
   - names are case-sensitive, and shell in small letters is not set
   - echo needs sudo
   - you must use bash -c

   <details><summary>Answer</summary>names are case-sensitive, and shell in small letters is not set. $SHELL in capitals holds the value. $shell is another name.</details>

2. You type this. Where does bash look for the program?

   - in your home folder
   - in every folder of the disk
   - in the folders listed in PATH
   - in /etc

   <details><summary>Answer</summary>in the folders listed in PATH. In order, until it finds one.</details>

## Sources

- POSIX.1-2024, Base Definitions, chapter 8, Environment Variables
- bash manual, Shell Variables and PATH
