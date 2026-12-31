# 8.5 Closing the doors, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps change the firewall and sudo, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `sudo cp -a /etc/ufw ~/ufw-backup`, then `sudo ufw default deny incoming`, `sudo ufw limit 22/tcp` and `sudo ufw enable`. `sudo ufw status numbered` lists `22/tcp LIMIT IN Anywhere` and the same for IPv6. Allow SSH before you enable, or a remote session ends there.
2. ```
   printf 'deploy ALL=(root) NOPASSWD: /usr/bin/systemctl restart ssh\n' > /tmp/deploy
   sudo visudo -cf /tmp/deploy
   sudo install -m 0440 -o root -g root /tmp/deploy /etc/sudoers.d/deploy
   sudo -l -U deploy
   ```

   visudo says "parsed OK". Named `deploy.conf`, the file is skipped, because sudo ignores names in `/etc/sudoers.d` that contain a dot, and `sudo -l -U deploy` says the user may not run sudo. Named `deploy`, it lists the one command.
3. `sudo auditctl -a always,exit -F arch=b64 -F path=/etc/passwd -F perm=wa -F key=passwd`, then `sudo useradd auditdemo`, then `sudo ausearch -k passwd -i`. The SYSCALL line names `comm=useradd`, `uid=root`, and `auid=` your own name, since auid keeps the account that logged in, through sudo and all.
4. `sudo fail2ban-client status sshd` lists the filter, the log it reads, the current failures and the banned addresses. If it says the jail does not exist, the jail is not on, whatever the configuration seems to say.
