# 2.2 Text editors: nano and vi

*Linux keeps its settings in text files, so the first tool you need is an editor*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Settings in text files

Windows keeps most of its settings in one central database, the registry. Linux works differently. Its settings live in plain text files.

So when you change a setting on a Linux server, you are editing a file. That is why the editor is one of the first tools to learn. In the terminal there are two that you find almost everywhere, nano and vi. On the desktop, GNOME has Text Editor, and KDE has Kate.

**Four editors you will meet**

| Editor | Where |
|---|---|
| nano | in the terminal, easy to start with |
| vi, vim | in the terminal, on every Unix-like system, even the smallest |
| Text Editor | the graphical editor of GNOME, the Ubuntu desktop |
| Kate | the graphical editor of KDE |

## nano

Let us start with nano. Open a new file called notes dot text. The bottom lines list the shortcuts. The little roof in front means the Ctrl key. Just type. To write the file, press Ctrl and O. nano asks for the name. Enter confirms it. And Ctrl and X leaves nano. There is our line. Rahim's class wondered what the M with a dash means in nano's list. It is the Alt key.

**The first editor in five keys**

| Keys | What they do |
|---|---|
| ^ | means the Ctrl key. ^X is Ctrl and X |
| M- | means the Alt key |
| Ctrl+O | write the file. Enter confirms the name |
| Ctrl+X | leave nano |
| Ctrl+G | help |

## vi and its two modes

Now the same file in vi. Type vi notes dot text. vi starts in Normal mode, also called command mode. Here every key is a command, not a letter. That is why beginners type a word and see strange things happen. The file is not read-only. The keys just mean something else.

**Two modes**

| Mode | What your keys do |
|---|---|
| Normal mode | every key is a command. vi starts here. Also called command mode |
| Insert mode | every key is text. Press i to enter it, Escape to leave it |

Press i, for insert. Now your keys are text. Small i starts where the cursor is. Capital I starts at the beginning of the line. To give a command again, press Escape. Then a colon. The cursor jumps to the last line and waits. Then w q, to write and then quit. Both changes are in the file.

## Getting out without saving

What if you made a mess and want to leave without saving? Open the file again and type something. Colon q alone refuses. vi will not throw away your changes without asking. Colon q with an exclamation mark leaves and forgets them. The file is as it was. Here is all the vi you need to begin.

**Enough to get out**

| You type | In Normal mode it |
|---|---|
| i | starts typing where the cursor is. I, at the start of the line |
| :w | writes the file |
| :wq or :x | writes and leaves |
| :q | leaves, if nothing has changed |
| :q! | leaves and throws the changes away |

One warning from his notes. Write w q, never q w. In the terminal, once you have quit, there is nothing left to save. Colon x also writes and quits, but it writes only when something has changed.

## What vi leaves behind

The editor vi also keeps a hidden copy of your changes while you work, so a crash does not lose them.

## Your turn

Now it is up to you. Write a file in nano. Add to it in vi. Leave once without saving, and once with saving, and check each time with cat.

A short check. You open a file in vi, type a word, and strange things happen. Why?

vi starts in Normal mode, where keys are commands. Press i first. And which command writes the file and leaves vi?

Colon w q, or colon x. Escape, colon, w, q. Say it a few times, and you will never be stuck in vi again. In the next lesson we copy, move and delete files.

## Your turn

1. Write two lines into a new file with nano and save it.
2. Open the same file with vi and add a word at the start of the first line.
3. Leave vi without saving with :q!, and check with cat that nothing changed.
4. Do it again, and this time save with :wq.

## Check yourself

1. You open a file in vi and type a word. Strange things happen. Why?

   - the file is read-only
   - vi starts in Normal mode, where keys are commands
   - vi needs sudo
   - the keyboard is wrong

   <details><summary>Answer</summary>vi starts in Normal mode, where keys are commands. Press i first. Then your keys are text.</details>

2. Which command writes the file and leaves vi?

   - :qw
   - :q!
   - :wq
   - Ctrl+X

   <details><summary>Answer</summary>:wq. :wq, or :x. :q! leaves without saving, and Ctrl+X belongs to nano.</details>

## Sources

- man nano (^ is Ctrl, M- is Alt or Meta)
- vim help, intro.txt: Normal mode, also known as command mode
- vim help, editing.txt: :wq, :x, :q!
