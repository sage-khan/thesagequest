# 3.8 Make the shell your own: answers to the exercises of the article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these in a fresh copy of Ubuntu's `/etc/skel/.bashrc` on an Ubuntu 24.04 machine.

1. `grep -n alias ~/.bashrc` shows `ls`, `grep`, `fgrep` and `egrep` made to use colour, `ll` as `ls -alF`, `la` as `ls -A`, `l` as `ls -CF`, and a long `alert` alias for notices after long commands. `type ls` answers that ls is aliased to `ls --color=auto`.

2. `alias ll=ls -l` prints "alias: -l: not found", and `type ll` then says ll is aliased to `ls`. With `alias ll='ls -l'`, `type ll` shows the whole command.

3. ```
   echo "alias c='clear'" >> ~/.bashrc
   bash -ic 'type c'
   ```

   Before the line is in the file, the new bash answers "type: c: not found". After it, the answer is that c is aliased to `clear`. Two arrows matter, since one would replace your whole `~/.bashrc` with this single line.

4. Add `mkcd() { mkdir -p "$1" && cd "$1"; }` to the end of `~/.bashrc`. In a new window, `mkcd ~/p/q` makes both folders and leaves you in `~/p/q`, as `pwd` shows. An alias could not do this, because the folder name has to go in two places.

5. `history | tail -3` shows `echo visible` but not `echo secret`. Ubuntu's file sets `HISTCONTROL=ignoreboth`, and a line that starts with a space is not saved.

6. After `export HISTTIMEFORMAT='%F %T '` is in `~/.bashrc`, `history` shows a date and time beside each command. In `~/.bash_history` each command now has a line above it such as `#1798688606`, the seconds since 1 January 1970. `date -d @1798688606` turns it back into a date, here 31 December 2026. The lines appear only once the window has closed, because bash writes the file when it exits.

7. `cp /etc/skel/.bashrc ~/.bashrc` and then `source ~/.bashrc`. Aliases you made at the prompt stay in the current window until you close it or remove them with `unalias`.
