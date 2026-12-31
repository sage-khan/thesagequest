# 5.7 Files across machines, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answer 2 between two local folders on an Ubuntu 24.04 laptop, which shows the same behaviour. The rest need the second machine or account and describe what you should see.

1. `scp trainee@127.0.0.1:notes.txt .` copies one file; `scp -r trainee@127.0.0.1:project .` copies a folder. Without `-r` scp refuses the folder.
2. The first `rsync -av project/ project-copy/` listed every file. After one line was added to `two.txt`, the second run listed only `two.txt`, since rsync sends only what changed. The slash after `project/` means "the contents of"; without it you get `project-copy/project`.
3. `sshfs trainee@127.0.0.1:project ~/far`, then `findmnt ~/far` shows the type `fuse.sshfs`. `fusermount3 -u ~/far` lets go; it fails with "busy" while a terminal is inside the folder.
4. The script from the lesson, saved as `~/bin/backup.sh` and made executable, run by hand, leaves one zip file in `~/backups` with the date and time in its name. From cron the same happens each minute. If cron makes nothing, the usual cause is the key with a passphrase, since cron has no agent; the lesson gives the backup its own key, `~/.ssh/backup_key`.
5. `sha256sum backups/project-*.zip` here and `ssh trainee@127.0.0.1 'sha256sum project-*.zip'` there print the same fingerprint for the copy you sent.
6. `crontab -e` and change the first field from `*` to `0`, so it runs at minute 0 of every hour.
