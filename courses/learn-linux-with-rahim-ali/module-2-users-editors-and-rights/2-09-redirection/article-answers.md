# 2.9 Redirection: output into files, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop, answer 5 with two of the commands.

1. `dpkg -l > packages.txt`, then `wc -l < packages.txt` printed a bare number, ours 3168. With `<` wc reads from its input and prints no file name. The first five lines are the header, so the packages are a few less.
2. ```
   echo one > notes.txt
   echo two >> notes.txt
   echo three > notes.txt
   ```

   After the second line `cat notes.txt` shows one and two; after the third only three, since `>` empties the file first.
3. `nosuch > o1.txt` left `o1.txt` empty and printed the error on the screen, because `>` takes only the output. `nosuch 2> o2.txt` caught the error, "command not found", in the file. `nosuch &> o3.txt` caught both, here only the error.
4. If you typed `nosuch &>2` or `nosuch >2`, a file named `2` appeared, because in those forms the word after the arrow is a file name. `ls` shows it; `rm 2` removes it. The stream is written `2>` or `>&2`.
5. ```
   date -u | tee -a notes.txt
   uname -a | tee -a notes.txt
   id | tee -a notes.txt
   df -h / | tee -a notes.txt
   ```

   Each output shows on the screen and goes to the end of the file. Without `-a`, tee would empty the file each time.
