# 3.8 Make the shell your own

*Shortcuts that stay, and commands you never type twice*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## A hidden file

Every bash window starts by reading a file in your home folder. Its name begins with a dot, so plain ls hides it. Dot bash r c. It belongs to you. His notes open it with sudo nano, but no sudo is needed here, and the sign in front of the slash is a tilde, your home. Your settings live in a hidden file in your home folder.

His notes say zsh and fish files are always there too. They are not. Each shell reads its own file, and it appears only once that shell is installed or you make it.

**Each shell reads its own file**

| Shell | Its file |
|---|---|
| bash | ~/.bashrc |
| zsh | ~/.zshrc |
| fish | ~/.config/fish/config.fish |
| a new user | gets a copy of /etc/skel/.bashrc |

## Aliases

An alias is a short name for a longer command. Ubuntu already gives you a few. His slides make one without quotes. Watch. The space split it. ll became plain ls, and bash complained about -l.

With quotes it works. Make one more, c for clear. But a new bash has never heard of it. An alias typed at the prompt lives only in this window. To keep it, put the line at the end of dot bash r c. Two arrows add to the file, while one would wipe it. Now every new window knows c. source reads the file again in the window you already have.

## History

Bash remembers what you type. history shows the list with numbers, and the newest is last, not first as his slides say. Two exclamation marks run the last command again. An exclamation mark with a number runs that one. A command typed with a space in front stays out of the list. That works on Ubuntu, because the dot bash r c file there asks for it. Five ways to use it.

**History in short**

| You type | What happens |
|---|---|
| history | every command of this shell, newest last |
| !! | the last command again |
| !594 | command number 594 again |
| the Up key | steps back through the list |
| a space, then a command | kept out of the list, on Ubuntu |

His slides call the file dot history. Its name is dot bash underscore history, and bash writes it when the window closes.

## A history with times

While you are changing your shell, add one line that helps on the day something goes wrong.

## Your turn

Now make the shell your own.

A short check. alias ll equals ls -l, without quotes. What does ll do after that?

It is plain ls, and bash complains about -l. In the output of history, where is the command you typed last?

It is always on the very last line. Type it once, keep it in dot bash r c. Next, finding files.

## Your turn

1. Find the aliases Ubuntu already gives you in ~/.bashrc.
2. Make an alias c for clear, and check it with type.
3. Make it stay, and prove that a new bash knows it.
4. Run the last command again with !!.
5. Type a command with a space in front and look for it in history.

## Check yourself

1. What does the new alias run after this line?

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

## Sources

- bash manual: HISTFILE, HISTCONTROL, INVOCATION; zsh manual: Files; fish manual: Configuration files; his Basics 7, 8, 15
