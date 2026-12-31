# 9.3 Managing an incident, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answer 3 on an Ubuntu 24.04 laptop. Answers 1, 2 and 4 belong on your lab machine and describe what to write down.

1. ```
   { date -u; uptime; ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -6; ss -ltn; } > ~/normal-$(date -u +%F).txt
   ```

   The file records what normal looks like on that day, the load, the processes that use most of the processor and the ports that listen, so that on a bad day you can compare.
2. `sha256sum /etc/passwd /etc/shadow /etc/sudoers /etc/ssh/sshd_config /etc/crontab | tee ~/hashes.txt`, run as root for shadow, then copy `hashes.txt` to another machine or a stick. A list kept on the same machine can be changed by whoever changes the files.
3. `/etc/logrotate.d/rsyslog` names `/var/log/auth.log` and says `rotate 4` and `weekly`, so about four weeks of old copies are kept beside the current file.
4. `timedatectl` and the line "System clock synchronized: yes", or `chronyc tracking` on a machine with chrony. Write the command and its answer into the notes with the UTC time, since every time in the case depends on that clock.
