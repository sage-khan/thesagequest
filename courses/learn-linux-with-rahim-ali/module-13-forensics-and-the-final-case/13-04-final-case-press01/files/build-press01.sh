#!/bin/bash
# Final case of "Learn Linux with Rahim Ali", lesson 13.4: turns your practice machine into press01, the server of Lantern Print
# House, a made-up print shop, and breaks into it the way the lesson shows.
#   - an order database with 50 made-up rows in /srv/orders
#   - an account designer1 in the sudo group, with a random password that is never shown
#   - two documentation addresses on a dummy interface: 203.0.113.45 plays the attacker, 198.51.100.7 the attacker's server
#   - twelve wrong password guesses over SSH, then a login, then attacker-actions.sh run with sudo
# Nothing leaves your machine: every address lives on the dummy interface. Run it only on a virtual machine made for the course,
# from the folder that holds attacker-actions.sh:   sudo bash build-press01.sh
# Do not read attacker-actions.sh before you investigate; it is the answer. clean-press01.sh takes everything away again.
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "run with sudo"; exit 1; }
HERE=$(cd "$(dirname "$0")" && pwd)
[ -s "$HERE/attacker-actions.sh" ] || { echo "attacker-actions.sh must sit beside this script"; exit 1; }
id designer1 > /dev/null 2>&1 && { echo "press01 is already built; run clean-press01.sh first"; exit 1; }
export DEBIAN_FRONTEND=noninteractive
S=/root/.press01; mkdir -p "$S"; chmod 700 "$S"

# what the machine held before, so that clean-press01.sh can put it back
dpkg-query -W -f='${db:Status-Abbrev} ${Package}\n' | awk '$1=="ii"{print $2}' | sort > "$S/packages-before"
crontab -l > "$S/crontab-before" 2>/dev/null || rm -f "$S/crontab-before"

apt-get install -y -q openssh-server sshpass sqlite3 tcpdump curl < /dev/null > /dev/null
# the lab lets password logins in and switches off OpenSSH's own slowing of repeated failures (OpenSSH 9.8 and later)
printf 'PerSourcePenalties no\nPasswordAuthentication yes\n' > /etc/ssh/sshd_config.d/50-lab.conf
sshd -t 2> /dev/null || printf 'PasswordAuthentication yes\n' > /etc/ssh/sshd_config.d/50-lab.conf
systemctl restart ssh
ip link add lab0 type dummy; ip addr add 203.0.113.45/32 dev lab0; ip addr add 198.51.100.7/32 dev lab0; ip link set lab0 up

# the shop before the incident
head -c 12 /dev/urandom | base64 > "$S/pw"; chmod 600 "$S/pw"
useradd -m -s /bin/bash -G sudo designer1
echo "designer1:$(cat "$S/pw")" | chpasswd
mkdir -p /srv/orders
{ echo 'CREATE TABLE orders(id INTEGER PRIMARY KEY, customer TEXT, item TEXT, total INTEGER);'
  for i in $(seq 50); do echo "INSERT INTO orders VALUES($i,'customer $i','flyers',$((i*7)));"; done; } | sqlite3 /srv/orders/orders.db
chmod 600 /srv/orders/orders.db; touch -d '3 days ago' /srv/orders/orders.db

# the attacker's server: a listener on 198.51.100.7, port 8082
(cd /tmp && nohup python3 -m http.server 8082 --bind 198.51.100.7 > /tmp/recv.log 2>&1 &)
sleep 2

# the incident
O=(-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o LogLevel=ERROR -o PubkeyAuthentication=no
   -o NumberOfPasswordPrompts=1 -o ConnectTimeout=5)
for i in $(seq 12); do sshpass -p "guess-$i" ssh "${O[@]}" designer1@203.0.113.45 true 2> /dev/null || true; sleep 1; done
install -m 644 "$HERE/attacker-actions.sh" /tmp/a.sh
sshpass -f "$S/pw" ssh "${O[@]}" designer1@203.0.113.45 "sudo -S -p '' bash /tmp/a.sh" < "$S/pw"
rm -f "$S/pw"
sleep 25
echo "press01 is ready. Investigate it as lesson 13.4 shows, then run clean-press01.sh."
