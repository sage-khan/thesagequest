# 6.3 Looking at your network

*ip, nmcli, resolv.conf, nslookup, ping and tracepath*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 6](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The cards

Rahim started by looking at the network cards. ip link lists them. The first is the loopback.

![lo is the loopback, always there. enp0s3 is the network card, in state UP.](images/look-01-link.png)

*lo is the loopback, always there. enp0s3 is the network card, in state UP.*

The second is the real card, and it is up. The command ip addr also shows the addresses. The hardware address comes first.

![link/ether gives the card's hardware address. inet holds the IPv4 address with its prefix, and the broadcast. inet6 lists the IPv6 addresses.](images/look-02-addr.png)

*link/ether gives the card's hardware address. inet holds the IPv4 address with its prefix, and the broadcast. inet6 lists the IPv6 addresses.*

Then the IPv4 address, with its prefix. And the IPv6 addresses.

## NetworkManager

On a desktop, NetworkManager looks after the cards, and nmcli talks to it.

![NetworkManager runs the card. The connection came from netplan.](images/look-03-nmdev.png)

*NetworkManager runs the card. The connection came from netplan.*

Each card has a saved connection.

![One saved connection per card.](images/look-04-nmcon.png)

*One saved connection per card.*

## The old commands

Rahim also typed ifconfig. On Ubuntu today, it is not there.

![ifconfig is not installed any more.](images/look-05-old.png)

*ifconfig is not installed any more.*

And the netstat command is missing too.

![Neither is netstat. Both come from net-tools.](images/look-06-netstat.png)

*Neither is netstat. Both come from net-tools.*

You can install them, but the ip and ss commands already do their work.

**Old commands and their replacements**

| Old, net-tools | Today, iproute2 |
|---|---|
| ifconfig | ip addr, ip link |
| netstat -rn | ip route |
| netstat -tln | ss -tln |
| netstat -i | ip -s link |
| traceroute | tracepath |

## Names and the way out

Next he read the file that says where names are asked.

![Names are asked from the stub, 127.0.0.53.](images/look-07-resolv.png)

*Names are asked from the stub, 127.0.0.53.*

And asked for a name with nslookup. The stub answered.

![The server that answered is our stub. Non-authoritative means it came from a resolver, not from ubuntu.com's own server.](images/look-08-lookup.png)

*The server that answered is our stub. Non-authoritative means it came from a resolver, not from ubuntu.com's own server.*

Non-authoritative means the answer came from a resolver, not from the site's own name server. ping checks that a machine answers.

![Three answers, with the time each took. None lost.](images/look-09-ping.png)

*Three answers, with the time each took. None lost.*

Here, nothing was lost. And tracepath shows the routers on the way.

![Hop 1 is our router, 10.0.2.2.](images/look-10-trace.png)

*Hop 1 is our router, 10.0.2.2.*

Rahim had to install traceroute. tracepath is already there.

> **tracepath lists the routers on the way, one hop at a time**  
> It needs no root. Our lab stops at the first hop, because we limited tracepath with -m 1.

## Three quiet checks

In an investigation, ip route get shows the way a packet would take, without sending it.

![To reach 198.51.100.7, a packet goes via the router, out of enp0s3, from 10.0.2.15.](images/look-11-get.png)

*To reach 198.51.100.7, a packet goes via the router, out of enp0s3, from 10.0.2.15.*

Is anything listening to all traffic on this card?

![0 means the card takes only its own traffic.](images/look-12-promisc.png)

*0 means the card takes only its own traffic.*

And the counters show how much came in.

![The received side counts bytes and packets. On the sent side, a sudden jump is worth a question.](images/look-13-stats.png)

*The received side counts bytes and packets. On the sent side, a sudden jump is worth a question.*

And how much went out. Three checks that change nothing on the machine.

> **Three quiet checks look at the way out, the card's mode and the bytes sent**  
> A sniffer puts the card into promiscuous mode, and so does a bridge for its ports. A large upload shows in the TX counters.

The ip command shows the card, the address and the way out. Next, Netplan, NetworkManager, and a bridge for virtual machines.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Run ip link, ip addr and ip route, and name your card, your address and your router.
2. Run nmcli device status and nmcli connection show.
3. Read /etc/resolv.conf, then look up a site with nslookup.
4. Ping your router, then run tracepath to a site you know.
5. Check your card with ip -d link and ip -s link.

## Check yourself

1. netstat is not installed. What shows the routing table instead?

   - ifconfig
   - ip route
   - nslookup
   - nmcli

   <details><summary>Answer</summary>ip route. The netstat manual itself names ip route as the replacement for netstat -r.</details>

2. What does promiscuity 1 on a card suggest?

   - the card is down
   - something captures its traffic, or it is a bridge port
   - it has no address
   - it is the loopback

   <details><summary>Answer</summary>something captures its traffic, or it is a bridge port. Sniffers such as tcpdump switch the card into promiscuous mode. A bridge does the same for its ports.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- ip-link(8), ip-route(8), nmcli(1), tracepath(8)
- netstat(8) and ifconfig(8), net-tools
- RFC 1035, RFC 5737

---

Previous: [6.2 Addresses, ports, packets](../../module-6-networks/6-02-addresses-ports-packets/) · Next: [6.4 Netplan, NetworkManager and a bridge](../../module-6-networks/6-04-netplan-networkmanager-and-a-bridge/)
