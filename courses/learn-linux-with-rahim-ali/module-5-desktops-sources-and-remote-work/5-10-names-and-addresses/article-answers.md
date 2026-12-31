# 5.10 Names and addresses: DNS and DHCP, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran `ip addr` and `resolvectl` from answer 1, and `getent hosts` for a name the laptop already knew, on an Ubuntu 24.04 laptop. The rest change system files and belong in the virtual machine.

1. `ip addr show` gives the address after `inet`, such as `192.168.1.20/24`, on the interface that is UP. `nmcli device show | grep -i dhcp4` shows the lease, with `dhcp_lease_time`, `routers` and `domain_name_servers`. `resolvectl status` also names the DNS servers in use.
2. ```
   sudo cp /etc/hosts /etc/hosts.bak
   echo '192.0.2.20  instructor-pc' | sudo tee -a /etc/hosts
   getent hosts instructor-pc
   ```

   getent prints `192.0.2.20 instructor-pc`. It asks the same sources as every program does, in the order of `/etc/nsswitch.conf`, files first.
3. With the lesson's `/tmp/lab-dns.conf`, `sudo dnsmasq -C /tmp/lab-dns.conf` starts it on 127.0.0.2 only. `dig @127.0.0.2 instructor-pc` answers 192.0.2.20, because dnsmasq also serves `/etc/hosts`. `dig @127.0.0.2 www.lab.home` answers 127.0.0.9 from the `address=` line, and `example.org` is passed on to the upstream server.
4. `sudo tcpdump -i any -n port 53 &`, then `dig example.org` shows two lines, the question with `A? example.org.` and the answer with its addresses. Plain DNS travels unencrypted, so anyone on the path can read which names you ask for.
5. `timedatectl` shows the time and "System clock synchronized: yes". `chronyc sources` lists the servers, with `^*` before the one in use and `^-` or `^+` before the others.
6. `sudo cp /etc/hosts.bak /etc/hosts`, then `diff /etc/hosts /etc/hosts.bak` prints nothing. Stop dnsmasq with `sudo kill $(cat /tmp/lab-dns.pid)`.
