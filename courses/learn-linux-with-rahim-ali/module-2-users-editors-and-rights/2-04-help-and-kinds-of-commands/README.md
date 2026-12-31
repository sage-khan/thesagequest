# 2.4 Help, man pages and kinds of commands

*When there is no Google, ask the system itself*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## What a file really is

Rahim liked to say that every file has a signature. The name at the end, dot doc or dot text, does not decide what is inside.

![A .doc name, but the file command reads the content and finds plain text. And /usr/bin/ls is a link, into the coreutils written in Rust that Ubuntu 26.04 uses.](images/help-07-file.png)

*A .doc name, but the file command reads the content and finds plain text. And /usr/bin/ls is a link, into the coreutils written in Rust that Ubuntu 26.04 uses.*

Here a plain text file was copied under a dot doc name. The file command reads the content and still says text. The same command looks at L S itself. On this Ubuntu it is a link, pointing to the new version of the basic commands, written in the Rust language.

## Ways to ask for help

You already know man. There are three more ways to ask, and each answers a different question.

**Four ways to ask**

| You type | You get |
|---|---|
| man ls | the manual page of a program |
| info ls | the GNU manual, longer, with links |
| whatis ls | one line from the manual |
| help cd | help on a command that is built into bash |

The command info opens the GNU manual, which is longer than the man page and has links inside it. The arrows move, Enter follows a link, and the letter q leaves.

![info ls opens the GNU manual of ls. Arrows to move, Enter on a link, q to leave.](images/help-06-info.png)

*info ls opens the GNU manual of ls. Arrows to move, Enter on a link, q to leave.*

## Five kinds of command

Not everything you type is a program. Bash knows five kinds of command.

**Five kinds of command**

| Kind | What it is |
|---|---|
| file | a program on the disk, such as /usr/bin/ls |
| alias | a short name for a longer command |
| builtin | a command inside bash itself, such as cd |
| function | a few commands saved under one name |
| keyword | a word of the bash language, such as if |

Rahim named four of them. The fifth is the keyword, a word of the bash language itself, such as if. To find out which kind a name is, ask the command type.

![cd and pwd are built into bash. ls is an alias, because Ubuntu adds --color=auto for you. if is a keyword of the bash language.](images/help-01-type.png)

*cd and pwd are built into bash. ls is an alias, because Ubuntu adds --color=auto for you. if is a keyword of the bash language.*

cd and pwd are built into bash. L S is an alias. Ubuntu adds the colours for you. And if is a keyword of the shell.

## Where things are

which tells you where a program lives on the disk.

![which finds the program on the disk. For cd it finds nothing. There is no cd file to find.](images/help-02-which.png)

*which finds the program on the disk. For cd it finds nothing. There is no cd file to find.*

For cd it finds nothing. His notes said the shell's commands are in the home folder. They are not. A builtin lives inside the bash program itself, so there is no file to find. whatis gives one line about a command, taken from its manual page.

![One line each, taken from the manual pages.](images/help-03-whatis.png)

*One line each, taken from the manual pages.*

## When man has nothing

Now try the manual page of cd.

![No manual entry for cd.](images/help-04-mancd.png)

*No manual entry for cd.*

No manual entry. cd has no man page, because it is part of bash. For those commands, ask help. help cd, and bash describes its own command.

![With help cd, bash describes its own command.](images/help-05-helpcd.png)

*With help cd, bash describes its own command.*

His point was simple. If you have no Google, the system can still answer you, if you know how to ask.

## Trust, but ask type

Type has one more use. On a machine someone else may have changed, it tells you what a familiar name really runs.

> **On a machine you do not trust, ask type what a name really runs**  
> An alias, or a program put in a folder earlier in PATH, can take over a familiar name such as ls or sudo. MITRE ATT&CK T1574.007.

Ask the system first. In the next lesson we open the file that holds every user.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Run type on cd, ls, echo and if.
2. Run which on ls and on cd. Why does cd give nothing?
3. Run whatis on three commands you know.
4. Read help cd, then open info ls and leave it with q.

## Check yourself

1. type cd says it is a shell builtin. Where does cd live?

   - in your home folder
   - in /usr/bin
   - inside the bash program
   - in /etc

   <details><summary>Answer</summary>inside the bash program. That is why which cd finds nothing, and help cd works where man cd does not.</details>

2. man cd says there is no manual entry. What do you try?

   - help cd
   - which cd
   - info bash cd
   - sudo man cd

   <details><summary>Answer</summary>help cd. help explains the commands built into bash.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Help beyond the manual pages](../reading/help-beyond-the-manual.md) (reading)

## Sources

- bash manual, type: alias, keyword, function, builtin or file
- man whatis, man which, man info, man file

---

Previous: [2.3 Copy, move and delete](../../module-2-users-editors-and-rights/2-03-copy-move-delete/) · Next: [2.5 Inside the file of users](../../module-2-users-editors-and-rights/2-05-inside-the-file-of-users/)
