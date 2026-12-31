# 2.4 Help, man pages and kinds of commands, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop.

1. `cp t.txt t.doc` and `file t.txt t.doc` printed "ASCII text" for both. `file` reads the content, not the name, so the ending fools nobody but people.
2. cd is a shell builtin, ls is `/usr/bin/ls` (or an alias in an interactive terminal), echo is a shell builtin, and if is a shell keyword.
3. `which ls` prints `/usr/bin/ls`. `which cd` prints nothing and exits with 1, because which looks only for files in the folders of PATH, and cd is part of bash, not a file.
4. `whatis ls cp date` gave "list directory contents", "copy files and directories" and "print or set the system date and time", the one-line descriptions from the top of each manual page.
5. `help cd` explains the builtin and its options such as `-P`, since builtins have no manual page of their own. `info ls` opens the coreutils manual at ls; `q` leaves.
6. `type -a ls` listed `/usr/bin/ls` and `/bin/ls`, two places, which are one file, since `/bin` is a link to `/usr/bin`. In an interactive terminal the alias appears first, making three lines.
