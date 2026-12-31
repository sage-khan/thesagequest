# 2.6 The shell and its environment, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop.

1. `echo Rahim` prints the word back.
2. `echo $SHELL $HOME $USER` printed `/bin/bash`, the home folder and the user name.
3. `echo "[$shell]"` printed `[]`. Variable names are case-sensitive, and no variable `shell` in small letters exists, so bash puts nothing in its place, without an error. The brackets show the empty result.
4. ```
   name=Rahim
   echo "Hello $name"
   bash -c 'echo "[$name]"'
   export name
   bash -c 'echo "[$name]"'
   ```

   The sentence printed `Hello Rahim`. The first `bash -c` printed `[]`, since a new shell does not see a variable that was not exported. After `export` it printed `[Rahim]`.
5. `echo $PATH` lists folders separated by colons, ours starting with `/usr/local/bin:/usr/bin:/bin`. `type -P ls` prints `/usr/bin/ls`, so `/usr/bin` holds it.
6. `diff ~/.bashrc /etc/skel/.bashrc` prints nothing and exits with 0 if you never changed your file. Each line it prints marks a change, `<` for your file and `>` for the skeleton.
