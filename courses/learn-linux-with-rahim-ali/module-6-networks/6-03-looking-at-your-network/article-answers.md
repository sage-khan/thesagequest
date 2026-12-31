# 6.3 Looking at your network, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop.

1. `ip link` names the cards, such as `wlp0s20f3` for Wi-Fi or `enp0s3` in a virtual machine, and `lo`. `ip addr` gives the address after `inet` on the card that is UP. `ip route` names the router after `default via`.
2. `nmcli device status` lists every card with its type, its state and the connection on it. `nmcli connection show` lists the saved connections with their UUID, for instance your Wi-Fi network by name.
3. `/etc/resolv.conf` held `nameserver 127.0.0.53`, the local resolver of systemd, not your router. `nslookup example.org` answered from `127.0.0.53` with "Non-authoritative answer" and the address. `resolvectl status` shows the real servers behind it.
4. `ping -c 4` and the router's address shows four replies with times of a few milliseconds. `tracepath example.org` lists each hop until the site; ours reached it in six hops and reported a path MTU of 1492, the size that fits a fibre line with PPPoE.
5. `ip -d link show` adds details such as `promiscuity 0`, and `ip -s link` adds counters of bytes, packets, errors and drops in both directions. Errors that keep growing point to a cable or a driver.
