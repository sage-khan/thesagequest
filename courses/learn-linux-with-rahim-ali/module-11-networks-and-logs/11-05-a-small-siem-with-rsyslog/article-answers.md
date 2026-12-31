# 11.5 A small SIEM with rsyslog, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps change rsyslog's configuration, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `/etc/rsyslog.d/30-lab-siem.conf` with the lesson's lines, which load `imtcp`, add a template `perhost` that writes `/var/log/remote/%HOSTNAME%.log`, a ruleset `remote` that uses it, and `input(type="imtcp" port="10514" address="127.0.0.1" ruleset="remote")`, so nothing outside the machine can send.
2. `sudo rsyslogd -N1` checks the files and ends with "End of config validation run. Bye." Then `sudo systemctl restart rsyslog`, and `ss -ltn | grep 10514` shows `127.0.0.1:10514`.
3. With the lesson's small function `s`, send lines from `web01`, `db01` and `mail01`, each with "Failed password" from `203.0.113.50`. `sudo ls /var/log/remote/` then shows one file per machine.
4. Inside the ruleset, `if $msg contains "Failed password" then { action(type="omfile" file="/var/log/remote/alerts.log") }`. After a restart and the three lines again, `alerts.log` holds all three, and `grep 203.0.113.50 /var/log/remote/*.log` shows one address trying root on web01, admin on db01 and oracle on mail01 within seconds, which no single machine's log would show.
5. `sudo rm /etc/rsyslog.d/30-lab-siem.conf`, `sudo rm -r /var/log/remote`, `sudo systemctl restart rsyslog`, then `ss -ltn | grep 10514` prints nothing.
