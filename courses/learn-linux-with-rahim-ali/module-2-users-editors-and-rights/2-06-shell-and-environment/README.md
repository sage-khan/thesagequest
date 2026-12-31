# 2.6 The shell and its environment

*The values your terminal carries with it, and the dollar sign that reads them*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
unset name
```

## Two shells

The oldest Unix shell is called sh. Bash came later, as a much bigger sh, and it is the shell you log in with on Ubuntu.

**Two shells**

| Name | What it is |
|---|---|
| sh | the old Unix shell. On Ubuntu, /bin/sh is dash, a small and fast sh |
| bash | the Bourne Again Shell, sh with much more. Your login shell |

Your login shell is kept in a variable called SHELL. echo prints it.

```bash
echo $SHELL
```

Slash bin slash bash. And slash bin slash sh still exists. On Ubuntu it points to dash, a small, fast sh that runs system scripts.

```bash
ls -l /bin/sh
```

## echo and variables

echo repeats whatever you give it. Text comes back as text.

```bash
echo My name is Rahim
```

With a dollar sign in front of a name, echo prints the value instead.

```bash
echo $HOME $USER
```

These are environment variables. They are set when you log in, and every program you start can read them.

> **An environment variable is a name with a value that every program you start can read**  
> SHELL, HOME, USER and PATH are set when you log in. The dollar sign asks for the value.

## Capitals count

Rahim told his class that small letters work too. Let us try.

```bash
echo "[$shell]"
```

Empty brackets. Linux keeps capitals and small letters apart, so shell in small letters is simply another variable, and nobody has set it.

> **$SHELL and $shell are two different variables**  
> Linux keeps capitals and small letters apart. The second one is simply empty. Capitals are the habit for environment variables; small letters are left for your own.

His real point stands. Capitals are the habit for environment variables, so you can tell them apart at once. For your own variables, use small letters. Make one. name equals Rahim, with no spaces around the equals sign.

```bash
name=Rahim
echo "My teacher is $name"
```

The dollar sign reads it back, even inside a sentence.

## PATH

One more variable does a lot of quiet work. PATH.

```bash
echo $PATH
```

A list of folders, separated by colons. When you type a command, bash looks through these folders in this order until it finds the program.

> **PATH is the list of folders where the shell looks for programs**  
> Type ls, and bash searches these folders in order, separated by colons, until it finds /usr/bin/ls.

That is why L S works from anywhere. It lives in slash usr slash bin, and that folder is on the list.

## Where the environment is set

These values do not appear from nowhere. A few files set them each time a shell starts.

> **Every new terminal runs ~/.bashrc, and every login runs ~/.profile**  
> That is where your settings live, and where an intruder adds a line to come back. MITRE ATT&CK T1546.004. Compare them with a clean copy.

A dollar sign reads a value. In the next lesson we put users into groups and give files their owners.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Print your name with echo.
2. Print $SHELL, $HOME and $USER.
3. Print $shell in small letters. What comes back?
4. Make your own variable with name=..., then print it inside a sentence.

## Check yourself

1. This prints an empty line. Why?

   ```
   echo $shell
   ```

   - the shell is broken
   - names are case-sensitive, and shell in small letters is not set
   - echo needs sudo
   - you must use bash -c

   <details><summary>Answer</summary>names are case-sensitive, and shell in small letters is not set. $SHELL in capitals holds the value. $shell is another name.</details>

2. You type this. Where does bash look for the program?

   ```
   ls
   ```

   - in your home folder
   - in every folder of the disk
   - in the folders listed in PATH
   - in /etc

   <details><summary>Answer</summary>in the folders listed in PATH. In order, until it finds one.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- POSIX.1-2024, Base Definitions, chapter 8, Environment Variables
- bash manual, Shell Variables and PATH

---

Previous: [2.5 Inside the file of users](../../module-2-users-editors-and-rights/2-05-inside-the-file-of-users/) · Next: [2.7 Groups and ownership](../../module-2-users-editors-and-rights/2-07-groups-and-ownership/)
