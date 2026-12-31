#!/bin/bash
# Marks the final project of "Learn Linux with Rahim Ali". 40 points; 28 (70 percent) to pass, as in Rahim's own final exercise.
# Run on the project server:  sudo bash check-project.sh
[ "$(id -u)" = 0 ] || { echo "run with sudo"; exit 1; }
total=0; got=0
mark() { local pts=$1 text=$2; shift 2; total=$((total+pts)); if "$@" > /dev/null 2>&1; then got=$((got+pts)); printf 'PASS %2d/%-2d %s\n' "$pts" "$pts" "$text"; else printf 'FAIL  0/%-2d %s\n' "$pts" "$text"; fi; }
page() { wget -q --no-check-certificate -O- https://localhost/ | grep -q "orders: [1-9]"; }
db() { [ "$(mariadb -N shop -e 'SELECT COUNT(*) FROM orders')" -ge 1 ]; }
dbuser() { mariadb -N -e "SHOW GRANTS FOR 'shopweb'@'localhost'" | grep -q 'ON `shop`' && ! mariadb -N -e "SHOW GRANTS FOR 'shopweb'@'localhost'" | grep -q 'ON \*\.\*.*\(ALL\|SUPER\|FILE\)'; }
files() { [ -z "$(find /var/www/html -perm -o+w)" ] && [ -z "$(find /var/www/html -type f -perm /111)" ]; }
fw() { ufw status verbose | grep -q 'Status: active' && ufw status verbose | grep -q 'deny (incoming)' && ufw status | grep -q '443/tcp'; }
bans() { fail2ban-client status sshd && fail2ban-client status apache-auth; }
backup() { f=$(ls -1t /var/backups/shop/*.sha256 2>/dev/null | head -1); [ -n "$f" ] && [ -n "$(find "$f" -mmin -1560)" ] && cd /var/backups/shop && sha256sum -c --quiet "$f"; }
watch() { journalctl -t shopcheck --since "-15min" | grep -q "site ok"; }
audit() { auditctl -l | grep -q 'key=accounts' && auditctl -l | grep -q 'key=sudoers'; }
mark 4 "Apache answers on ports 80 and 443"         bash -c "ss -ltn | grep -q ':80 ' && ss -ltn | grep -q ':443 '"
mark 4 "the HTTPS page shows the orders"             page
mark 4 "the database holds orders"                   db
mark 3 "the web user reaches only its own database"  dbuser
mark 3 "web files: none writable by all, none executable" files
mark 4 "firewall on, incoming refused by default"    fw
mark 4 "fail2ban guards SSH and Apache logins"       bans
mark 4 "a backup from the last 26 hours, checksums match" backup
mark 2 "the backup timer is on"                      systemctl is-enabled shop-backup.timer
mark 3 "the site was checked in the last 15 minutes" watch
mark 3 "auditd watches accounts and sudo rules"      audit
mark 2 "a playbook is in /etc/shop"                  test -s /etc/shop/playbook.md
echo "score $got of $total"
if [ $((got*100)) -ge $((total*70)) ]; then echo "RESULT: PASS"; else echo "RESULT: NOT YET, 70 percent needed"; fi
