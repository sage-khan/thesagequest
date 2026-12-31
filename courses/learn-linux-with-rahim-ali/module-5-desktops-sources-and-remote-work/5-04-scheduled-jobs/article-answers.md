# 5.4 Scheduled jobs: cron and timers, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1, 3 and 5 on an Ubuntu 24.04 laptop, the script by hand. Answers 2, 4 and 6 change your crontab, so they describe what you should see.

1. ```
   mkdir -p ~/bin
   printf '#!/bin/bash\ndate >> ~/ticks.txt\n' > ~/bin/tick.sh
   chmod +x ~/bin/tick.sh
   ~/bin/tick.sh
   cat ~/ticks.txt
   ```

   One line with the date and time.
2. `echo "* * * * * $HOME/bin/tick.sh" | crontab -` installs the table, and `crontab -l` shows it. After three minutes, `cat ~/ticks.txt` holds three new lines, one a minute, each at the full minute. Note that this command replaces the whole table; `crontab -e` edits it instead.
3. `grep CRON /var/log/syslog | tail -3` shows lines with `CRON[...]`, your user name in brackets and `CMD (/home/student/bin/tick.sh)`. Ours also showed jobs of root, which run whether you have a table or not.
4. `crontab -e` and change the first field to `*/5`. The file then gains a line at minutes 0, 5, 10 and so on.
5. `systemctl cat apt-daily.timer` showed `OnCalendar=*-*-* 6,18:00` and `RandomizedDelaySec=12h`, twice a day at 06:00 and 18:00, each start moved by up to twelve hours, so that not every machine asks the servers at once. `systemctl list-timers apt-daily.timer` shows the next real start.
6. `crontab -r` removes the whole table without asking, and `crontab -l` then says "no crontab for" your name. The letters r and e sit side by side on the keyboard, which is why careful people use `crontab -l > cron.bak` first.
