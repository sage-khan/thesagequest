#!/bin/bash
# Takes away everything build-press01.sh and the staged attacker left on your practice machine:   sudo bash clean-press01.sh
# Going back to your "clean" snapshot does the same and is surer.
[ "$(id -u)" = 0 ] || { echo "run with sudo"; exit 1; }
export DEBIAN_FRONTEND=noninteractive
S=/root/.press01
systemctl disable --now dbus-update.service > /dev/null 2>&1
rm -f /etc/systemd/system/dbus-update.service; systemctl daemon-reload
pkill -f '/tmp/[.]cache/'; pkill -f 'http[.]server 8082'
if [ -s "$S/crontab-before" ]; then crontab "$S/crontab-before"; else crontab -r 2> /dev/null; fi
sed -i '/^sysupd:/d' /etc/passwd /etc/shadow /etc/subuid /etc/subgid
pkill -u designer1; sleep 1; userdel -r designer1 2> /dev/null
rm -rf /var/tmp/.x /tmp/.cache /tmp/a.sh /tmp/recv.log /srv/orders /etc/ssh/sshd_config.d/50-lab.conf
ip link del lab0 2> /dev/null
systemctl restart ssh 2> /dev/null
if [ -s "$S/packages-before" ]; then
  N=$(comm -13 "$S/packages-before" <(dpkg-query -W -f='${db:Status-Abbrev} ${Package}\n' | awk '$1=="ii"{print $2}' | sort))
  [ -n "$N" ] && apt-get purge -y -q $N < /dev/null > /dev/null
  apt-get autoremove --purge -y -q < /dev/null > /dev/null
fi
rm -rf "$S"
echo "Accounts with user number 0 now: $(awk -F: '$3==0{print $1}' /etc/passwd | tr '\n' ' ')"
echo "CLEANED"
