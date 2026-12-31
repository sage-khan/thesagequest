# 12.5 Linux for the investigator, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 3 and 4 on an Ubuntu 24.04 laptop, with a shortened copy of the script run without sudo into a practice folder. Answers 1 and 2 describe the full run.

1. Three more `run` lines, for instance `run 14-last last -n 50`, `run 15-listening ss -ltnp` and `run 16-modules lsmod`. Each gets its own file with the command and the UTC time in the first line.
2. `sudo bash collect.sh /media/student/STICK/case-01`. Without sudo, some files hold only "Permission denied", which is why the script keeps errors in the same file, so a gap is visible.
3. After `cp -r` to the other machine, `cd` into the copy and `sha256sum -c SHA256SUMS`. Every line said OK.
4. After one byte of `04-uid0.txt` was changed, the check printed `./04-uid0.txt: FAILED`, the others OK, and "WARNING: 1 computed checksum did NOT match". The list names the file, so you know which piece of evidence to distrust.
