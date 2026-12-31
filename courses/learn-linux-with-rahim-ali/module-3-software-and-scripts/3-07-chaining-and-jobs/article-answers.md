# 3.7 Chaining commands and jobs: answers to the exercises of the article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 5 on an Ubuntu 24.04 machine. Answers 6 and 7 need an interactive terminal and a window you close, so they describe what you should see; the job numbers on yours may differ.

1. `ls /` gives 0, it worked. `ls /nosuch` gives 2, which the ls manual calls serious trouble, here a name that cannot be found. `grep -q root /etc/passwd` gives 0, a line was selected. `grep -q nosuchname /etc/passwd` gives 1, which for grep means no line matched, not that grep broke.

2. ```
   mkdir -p ~/backup && cp /etc/hostname ~/backup/ && echo copied
   ```

   It prints `copied` both times, because `mkdir -p` does not complain when the folder exists and `cp` overwrites the copy. With a wrong source, for instance `/etc/nosuchfile`, cp prints "cannot stat" and the chain stops, so `copied` never appears and `$?` is 1.

3. `[ -d ~/archive ] || echo "no such folder"`. The test fails when the folder is missing, so the part after `||` runs. `ls -d ~/archive 2>/dev/null || echo "no such folder"` does the same with ls.

4. `true && false || echo c` prints `c`. `true` worked, `false` then failed, and the OR list looks at the last command run. The `if` version runs only one branch:

   ```
   if true; then false; else echo c; fi
   ```

   It prints nothing, because the test worked and `false` ran in the `then` branch.

5. `{ date; uptime; } > now.txt` writes both outputs into one file, two lines. The space after `{` and the semicolon before `}` are required.

6. ```
   sleep 300 &
   sleep 200 &
   sleep 100
   ```

   Press Ctrl+Z on the third. bash prints it as `[3]+ Stopped`. `bg` lets it run on, and `jobs` shows three lines marked Running. `kill %1`, `kill %2` and `kill %3` end them; run `jobs` once more and each shows Terminated, then the list is empty.

7. `nohup sleep 600 &` prints "ignoring input and appending output to 'nohup.out'" unless you redirect its output. After the window closes, a new terminal shows the sleep with `ps -ef | grep 'sleep 600'`, and it is not in the new shell's `jobs`. The second column of the ps line is its process number, and `kill` with that number ends it.
