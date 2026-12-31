# Card, Address, Way Out

*An article to go with lesson 6.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

There is no class film for this lesson. What Rahim left behind is better in a way, the list of commands he typed into his own instructor machine, one after another. ip link, ip address, ip route, nmcli, ifconfig, netstat, traceroute, then the resolver file and a name lookup saved to a file. We ran the same list on our lab machine, Ubuntu 26.04.1, and found that a few of his tools have left the building.

## The Cards

```
ip link show
ip addr show
```

`ip link` lists the network cards. The first is lo, the loopback, which is always there. The second, enp0s3, is the real card, and its state was UP. `ip addr` adds the addresses. The line marked link/ether holds the card's hardware address, then comes inet with the IPv4 address, its prefix and the broadcast, and after that the inet6 lines with the IPv6 addresses.

```
nmcli device status
nmcli connection show
```

On a desktop, NetworkManager looks after the cards. nmcli is its command line, and its manual says it can "create, display, edit, delete, activate, and deactivate network connections, as well as control and display network device status" (NetworkManager, nmcli(1)) [1]. Our card was managed, and its one saved connection was called netplan-enp0s3, because it came from a netplan file. Lesson 6.4 opens those files.

## Tools That Left

Rahim typed ifconfig and netstat. On Ubuntu 26.04 neither is installed, and the shell offers to install net-tools. You can, but there is little reason to. The netstat manual says it itself, "This program is mostly obsolete. Replacement for netstat is ss," and goes on to name ip route for netstat -r and ip -s link for netstat -i (net-tools, netstat(8)) [2]. The ifconfig manual sends readers to "ip link command from iproute2" (net-tools, ifconfig(8)) [3].

| Old, net-tools | Today, iproute2 |
|---|---|
| ifconfig | ip addr, ip link |
| netstat -rn | ip route |
| netstat -tln | ss -tln |
| netstat -i | ip -s link |
| traceroute | tracepath |

## Names and the Way Out

```
cat /etc/resolv.conf
nslookup ubuntu.com
```

The resolver file pointed at 127.0.0.53, the local stub from lesson 5.10, and nslookup reported that same stub as its server. The answer came with the line "Non-authoritative answer." In DNS terms an authoritative answer carries the AA bit, which RFC 1035 says "specifies that the responding name server is an authority for the domain name in question section" (Mockapetris 1987) [4]. Our answer came from a resolver passing it on, so the bit was not set.

```
ping -c3 10.0.2.2
tracepath -n -m 1 ubuntu.com
```

ping sent three requests to the router and got three answers, each with its time, and none were lost. Rahim had to install traceroute. tracepath is already there, and its manual calls it "similar to traceroute. However, it does not require superuser privileges" (iputils, tracepath(8)) [5]. It lists the routers on the way, one hop at a time.

Our picture stops at hop 1, the router at 10.0.2.2. The film says that is because QEMU's little router hides what lies behind it. The truth is simpler. We ran tracepath with `-m 1`, a limit of one hop, so that the routers of the host's own network would never appear on screen. Leave the option out on your own machine and tracepath will keep going.

## Three Quiet Checks

In an investigation you often want to look before you touch. These three change nothing on the machine.

```
ip route get 198.51.100.7
ip -d link show enp0s3 | grep -o 'promiscuity [0-9]*'
ip -s link show enp0s3
```

The first asks the kernel which way a packet to an outside address would go. The manual describes `ip route get` as resolving the route "exactly as the kernel sees it" (iproute2, ip-route(8)) [6]. Our answer was via the router, out of enp0s3, from 10.0.2.15. The address 198.51.100.7 comes from a block that RFC 5737 sets aside "for use in documentation" (Arkko et al. 2010) [7].

The second reads the card's promiscuity counter. At 0, the card takes only frames meant for it, plus broadcasts and the multicasts it has joined. A sniffer such as tcpdump raises it while it runs, and lesson 6.5 shows that happen. Here the film's quiz goes too far. It treats a 1 as a sign that something is capturing all traffic. A bridge raises it too. The Linux bridge code places its ports in promiscuous mode whenever VLAN filtering is off, which is the default, so the card under the br0 of lesson 6.4 shows 1 with no sniffer anywhere (Linux kernel, net/bridge/br_if.c) [8]. So a 1 calls for a second question. Is this card a bridge port? `ip -d link` answers that too.

The third reads the counters. RX is what came in and TX what went out, in bytes and packets. A sudden jump in TX on a quiet server is worth asking about, since a large upload shows there first.

## Exercises

Allow twenty minutes, on your own machine or a virtual one.

1. Run `ip link`, `ip addr` and `ip route`, and name your card, your address and your router.
2. Run `nmcli device status` and `nmcli connection show`.
3. Read `/etc/resolv.conf`, then look up a site with nslookup.
4. Ping your router, then run tracepath to a site you know.
5. Check your card with `ip -d link` and `ip -s link`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. netstat is not installed. What shows the routing table instead?
   <details><summary>Answer</summary>ip route. The netstat manual names it as the replacement for netstat -r.</details>
2. What does "Non-authoritative answer" in nslookup mean?
   <details><summary>Answer</summary>The answer came from a resolver passing it on, not from a name server that is an authority for that domain.</details>
3. A card shows promiscuity 1. What do you check?
   <details><summary>Answer</summary>Whether a capture is running on it, and whether it is a port of a bridge. Both raise the counter.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His command list has aged, yet the order he typed it in still works as a checklist, the card, the address, the way out, the names. In the next lesson we open the files behind those settings and build a bridge for virtual machines.

## References

1. NetworkManager, "nmcli: command-line tool for controlling NetworkManager," NetworkManager Reference Manual, https://networkmanager.dev/docs/api/latest/nmcli.html. Accessed 21 December 2026.
2. net-tools, "netstat(8): print network connections, routing tables, interface statistics," Linux manual page, https://man7.org/linux/man-pages/man8/netstat.8.html. Accessed 21 December 2026.
3. net-tools, "ifconfig(8): configure a network interface," Linux manual page, https://man7.org/linux/man-pages/man8/ifconfig.8.html. Accessed 21 December 2026.
4. Mockapetris 1987, "Domain Names: Implementation and Specification," RFC 1035, IETF, https://www.rfc-editor.org/rfc/rfc1035.txt. Accessed 21 December 2026.
5. iputils, "tracepath(8): traces path to a network host discovering MTU along this path," Linux manual page, https://man7.org/linux/man-pages/man8/tracepath.8.html. Accessed 21 December 2026.
6. iproute2, "ip-route(8): routing table management," Linux manual page, https://man7.org/linux/man-pages/man8/ip-route.8.html. Accessed 21 December 2026.
7. Arkko et al. 2010, "IPv4 Address Blocks Reserved for Documentation," RFC 5737, IETF, https://www.rfc-editor.org/rfc/rfc5737.txt. Accessed 21 December 2026.
8. Linux kernel, "net/bridge/br_if.c," source of the Linux bridge, function br_manage_promisc, https://github.com/torvalds/linux/blob/master/net/bridge/br_if.c. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
