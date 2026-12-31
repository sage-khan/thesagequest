# 3.8 Make the shell your own

*Shortcuts that stay, and commands you never type twice*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cp /etc/skel/.bashrc ~/.bashrc; source ~/.bashrc; unalias c 2>/dev/null; cd; history -c
```

## A hidden file

Every bash window starts by reading a file in your home folder. Its name begins with a dot, so plain ls hides it.

```bash
ls -a ~ | grep bash
```

Dot bash r c. It belongs to you. His notes open it with sudo nano, but no sudo is needed here, and the sign in front of the slash is a tilde, your home.

```bash
ls -l ~/.bashrc
```

Your settings live in a hidden file in your home folder.

> **Your settings live in a hidden file in your home folder**  
> ~/.bashrc. Every new bash window reads it. It belongs to you, so nano ~/.bashrc needs no sudo.

His notes say zsh and fish files are always there too. They are not. Each shell reads its own file, and it appears only once that shell is installed or you make it.

**Each shell reads its own file**

| Shell | Its file |
|---|---|
| bash | ~/.bashrc |
| zsh | ~/.zshrc |
| fish | ~/.config/fish/config.fish |
| a new user | gets a copy of /etc/skel/.bashrc |

## Aliases

An alias is a short name for a longer command. Ubuntu already gives you a few.

```bash
grep -n "alias l" ~/.bashrc
```

His slides make one without quotes. Watch.

```bash
alias ll=ls -l
type ll
```

The space split it. ll became plain ls, and bash complained about -l.

> **An alias with a space needs quotes**  
> Without quotes, bash stops at the space and complains about the rest. Put the whole command in single quotes.

With quotes it works. Make one more, c for clear.

```bash
alias ll='ls -l'
alias c='clear'
type c
```

But a new bash has never heard of it. An alias typed at the prompt lives only in this window.

```bash
bash -ic 'type c'
```

To keep it, put the line at the end of dot bash r c. Two arrows add to the file, while one would wipe it.

```bash
echo "alias c='clear'" >> ~/.bashrc
bash -ic 'type c'
```

Now every new window knows c. source reads the file again in the window you already have.

```bash
source ~/.bashrc
```

## History

Bash remembers what you type. history shows the list with numbers, and the newest is last, not first as his slides say.

```bash
history | tail -5
```

Two exclamation marks run the last command again. An exclamation mark with a number runs that one.

```bash
!!
```

A command typed with a space in front stays out of the list.

```bash
echo secret
history | tail -3
```

That works on Ubuntu, because the dot bash r c file there asks for it.

```bash
grep -n HISTCONTROL ~/.bashrc
```

Five ways to use it.

**History in short**

| You type | What happens |
|---|---|
| history | every command of this shell, newest last |
| !! | the last command again |
| !594 | command number 594 again |
| the Up key | steps back through the list |
| a space, then a command | kept out of the list, on Ubuntu |

His slides call the file dot history. Its name is dot bash underscore history, and bash writes it when the window closes.

> **When bash closes, the list goes to ~/.bash_history**  
> Ubuntu keeps 1000 commands in memory and 2000 in the file (HISTSIZE and HISTFILESIZE in ~/.bashrc). The space trick works because ~/.bashrc sets HISTCONTROL=ignoreboth.

## A history with times

While you are changing your shell, add one line that helps on the day something goes wrong.

> **One line in ~/.bashrc gives every command in your history a time**  
> With export HISTTIMEFORMAT='%F %T ' in it, bash writes the time of each command into the history file, which turns it into a timeline.

Type it once, keep it in dot bash r c. Next, finding files.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find the aliases Ubuntu already gives you in ~/.bashrc.
2. Make an alias c for clear, and check it with type.
3. Make it stay, and prove that a new bash knows it.
4. Run the last command again with !!.
5. Type a command with a space in front and look for it in history.

## Check yourself

1. What does the new alias run after this line?

   ```
   alias ll=ls -l
   ```

   - ls -l
   - ls, after an error
   - nothing
   - ls -alF

   <details><summary>Answer</summary>ls, after an error. Without quotes the space splits the line. The alias gets only the first word, and bash complains about the rest.</details>

2. In the output of history, where is the command you typed last?

   - on the first line
   - on the last line
   - in ~/.history
   - nowhere until you log out

   <details><summary>Answer</summary>on the last line. Newest last. The file on the disk is ~/.bash_history, written when bash closes.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- bash manual: HISTFILE, HISTCONTROL, INVOCATION; zsh manual: Files; fish manual: Configuration files; his Basics 7, 8, 15

---

Previous: [3.7 Chaining commands and jobs](../../module-3-software-and-scripts/3-07-chaining-and-jobs/) · Next: [3.9 Finding files](../../module-3-software-and-scripts/3-09-finding-files/)
