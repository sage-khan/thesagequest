# A Shell That Remembers You

*An article to go with lesson 3.8 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim gave three of his short lessons to the same small file, the one bash reads every time it opens a window. In it live your aliases, your history settings and anything else you want every terminal to know. The lesson has no live chapter, so it is built from those three lessons and from my own notes of the day, which open the file with `cat ~/.bashrc` and then with `sudo nano !/.bashrc`. That second line holds two mistakes in seven characters, and both teach something.

## The File Every Window Reads

```
ls -a ~ | grep bash
ls -l ~/.bashrc
```

The name starts with a dot, so a plain `ls` hides it, and `-a` shows it. The `!` in my notes was a typo for `~`, the sign for your home folder. And no `sudo` is needed, because `ls -l` shows that you own the file. Opening your own settings as root is a habit worth dropping early, since a file that root creates in your home folder belongs to root, and then you cannot change it yourself.

The bash manual says exactly when the file is read. "When an interactive shell that is not a login shell is started, bash reads and executes commands from /etc/bash.bashrc and ~/.bashrc" (GNU Bash, bash(1)) [1]. Every terminal window you open on the desktop is such a shell. A login over SSH is a login shell, which reads `~/.profile` instead, and on Ubuntu `~/.profile` in turn reads `~/.bashrc`, so your settings reach you there as well.

```
grep -n bashrc ~/.profile
```

My notes also said that zsh and fish files are "always available" in the home folder. They are not. Each shell reads its own file, zsh `~/.zshrc` and fish `~/.config/fish/config.fish`, and none of them exists until that shell is installed or you make the file. A new user gets a copy of `/etc/skel/.bashrc`, which is why every account on Ubuntu starts with the same settings.

## Aliases

An alias is a short name for a longer command, and Ubuntu's own file already makes a few.

```
grep -n "^alias\|^ *alias" ~/.bashrc
```

`ll` is `ls -alF`, `la` is `ls -A` and `l` is `ls -CF`, and `ls` itself is quietly an alias for `ls --color=auto`, which is why your listings come out in colour. Rahim's slides made one without quotes.

```
alias ll=ls -l
type ll
```

Bash split the line at the space, made `ll` plain `ls`, and complained with "alias: -l: not found". Single quotes keep the whole command together.

```
alias ll='ls -l'
alias c='clear'
type c
```

Two more tools belong with aliases. `unalias c` removes one, and a backslash in front of a name, as in `\ls`, runs the real command and skips the alias for that one time.

An alias cannot take an argument in the middle. The manual says it plainly, "There is no mechanism for using arguments in the replacement text. If arguments are needed, use a shell function" [1]. Here is one that makes a folder and moves into it.

```
mkcd() { mkdir -p "$1" && cd "$1"; }
mkcd ~/projects/demo
pwd
```

Lesson 3.4 built functions in scripts. The same function in `~/.bashrc` is there in every window.

## Making It Stay

An alias typed at the prompt lives only in that window. A new bash has never heard of it.

```
bash -ic 'type c'
```

To keep it, add the line to the end of the file, with two arrows, since one arrow would replace the whole file with that single line.

```
echo "alias c='clear'" >> ~/.bashrc
bash -ic 'type c'
source ~/.bashrc
```

`source` reads the file again in the window you already have. The end of Ubuntu's file also reads `~/.bash_aliases` when it exists, and its comment suggests keeping your own aliases there. That is a tidy habit, because you can then copy one small file to every machine you use.

## History

Bash keeps the commands you type. `history` lists them with numbers, oldest first and newest last, which is the opposite of what Rahim's slide said.

```
history | tail -5
!!
!$
```

`!!` runs the last command again. The manual calls it a synonym for `!-1` [1]. `!` with a number runs that entry, and `!$` stands for the last word of the previous command, handy after `mkdir` when you want to `cd` into the same folder. Control and R searches back through the list as you type, which on a busy day saves more time than any alias.

On Ubuntu, a command typed with a space in front of it stays out of the list. That is not a rule of bash itself but of Ubuntu's file, which sets `HISTCONTROL=ignoreboth`. The manual explains the value as "shorthand for ignorespace and ignoredups", so lines beginning with a space are not saved and a command repeated straight after itself is saved once [1].

```
grep -n HISTCONTROL ~/.bashrc
```

The list lives in memory while the shell runs, and goes to the file `~/.bash_history` when the shell exits. My notes called the file `.history`, which it is not. Ubuntu keeps 1000 commands in memory and 2000 in the file, through `HISTSIZE` and `HISTFILESIZE` in the same `~/.bashrc`, and `shopt -s histappend` makes each window add to the file instead of overwriting what another window wrote.

## A History With Times

One more line makes your history useful on a bad day.

```
echo "export HISTTIMEFORMAT='%F %T '" >> ~/.bashrc
source ~/.bashrc
history | tail -3
```

Now every entry shows its date and time. The manual adds the part that matters, that when this variable is set, "time stamps are written to the history file so they may be preserved across shell sessions" [1]. In the file they appear as comment lines with a `#` and the number of seconds since 1970.

## History as Evidence

Investigators read `~/.bash_history` early, and so do intruders, which is why it must be read with care. Three facts from this lesson limit what it can prove. A command typed with a leading space is not there at all on Ubuntu. The file is written when the shell exits, so a session that is still open, or one that was killed, may never reach it. And the manual notes that if `HISTFILE` is unset, "the command history is not saved when a shell exits" [1]. MITRE ATT&CK lists exactly that, `unset HISTFILE`, and `export HISTFILESIZE=0` among the ways attackers keep their commands out of the record (MITRE, T1690) [2]. An empty or short history is therefore a finding to explain, not a proof that nothing happened. The time stamps help only if `HISTTIMEFORMAT` was set before the commands were typed.

## Exercises

Allow twenty minutes.

1. List the aliases that Ubuntu's `~/.bashrc` already makes, and run `type ls` to see the alias behind your coloured listings.
2. Make `alias ll=ls -l` without quotes, read the error, then make it correctly and check it with `type`.
3. Make an alias `c` for `clear` that every new window knows, and prove it with `bash -ic 'type c'`.
4. Write the function `mkcd` into `~/.bashrc`, open a new window and use it.
5. Type `echo secret` with a space in front, then `echo visible` without one, and look for both in `history`.
6. Add `HISTTIMEFORMAT` to `~/.bashrc`, run three commands, close the window, and read the end of `~/.bash_history` with `tail`.
7. Copy `/etc/skel/.bashrc` over your own file to start clean again, and `source` it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does the alias run after `alias ll=ls -l`?
   <details><summary>Answer</summary>Plain ls. Without quotes the space splits the line, the alias gets only ls, and bash complains about -l.</details>
2. Why does `nano ~/.bashrc` need no sudo?
   <details><summary>Answer</summary>The file belongs to you, in your own home folder.</details>
3. A user's `~/.bash_history` is empty. Does that prove the account typed nothing?
   <details><summary>Answer</summary>No. A leading space, an open or killed shell, or an unset HISTFILE all keep commands out of the file.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Your file, your aliases, your history with its times. In the next lesson we find files anywhere on the disk.

## References

1. GNU Bash, "bash(1): GNU Bourne-Again SHell," sections INVOCATION, ALIASES, Shell Variables (HISTCONTROL, HISTFILE, HISTTIMEFORMAT) and HISTORY EXPANSION, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.
2. MITRE ATT&CK, "Prevent Command History Logging," Technique T1690, Enterprise, https://attack.mitre.org/techniques/T1690/ (the old address of T1562.003 now leads there). Accessed 31 December 2026.

*Dedicated to my late mentor Rahim Ali.*
