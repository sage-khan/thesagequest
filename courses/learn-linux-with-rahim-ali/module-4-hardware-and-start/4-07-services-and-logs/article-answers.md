# 4.7 Services and logs, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1, 2, 5 and 6 on an Ubuntu 24.04 laptop. Answers 3 and 4 need sudo, and they describe what you should see.

1. `systemctl status cron` showed `Active: active (running)` and `Main PID: 1734 (cron)`. Your number will differ.
2. `systemctl is-active cron ssh cups` printed one word per service, active, inactive or failed; on ours all three were active. `systemctl is-enabled` printed enabled for each. A service can be enabled and still inactive, if it failed or was stopped by hand.
3. `sudo systemctl stop cron`, then `systemctl is-active cron` says inactive. `sudo systemctl start cron` and it says active again, with a new main PID.
4. `journalctl -u cron -n 10` shows the last ten lines, among them the stop and start you just did.
5. `/var/log/syslog` belongs to the user syslog and the group adm, mode `-rw-r-----`. Our account is in adm, so `tail -f /var/log/syslog` worked without sudo; an account outside adm needs `sudo tail -f`. Run `logger hello` in a second terminal to watch a line arrive. Ctrl+C leaves.
6. `systemctl list-unit-files --type=service --state=enabled` listed 68 on ours. For a name you do not know, `systemctl cat` shows the file with its path in the first line, here `/usr/lib/systemd/system/cron.service`, and its `Description=` and `ExecStart=` lines say what it is and what it runs. `dpkg -S` on that path names the package.
