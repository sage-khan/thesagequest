# 3.6 Text tools: answers to the exercises of the article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran every command below on an Ubuntu 24.04 machine. The counts and names on yours will be different, because every machine has its own accounts.

1. `grep -c nologin /etc/passwd` counts them; ours printed 42. `grep -v nologin /etc/passwd | cut -d: -f1` lists the others by name, on ours root, sync, a few accounts of desktop services and the one person.

2. ```
   cut -d: -f7 /etc/passwd | sort | uniq -c | sort -rn
   ```

   Ours printed 42 for `/usr/sbin/nologin`, 7 for `/bin/false`, 2 for `/bin/bash` and 1 for `/bin/sync`. Without `sort`, `uniq -c` counts each run of neighbouring lines on its own, so the same shell appears several times with small counts.

3. ```
   touch report.zip notes-zip.txt 'Shell script.txt'
   ls | grep '\.zip$'
   ls | grep 'Shell script'
   ```

   Only `report.zip` comes back from the first, because `\.` is a real dot and `$` ties it to the end. The second needs the quotes, or grep looks for `Shell` in a file named `script`. `ls | grep ' '` finds every name with a space in it.

4. `sort -t: -k3,3n /etc/passwd | tail -1` prints the line with the highest user number. On Ubuntu that is `nobody`, number 65534, not a person.

5. `cut -d: -f1 /etc/passwd | tr a-z A-Z` prints ROOT, DAEMON, BIN and so on, one per line.

6. ```
   grep 'Failed password' auth.log | grep -oE 'from [0-9.]+' | sort | uniq -c | sort -rn
   grep 'Failed password' auth.log | awk '{ for (i = 1; i <= NF; i++) if ($i == "from") print $(i-1) }' | sort | uniq -c | sort -rn
   ```

   The first gives 3 from 203.0.113.7, 2 from 192.0.2.44 and 1 from 198.51.100.23. The second prints the word just before `from`, which is the user name whether or not the line says `invalid user`, and gives root and oracle twice each, student and admin once. Names such as admin and oracle that do not exist on the machine are typical of someone working through a list.

7. ```
   cp /etc/hostname h.txt
   sed -i.bak 's/^/host=/' h.txt
   cat h.txt h.txt.bak
   ```

   `h.txt` now starts with `host=`, and `h.txt.bak` keeps the line as it was. `^` matches the start of the line, so the replacement puts text in front instead of replacing any.
