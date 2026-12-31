# 6.2 Addresses, ports, packets

*IPv4 and IPv6, CIDR, ports, and what to save first*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 6](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Two addresses and two ports

Rahim's outline for week five is the internet protocol. Every packet starts with the same few facts. Where it comes from, and where it goes.

> **Every TCP or UDP packet carries two addresses and two ports, from where and to where**  
> The address finds the machine. The port finds the program on it.

## IPv4 and IPv6

Here is an IPv4 address. Four numbers, thirty two bits.

![IPv4 has four numbers, 32 bits. /24 is the CIDR prefix.](images/addr-01-v4.png)

*IPv4 has four numbers, 32 bits. /24 is the CIDR prefix.*

IPv6 is four times as long, and written in hexadecimal.

**Two versions of IP**

|   | IPv4 | IPv6 |
|---|---|---|
| Size | 32 bits | 128 bits |
| Written as | four numbers, 0 to 255 | eight groups in hex, :: skips zeros |
| Loopback | 127.0.0.1 | ::1 |
| Only on the local link | 169.254.0.0/16 | fe80::/10 |

Our machine has IPv6 addresses too. The loopback is colon colon one.

![ip -6 -br addr shows ::1, the loopback, in IPv6. fe80 starts an address only for the local link.](images/addr-02-v6.png)

*ip -6 -br addr shows ::1, the loopback, in IPv6. fe80 starts an address only for the local link.*

And this one starts with f e eight zero. It works only on the local link.

## CIDR

In class, Rahim asked how CIDR works. Slash sixteen or slash twenty four.

**CIDR: slash 16 or slash 24**

| Prefix | Mask | Addresses |
|---|---|---|
| /8 | 255.0.0.0 | 16,777,216 |
| /16 | 255.255.0.0 | 65,536 |
| /24 | 255.255.255.0 | 256 |
| /32 | 255.255.255.255 | 1 |

The number after the slash counts the bits that name the network. The rest pick the machine.

> **The number after the slash counts the bits that name the network**  
> In 10.0.2.15/24, the first 24 bits, 10.0.2, are the network. The last 8 bits pick the machine.

## Ports

Which ports are open on our machine? ss lists them.

![Port 53 is the local DNS stub from lesson 5.10. On port 631 the printing service listens, only on loopback.](images/addr-03-listen.png)

*Port 53 is the local DNS stub from lesson 5.10. On port 631 the printing service listens, only on loopback.*

And the printing service, which listens only on loopback. The file slash e t c slash services names the well-known ports.

![22 for SSH. 53 for DNS, on TCP and UDP. 80 for the web, 443 for the web with TLS.](images/addr-04-services.png)

*22 for SSH. 53 for DNS, on TCP and UDP. 80 for the web, 443 for the web with TLS.*

D N S on fifty three. And the web uses eighty and four four three. Port numbers come in three ranges.

**Port numbers**

| Range | Name | Used for |
|---|---|---|
| 0 to 1023 | system ports | known services: 22, 53, 80, 443 |
| 1024 to 49151 | user ports | registered programs |
| 49152 to 65535 | dynamic ports | the client's own side |
| 32768 to 60999 | Linux's choice | what Linux really picks |

Now one live connection, to a download server.

![ss -tn shows our side, 10.0.2.15:51892, and their side, port 443.](images/addr-05-conn.png)

*ss -tn shows our side, 10.0.2.15:51892, and their side, port 443.*

Our side took a port from Linux's own range.

![Linux picks its own ports from 32768 to 60999.](images/addr-06-range.png)

*Linux picks its own ports from 32768 to 60999.*

## What to save first

The command ip neigh shows the machines on our own link that this one reached lately.

![The router, 10.0.2.2, and its hardware address.](images/addr-07-neigh.png)

*The router, 10.0.2.2, and its hardware address.*

In an investigation, this is gone in minutes.

> **On a live machine, save the neighbours, routes and connections first**  
> They change within minutes. RFC 3227 puts the routing table and the ARP cache before the disk.

So save it first, with the time, the routes and the connections, in one file.

![Time, neighbours, routes, connections, into one file.](images/addr-08-save.png)

*Time, neighbours, routes, connections, into one file.*

Then take its fingerprint.

![And its fingerprint, for the notes.](images/addr-09-saved.png)

*And its fingerprint, for the notes.*

The address finds the machine, and the port finds the program. Next, looking at your network.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find your IPv4 and IPv6 addresses with ip -br addr.
2. Work out how many addresses your network has from its prefix.
3. List the TCP ports that listen with ss -tln, and look them up in /etc/services.
4. Open a web page, and find the connection with ss -tn.
5. Save date -u, ip neigh, ip route and ss -tun into one file, and hash it.

## Check yourself

1. How many addresses does a /24 network hold?

   - 24
   - 254
   - 256
   - 65,536

   <details><summary>Answer</summary>256. 8 bits are left for machines, and 2 to the 8th is 256. Two of them are kept for the network and broadcast.</details>

2. A machine is still running. What do you save first?

   - the disk
   - the neighbours, routes and connections
   - the log files
   - the home folders

   <details><summary>Answer</summary>the neighbours, routes and connections. They change in minutes. The disk can wait.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- RFC 791, RFC 4291, RFC 4632, RFC 6335
- Linux kernel documentation: ip-sysctl
- RFC 3227: guidelines for evidence collection and archiving

---

Previous: [6.1 From a home network to the internet](../../module-6-networks/6-01-from-a-home-network-to-the-internet/) · Next: [6.3 Looking at your network](../../module-6-networks/6-03-looking-at-your-network/)
