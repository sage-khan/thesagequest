# 1.3 Root, sudo and packages, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. `Date` fails with "Command 'Date' not found", and Ubuntu suggests the command `date` from the package coreutils. `date` prints the date. Linux tells capital and small letters apart, in commands and in file names.
2. `ls /root` fails with "cannot open directory '/root': Permission denied", because the folder belongs to root and others may not read it. `sudo ls /root` asks for your password and lists it, often only `snap` or nothing.
3. The last line of `sudo apt update` reads "N packages can be upgraded" or "All packages are up to date".
4. `sudo apt install ncal`, then `cal` shows this month with today marked. `ncal` alone shows it turned on its side, the days in rows.
5. `journalctl _COMM=sudo -n 3` shows the last three log lines of sudo. Each holds your user name, the terminal, the folder and `COMMAND=` followed by the full path of what you ran, for instance `COMMAND=/usr/bin/apt install ncal`. Without sudo rights the journal of other users is hidden, so you may need `sudo` in front.
