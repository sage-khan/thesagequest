# 7.6 Building software from its source, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran the `nm -D` check of answer 3 on an Ubuntu 24.04 laptop. The build itself belongs in the virtual machine, and the rest describe what the lesson showed.

1. `sudo apt install build-essential git autoconf automake libncurses-dev`, then `git clone https://github.com/abishekvashok/cmatrix.git ~/src/cmatrix` and `git log -1 --format='%H %ad'`. The hash names the exact source you built, which matters when someone asks later what ran on the machine.
2. `autoreconf -i` makes `configure`, then `./configure --prefix=$HOME/.local`, `make` and `make install` put the program in `~/.local/bin`, without root.
3. If the link stops with "undefined reference to `waddnwstr'", look for the function. On our laptop `nm -D` found it once in `libncursesw.so.6` and not at all in `libncurses.so.6`, since the wide-character functions live in the `w` library. `./configure --prefix=$HOME/.local LIBS=-lncursesw` and `make` again fixes it.
4. `file ~/.local/bin/cmatrix` says "ELF 64-bit LSB pie executable", and "not stripped", since it keeps its symbol names. `strings ~/.local/bin/cmatrix | grep -i usage` finds the text of its help, which is how an investigator gets a first idea of an unknown program without running it.
