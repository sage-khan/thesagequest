# 2.3 Copy, move and delete, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop.

1. `mkdir practice` and `cd practice`.
2. `touch file1`, `cp file1 copy1`, `mv copy1 renamed1`. `ls` then shows `file1` and `renamed1`.
3. From the folder above, `cp -r practice practice2`. `ls practice2` showed the same two files. Without `-r`, cp refuses with "-r not specified; omitting directory".
4. `echo *.*` shows what the shell will hand to rm, and ours printed `a.txt b.log`. `rm -i *.*` asks about those two only, and README stays, since it has no dot.
5. ```
   touch -d 2020-01-01 old
   cp old c1
   cp -a old c2
   stat -c '%n %y' old c1 c2
   ```

   `c1` got today's time, and `c2` kept 2020-01-01, the time of the original. `-a` keeps times, the mode and, run as root, the owner, which matters when you copy evidence or a backup.
