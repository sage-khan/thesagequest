# The Address Finds the Machine, the Port Finds the Program

*An article to go with lesson 6.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

In one class Rahim reminded the room that we had already studied CIDR notation, "slash 16 or slash 24". This lesson works through it again on our lab machine, together with the ports that sit beside every address. A TCP or UDP packet carries two addresses and two ports, one pair for where it comes from and one for where it goes. The address finds the machine. The port finds the program on it.

## Thirty-Two Bits and a Hundred and Twenty-Eight

```
ip -4 -br addr
ip -6 -br addr
```

Our IPv4 address was 10.0.2.15/24, four numbers from 0 to 255. RFC 791 says these "addresses are fixed length of four octets (32 bits)" (Postel 1981) [1]. IPv6 addresses are four times as long, "128-bit identifiers for interfaces" in the words of RFC 4291, and they are written as eight groups of hexadecimal digits, with :: standing in for a run of zeros (Hinden and Deering 2006) [2].

| | IPv4 | IPv6 |
|---|---|---|
| Size | 32 bits | 128 bits |
| Written as | four numbers, 0 to 255 | eight groups in hex, :: skips zeros |
| Loopback | 127.0.0.1 | ::1 |
| Only on the local link | 169.254.0.0/16 | fe80::/10 |

Our machine had all of these except the 169.254 kind. The IPv6 loopback is ::1 [2]. The address that starts with fe80 is link-local, good only on the cable it sits on [2]. Its IPv4 cousin, 169.254/16, is what a machine gives itself when no DHCP server answers, and RFC 3927 says such addresses "are not suitable for communication with devices not directly connected to the same physical (or logical) link" (Cheshire et al. 2005) [3]. QEMU also hands the lab an fec0 prefix, an old site-local range, which we leave alone.

## Slash Twenty-Four

The number after the slash counts the bits that name the network. In 10.0.2.15/24 the first 24 bits, 10.0.2, are the network, and the last 8 bits pick the machine.

| Prefix | Mask | Addresses |
|---|---|---|
| /8 | 255.0.0.0 | 16,777,216 |
| /16 | 255.255.0.0 | 65,536 |
| /24 | 255.255.255.0 | 256 |
| /32 | 255.255.255.255 | 1 |

RFC 4632 gives the same arithmetic, with 256 addresses in a /24 (Fuller and Li 2006) [4]. Eight bits are left, and 2 to the 8th is 256. Two of those are kept, one for the network itself and one for broadcast, so 254 can go to machines. Rahim's slash 16 leaves 16 bits, which is 65,536.

## Who Is Listening

```
ss -tln
grep -wE '22|53|80|443' /etc/services | head
```

ss showed two listeners on our machine. One was port 53 on 127.0.0.53, the local DNS stub from lesson 5.10. The other was port 631, the printing service, listening only on loopback, so no other machine can reach it. `/etc/services` is the phone book of well-known ports, 22 for SSH, 53 for DNS on TCP and UDP, 80 for the web and 443 for the web with TLS.

The numbers come in three ranges. RFC 6335 names "the System Ports, also known as the Well Known Ports, from 0-1023," "the User Ports, also known as the Registered Ports, from 1024-49151" and "the Dynamic Ports, also known as the Private or Ephemeral Ports, from 49152-65535" (Cotton et al. 2011) [5].

| Range | Name | Used for |
|---|---|---|
| 0 to 1023 | system ports | known services such as 22, 53, 80, 443 |
| 1024 to 49151 | user ports | registered programs |
| 49152 to 65535 | dynamic ports | the client's own side |
| 32768 to 60999 | Linux's choice | what Linux really picks |

Linux does not follow the RFC's dynamic range exactly. Its kernel documentation gives ip_local_port_range defaults of "32768 and 60999 respectively" (Linux kernel, ip-sysctl) [6].

```
ss -tn
cat /proc/sys/net/ipv4/ip_local_port_range
```

We started a slow download from Ubuntu's release server and looked at it with `ss -tn`. Our side was 10.0.2.15:51892. Their side was port 443. 51892 sits inside Linux's own range, which is where an outgoing connection takes its port unless the program asks for a particular one.

## What to Save First

```
ip neigh
```

`ip neigh` shows the neighbour table. The film says it lists the machines this one has talked to lately. To be precise, it lists only neighbours on our own link, the machines whose hardware address we needed to reach them. On our lab that was the router at 10.0.2.2 and the DNS server at 10.0.2.3. A web server on the far side of the internet never appears here, because every packet to it goes through the router.

That table changes within minutes, and so do routes and connections. RFC 3227 tells an investigator to "proceed from the volatile to the less volatile," and its example order puts "routing table, arp cache, process table, kernel statistics, memory" before "disk" (Brezinski and Killalea 2002) [7]. So on a live machine we save those first, with the time, in one file, and take its fingerprint at once.

```
{ date -u; ip neigh; ip route; ss -tun; } > net-now.txt
sha256sum net-now.txt
```

The file held nine lines. Its hash went into our notes, and the file was deleted when the lesson ended.

## Exercises

Allow twenty minutes, on your own machine or a virtual one.

1. Find your IPv4 and IPv6 addresses with `ip -br addr`.
2. Work out how many addresses your network holds from its prefix.
3. List the TCP ports that listen with `ss -tln`, and look each one up in `/etc/services`.
4. Open a web page, and find that connection with `ss -tn`.
5. Save `date -u`, `ip neigh`, `ip route` and `ss -tun` into one file, and hash it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. How many addresses does a /24 network hold?
   <details><summary>Answer</summary>256. Eight bits are left for machines, and two of the 256 are kept for the network and broadcast.</details>
2. You see a connection from port 51892 to port 443. Which side is the web server?
   <details><summary>Answer</summary>The side on 443. 51892 is a port Linux picked for the client from its own range.</details>
3. A machine is still running. What do you save first?
   <details><summary>Answer</summary>The neighbours, routes and connections, with the time. They change in minutes, and the disk can wait.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The address finds the machine, the port finds the program, and the volatile things get saved before anything else. In the next lesson we look at our network the way Rahim did, card by card.

## References

1. Postel 1981, "Internet Protocol," RFC 791, IETF, https://www.rfc-editor.org/rfc/rfc791.txt. Accessed 21 December 2026.
2. Hinden and Deering 2006, "IP Version 6 Addressing Architecture," RFC 4291, IETF, https://www.rfc-editor.org/rfc/rfc4291.txt. Accessed 21 December 2026.
3. Cheshire et al. 2005, "Dynamic Configuration of IPv4 Link-Local Addresses," RFC 3927, IETF, https://www.rfc-editor.org/rfc/rfc3927.txt. Accessed 28 December 2026.
4. Fuller and Li 2006, "Classless Inter-domain Routing (CIDR): The Internet Address Assignment and Aggregation Plan," RFC 4632, IETF, https://www.rfc-editor.org/rfc/rfc4632.txt. Accessed 21 December 2026.
5. Cotton et al. 2011, "Internet Assigned Numbers Authority (IANA) Procedures for the Management of the Service Name and Transport Protocol Port Number Registry," RFC 6335, IETF, https://www.rfc-editor.org/rfc/rfc6335.txt. Accessed 21 December 2026.
6. Linux kernel, "IP Sysctl," The Linux Kernel documentation, https://docs.kernel.org/networking/ip-sysctl.html. Accessed 21 December 2026.
7. Brezinski and Killalea 2002, "Guidelines for Evidence Collection and Archiving," RFC 3227, IETF, https://www.rfc-editor.org/rfc/rfc3227.txt. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
