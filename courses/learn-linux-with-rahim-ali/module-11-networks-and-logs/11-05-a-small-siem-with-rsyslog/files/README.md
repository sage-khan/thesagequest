# Files for the small SIEM

Part of lesson [11.5](../README.md). The same two files we used on our practice machine.

| File | What it does |
|---|---|
| `30-lab-siem.conf` | makes rsyslog listen on TCP port 10514 of this machine only, keep one file per sending machine, and copy every failed login to an alerts file |
| `send.sh` | three made-up machines send six log lines, with addresses from the ranges kept for documentation |

1. Copy the configuration into place, check it and restart rsyslog:

   ```bash
   sudo cp 30-lab-siem.conf /etc/rsyslog.d/
   sudo rsyslogd -N1
   sudo systemctl restart rsyslog
   ss -ltn | grep 10514
   ```

2. Send the lines, then look at what arrived:

   ```bash
   bash send.sh
   ls /var/log/remote/
   cat /var/log/remote/alerts.log
   grep -h 203.0.113.50 /var/log/remote/*.log
   ```

3. Follow the address 203.0.113.50 across the three machines, as the lesson does.
4. Clean up:

   ```bash
   sudo rm /etc/rsyslog.d/30-lab-siem.conf
   sudo rm -r /var/log/remote
   sudo systemctl restart rsyslog
   ```
