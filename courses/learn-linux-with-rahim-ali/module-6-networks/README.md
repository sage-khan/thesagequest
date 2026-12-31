# Module 6. Networks

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions |
|---|---|---|---|
| [6.1](6-01-from-a-home-network-to-the-internet/) | From a home network to the internet: LAN, WAN, DMZ, VPN, VLAN | 4 | 2 |
| [6.2](6-02-addresses-ports-packets/) | Addresses, ports, packets; IPv4 and IPv6 | 5 | 2 |
| [6.3](6-03-looking-at-your-network/) | Looking at your network: `ip`, `nmcli`, `resolv.conf`, `nslookup`, `traceroute` | 5 | 2 |
| [6.4](6-04-netplan-networkmanager-and-a-bridge/) | Netplan and NetworkManager, and a bridge for virtual machines | 5 | 2 |
| [6.5](6-05-watching-traffic/) | Watching traffic: `ss`, `tcpdump`, Wireshark on our own lab network | 5 | 2 |

## What you practise

**[6.1](6-01-from-a-home-network-to-the-internet/) From a home network to the internet: LAN, WAN, DMZ, VPN, VLAN**

1. Find your address, your router and your own LAN with ip -br addr and ip route.
2. Check whether your address is in one of the three private blocks.
3. In a virtual machine, make a VLAN interface with id 10, look at it, then delete it.
4. Draw your own home network with its devices, router and ISP.

**[6.2](6-02-addresses-ports-packets/) Addresses, ports, packets; IPv4 and IPv6**

1. Find your IPv4 and IPv6 addresses with ip -br addr.
2. Work out how many addresses your network has from its prefix.
3. List the TCP ports that listen with ss -tln, and look them up in /etc/services.
4. Open a web page, and find the connection with ss -tn.
5. Save date -u, ip neigh, ip route and ss -tun into one file, and hash it.

**[6.3](6-03-looking-at-your-network/) Looking at your network: `ip`, `nmcli`, `resolv.conf`, `nslookup`, `traceroute`**

1. Run ip link, ip addr and ip route, and name your card, your address and your router.
2. Run nmcli device status and nmcli connection show.
3. Read /etc/resolv.conf, then look up a site with nslookup.
4. Ping your router, then run tracepath to a site you know.
5. Check your card with ip -d link and ip -s link.

**[6.4](6-04-netplan-networkmanager-and-a-bridge/) Netplan and NetworkManager, and a bridge for virtual machines**

1. Look at the files in /etc/netplan and find the renderer.
2. Make br0 with nmcli and add the card as its port.
3. Take the old connection down and br0 up, and time how long br0 needs.
4. Look at /etc/netplan again.
5. Delete br0 and bring the old connection back.

**[6.5](6-05-watching-traffic/) Watching traffic: `ss`, `tcpdump`, Wireshark on our own lab network**

1. Install tcpdump and tshark.
2. Capture into ~/tmp/lab.pcap with -Z and your own user name while you open one web page.
3. Hash the file with sha256sum.
4. List the connections, the HTTP requests and the TLS server names.
5. Export the HTTP objects and look at what came out.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [Kinds of networks, near and far](reading/kinds-of-networks.md), lesson 6.1

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
