# 11.3 Logs on Linux, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps add a user, a job and a service, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `touch /tmp/mark` before anything else. Its time is the line from which `find -newer` counts.
2. One wrong password at `sudo -k; sudo true`, then `sudo useradd -m backupsvc`, a crontab line, and a service `lab-update.service` enabled with `sudo systemctl enable`.
3. In `auth.log`, the wrong password shows as `pam_unix(sudo:auth): authentication failure` with your name, the user as a `useradd` line with `new user: name=backupsvc`, and every sudo command with `COMMAND=`. In the journal, `journalctl -u cron` shows the crontab being replaced (`REPLACE`), and `journalctl` shows "Created symlink" when the service was enabled. `sudo find /etc /var/spool/cron -newer /tmp/mark -type f` lists `/etc/passwd`, `/etc/shadow`, `/etc/group`, your crontab file under `/var/spool/cron/crontabs` and the new unit file.
4. ```
   mkdir -p ~/case && sudo cp /var/log/auth.log ~/case/
   sudo journalctl --since '-30min' -o short-iso --no-pager > ~/case/journal.txt
   sudo chown -R student: ~/case; cd ~/case; sha256sum *; date -Is
   ```

   Keep the hash lines and the time together in the case notes.
5. `sudo userdel -r backupsvc`, `crontab -e` to delete the line, `sudo systemctl disable --now lab-update` and remove its unit file, then `sudo systemctl daemon-reload`. `getent passwd backupsvc` prints nothing, `crontab -l` no longer has the line, and `systemctl list-unit-files | grep lab-` is empty. The logs keep the record of all three, which is the point.
