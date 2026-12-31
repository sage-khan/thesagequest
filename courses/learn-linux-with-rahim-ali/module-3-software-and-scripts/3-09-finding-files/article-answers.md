# 3.9 Finding files: answers to the exercises of the article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 5 and 7 on an Ubuntu 24.04 desktop. Answer 6 needs plocate installed, which that machine did not have, so it says what you should see.

1. `sudo find / -xdev -name passwd 2>/dev/null` lists, among others, `/etc/passwd`, the file of accounts from lesson 2.5, `/etc/pam.d/passwd`, the login rules the `passwd` program follows, `/usr/bin/passwd`, the program that changes a password, and files of documentation and shell completion under `/usr/share`. On a desktop with snaps or Flatpak you also get a copy inside each of their runtimes, since each carries its own small system. Without `-xdev`, find also walks into `/snap`, `/proc` and any disk you have plugged in, which can take minutes, and on a failing disk it is better avoided.

2. `find /etc/*.conf | wc -l` counts only the `.conf` files that sit directly in `/etc`, because the shell filled in the star before find started and find got a list of files. `find /etc -name '*.conf' 2>/dev/null | wc -l` searches every folder below `/etc` and finds far more. The lesson's machine gave 19 and 101.

3. ```
   mkdir -p ex9/sub && cd ex9 && touch a.zip b.zip sub/c.zip
   find . -name *.zip
   cd sub && find .. -name *.zip && cd ..
   find . -name '*.zip'
   ```

   In `ex9`, bash turns `*.zip` into `a.zip b.zip`, and find stops with "paths must precede expression". In `sub`, with only `c.zip` there, bash turns the star into `c.zip`, and find quietly finds only `../sub/c.zip`, which is the wrong answer without an error. With quotes, find lists all three.

4. ```
   touch -d '-40 days' o40
   touch -d '-31 days' o31
   touch -d '-30 days -2 hours' o30
   find . -mtime +30 -name 'o*'
   ```

   It keeps `o40` and `o31`, not `o30`. find counts whole days and drops the rest, so 30 days and 2 hours counts as 30, and `+30` means more than 30. Note the minus signs in `touch -d`. Written as `'31 days 1 hour ago'`, the word ago applies only to the hour, and the file lands 31 days in the future.

5. `find /usr/bin -size +5M -exec ls -lh {} +` prints one long line per program, the size in the fifth column. On a plain Ubuntu the list is short, Python among it, and on a desktop with developer tools it grows. The `+` at the end runs `ls` once for all files instead of once per file.

6. ```
   sudo apt install plocate
   touch ~/brand-new-file.txt
   locate brand-new-file
   sudo updatedb
   locate brand-new-file
   ```

   The first `locate` finds nothing and exits with status 1, because the file is newer than the index. After `sudo updatedb` the second finds it.

7. `find /usr/bin /usr/sbin /usr/lib -xdev -perm -4000 -type f 2>/dev/null` lists programs such as `passwd`, `su`, `sudo`, `mount`, `umount`, `chsh`, `newgrp` and `pkexec`. `passwd` needs the bit because it writes `/etc/shadow`, which only root may change, while any user must be able to change their own password. `sudo` needs it because it runs commands as root for users the sudoers file allows. A program on this list that you cannot explain, or one in a folder such as `/tmp` or a home folder, deserves a closer look.
