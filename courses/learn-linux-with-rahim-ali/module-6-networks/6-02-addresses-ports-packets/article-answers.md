# 6.2 Addresses, ports, packets, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 4 on an Ubuntu 24.04 laptop. Answer 5 describes what you should see.

1. `ip -br addr` shows the IPv4 address with a prefix such as `/24`, and one or more IPv6 addresses with `/64`. The one starting with `fe80::` is the link-local address, valid only on that one network.
2. A `/24` leaves 32 minus 24, that is 8 bits, for the machines, so 2 to the power of 8, 256 addresses. Two are taken, the network itself and the broadcast, which leaves 254 for devices. A `/16` holds 65,536.
3. `ss -tln` on ours listed ports 22, 53 and 631, among others. `grep -w 22/tcp /etc/services` gives ssh, 53 is domain, which is DNS, and 631 is ipp, printing. The resolver of systemd listens on 53 at 127.0.0.53 only. A port that `/etc/services` does not know needs `sudo ss -tlnp`, which names the program.
4. While a page is open, `ss -tn` shows lines in state ESTAB with your address and a high port on the left and the server's address with `:443` on the right.
5. ```
   { date -u; ip neigh; ip route; ss -tun; } > net-$(date -u +%F).txt
   sha256sum net-*.txt > net.sha256
   ```

   The braces send all four outputs to one file. The hash, kept apart, later proves the file was not changed.
