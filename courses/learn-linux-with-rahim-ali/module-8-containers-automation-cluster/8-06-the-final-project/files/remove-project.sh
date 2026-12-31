#!/bin/bash
# Removes everything setup-project.sh made, on a test machine.  sudo bash remove-project.sh
[ "$(id -u)" = 0 ] || { echo "run with sudo"; exit 1; }
export DEBIAN_FRONTEND=noninteractive
systemctl disable --now shop-backup.timer shop-check.timer 2>/dev/null
rm -f /etc/systemd/system/shop-backup.* /etc/systemd/system/shop-check.* /usr/local/sbin/shop-backup /usr/local/sbin/shop-check
systemctl daemon-reload
rm -f /etc/audit/rules.d/shop.rules; auditctl -D > /dev/null 2>&1
ufw --force reset > /dev/null; ufw disable > /dev/null
apt-get purge -y -q -o Dpkg::Use-Pty=0 apache2 'apache2-*' 'libapache2-mod-php*' 'php*' mariadb-server 'mariadb-*' ssl-cert fail2ban auditd < /dev/null > /dev/null
apt-get autoremove --purge -y -q -o Dpkg::Use-Pty=0 < /dev/null > /dev/null
rm -rf /etc/shop /var/backups/shop /var/www /var/lib/mysql /etc/mysql /etc/fail2ban /var/lib/fail2ban /var/log/audit /etc/audit /var/log/apache2 /etc/apache2 /etc/ufw/*.rules.[0-9]*
echo "REMOVED"
