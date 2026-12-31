# 4.8 The clock and log rotation, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1, 2, 4, 5 and 6 on an Ubuntu 24.04 laptop. Answer 3 needs chrony, the default only from Ubuntu 25.10, which that laptop did not have, so it describes what you should see.

1. `timedatectl` shows local time, universal time, the clock on the board and the time zone, on ours `Africa/Ceuta (CET, +0100)`, with "System clock synchronized: yes". `sudo timedatectl set-timezone` followed by a zone name changes it.
2. `date` printed `04:56:36 CET` and `date -u` printed `03:56:36 UTC`, one hour apart, the offset of CET.
3. `chronyc tracking` gives `Stratum`, the number of steps from a reference clock (2 or 3 is normal), and `System time`, the offset from network time in seconds. On 24.04, where timesyncd keeps the clock, `timedatectl timesync-status` gives similar lines.
4. `cat /etc/logrotate.d/rsyslog` showed `rotate 4` and `weekly`, so four old copies stay, about four weeks of logs, then the oldest is deleted. `compress` with `delaycompress` leaves the newest old copy uncompressed.
5. `ls /var/log/*.gz` found files such as `alternatives.log.10.gz`, and `zcat /var/log/alternatives.log.10.gz | head` read it without unpacking it.
6. In `~/logs/shop.conf`, with your own home folder in the path:

   ```
   /home/student/logs/shop.log {
     rotate 2
     compress
     missingok
   }
   ```

   `logrotate -f -s logs/state logs/shop.conf` turned the log into `shop.log.1.gz`. After a new line and a second run there were `shop.log.1.gz` and `shop.log.2.gz`, and `zcat logs/shop.log.1.gz` printed "day 4: shop opened". The rule has no `create`, so after a rotation no new `shop.log` exists until something writes one.
