#!/bin/bash
# Final project of "Learn Linux with Rahim Ali": the server of Lantern Print House, a made-up print shop.
# Builds on one Ubuntu machine: Apache with PHP, MariaDB, HTTPS with the machine's own certificate, ufw, fail2ban, a nightly backup
# with checksums, a check of the site every five minutes, auditd rules and a one-page incident playbook.
# Run as root on a test machine only:  sudo bash setup-project.sh
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "run with sudo"; exit 1; }
export DEBIAN_FRONTEND=noninteractive
# apt reads nothing from the terminal and draws no progress bar, so it also runs unattended with its output in a log
apt-get update -q < /dev/null
apt-get install -y -q -o Dpkg::Use-Pty=0 apache2 php libapache2-mod-php php-mysql mariadb-server ssl-cert ufw fail2ban auditd openssh-server wget < /dev/null

# database, and a user that can reach only this database; its password is made here and never shown
install -d -m 750 -o root -g www-data /etc/shop
if [ ! -s /etc/shop/db.conf ]; then
  PW=$(head -c 24 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 24)
  printf '<?php\n$db_user = "shopweb";\n$db_pass = "%s";\n' "$PW" > /etc/shop/db.conf
  chown root:www-data /etc/shop/db.conf; chmod 640 /etc/shop/db.conf
  mariadb -e "CREATE DATABASE IF NOT EXISTS shop; CREATE USER IF NOT EXISTS 'shopweb'@'localhost' IDENTIFIED BY '$PW'; GRANT SELECT, INSERT ON shop.* TO 'shopweb'@'localhost';"
  unset PW
fi
mariadb shop -e "CREATE TABLE IF NOT EXISTS orders (id INT AUTO_INCREMENT PRIMARY KEY, customer VARCHAR(60) NOT NULL, item VARCHAR(60) NOT NULL, placed DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP);
INSERT INTO orders (customer, item) SELECT * FROM (SELECT 'Ayesha', '200 business cards' UNION ALL SELECT 'Bilal', '50 posters' UNION ALL SELECT 'Carmen', '1 banner') t WHERE NOT EXISTS (SELECT 1 FROM orders);"

# the page: folders 755, files 644, owned by root
cat > /var/www/html/index.php <<'PHP'
<?php
require '/etc/shop/db.conf';
$db = new mysqli('localhost', $db_user, $db_pass, 'shop');
$n = $db->query('SELECT COUNT(*) FROM orders')->fetch_row()[0];
?><!doctype html><title>Lantern Print House</title>
<h1>Lantern Print House</h1><p>orders: <?= (int)$n ?></p>
PHP
rm -f /var/www/html/index.html
chown -R root:root /var/www/html; find /var/www/html -type d -exec chmod 755 {} +; find /var/www/html -type f -exec chmod 644 {} +

# HTTPS with the machine's own certificate; a real site would use certbot and a domain name
a2enmod -q ssl; a2ensite -q default-ssl; systemctl reload apache2

# doors: firewall, bans
ufw default deny incoming; ufw default allow outgoing; ufw limit 22/tcp; ufw allow 80/tcp; ufw allow 443/tcp; ufw --force enable
printf '[sshd]\nenabled = true\n\n[apache-auth]\nenabled = true\n' > /etc/fail2ban/jail.d/shop.local
systemctl enable --now fail2ban; systemctl restart fail2ban

# backup: database and web files, with checksums, the newest 14 kept
cat > /usr/local/sbin/shop-backup <<'SH'
#!/bin/sh
set -eu
D=/var/backups/shop; mkdir -p "$D"; chmod 700 "$D"; T=$(date -u +%Y%m%dT%H%M%SZ)
mariadb-dump --single-transaction shop | gzip > "$D/shop-$T.sql.gz"
tar -C /var/www -czf "$D/www-$T.tar.gz" html
cd "$D"; sha256sum "shop-$T.sql.gz" "www-$T.tar.gz" > "$T.sha256"
ls -1t "$D"/*.sha256 | tail -n +15 | while read -r f; do t=$(basename "$f" .sha256); rm -f "$f" "$D/shop-$t.sql.gz" "$D/www-$t.tar.gz"; done
logger -t shopbackup "backup $T done"
SH
chmod 750 /usr/local/sbin/shop-backup
printf '[Unit]\nDescription=Back up the shop\n\n[Service]\nType=oneshot\nExecStart=/usr/local/sbin/shop-backup\n' > /etc/systemd/system/shop-backup.service
printf '[Unit]\nDescription=Back up the shop every night\n\n[Timer]\nOnCalendar=*-*-* 02:30:00\nPersistent=true\n\n[Install]\nWantedBy=timers.target\n' > /etc/systemd/system/shop-backup.timer

# monitoring: is the page up, written to the journal under the tag shopcheck
cat > /usr/local/sbin/shop-check <<'SH'
#!/bin/sh
if wget -q --no-check-certificate -O- https://localhost/ | grep -q "orders:"; then logger -t shopcheck "site ok"; else logger -t shopcheck -p user.err "site DOWN"; fi
SH
chmod 755 /usr/local/sbin/shop-check
printf '[Unit]\nDescription=Check the shop page\n\n[Service]\nType=oneshot\nExecStart=/usr/local/sbin/shop-check\n' > /etc/systemd/system/shop-check.service
printf '[Unit]\nDescription=Check the shop page every five minutes\n\n[Timer]\nOnBootSec=1min\nOnUnitActiveSec=5min\n\n[Install]\nWantedBy=timers.target\n' > /etc/systemd/system/shop-check.timer
systemctl daemon-reload; systemctl enable --now shop-backup.timer shop-check.timer
systemctl start shop-backup.service shop-check.service

# audit trail: account files and sudo rules
printf -- '-a always,exit -F arch=b64 -F path=/etc/passwd -F perm=wa -k accounts\n-a always,exit -F arch=b64 -F path=/etc/shadow -F perm=wa -k accounts\n-a always,exit -F arch=b64 -F dir=/etc/sudoers.d -F perm=wa -k sudoers\n' > /etc/audit/rules.d/shop.rules
augenrules --load > /dev/null

# the one-page playbook
cat > /etc/shop/playbook.md <<'MD'
# Lantern Print House: what to do when something is wrong

1. Write down the time (date -u) and what you saw. Keep writing as you go.
2. Fault or incident? If nobody made it happen on purpose, fix it in a calm order (lesson 8.3).
3. If it may be an attack: do not switch the server off. Copy the logs first: journalctl, /var/log/apache2, /var/log/audit, fail2ban.
4. Contain: block the address with ufw, lock the account, keep the evidence.
5. Restore only from a backup whose checksum matches (sha256sum -c).
6. Tell the owner, and write down the cause and what will change.
MD
chmod 644 /etc/shop/playbook.md
echo "SETUP DONE"
