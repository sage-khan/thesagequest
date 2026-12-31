# Behind the Router

*An article to go with lesson 6.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's outline for week five opens with the fundamentals of the internet protocol. Before any address or port, the outline starts with where a machine actually sits. Our lab machine turned out to live in a small home network of its own, and this lesson walks from that network out to the internet, then back in through an office door.

## Networks by Size

Networks are named by how far they reach.

| Name | Covers | For example |
|---|---|---|
| PAN | a few metres | a phone and its earbuds |
| LAN | one home or office | everything behind your router |
| CAN | a campus | the buildings of a university |
| MAN | a city | a city's own network |
| WAN | countries | a provider's network, and the internet is the largest |

They are also named by who may reach them. The internet is open to everyone. An intranet belongs to one organisation, and only its own people get in. An extranet is the slice of that intranet opened to partners, a supplier who checks its orders, for instance.

## Ten Means Private

```
ip -br addr
ip route
```

Our machine had 10.0.2.15/24. An address that starts with 10 is private. RFC 1918 says the IANA "has reserved the following three blocks of the IP address space for private internets" (Rekhter et al. 1996) [1], and they are 10/8, 172.16/12 and 192.168/16. Nobody on the internet can reach such an address directly. The router speaks for it with its own public address, which is network address translation, or NAT. RFC 3022 calls it "a method by which IP addresses are mapped from one group to another, transparent to end users" (Srisuresh and Egevang 2001) [2].

The routing table told us the rest in two lines. One said default via 10.0.2.2, so anything that is not local goes to the router. The other said 10.0.2.0/24 is our own LAN, reached directly.

```
ping -c2 10.0.2.2
wget -S --spider https://ubuntu.com 2>&1 | grep 'HTTP/'
```

The router answered both pings, and through it a web site answered with 200 OK.

## QEMU Plays the Router

Our lab machine runs under QEMU on its user network, and QEMU acts as the home router. Its documentation draws the guest at 10.0.2.15, the gateway and DHCP server at 10.0.2.2 and DNS at 10.0.2.3. It also says the guest "behaves as if it was behind a firewall which blocks all incoming connections" (QEMU, Network emulation) [3]. A home network in miniature, in other words.

The film says ping goes no further than that router. The same page is more careful. It says "ICMP traffic in general does not work with user mode networking," that ping to the router does work, and that on Linux QEMU can use unprivileged ping sockets "to allow ping to the Internet" once the host's administrator allows them [3]. We never tried that on our host, which is why the lesson shows the way out with an HTTPS request instead.

## From Home to the Office

At home, one box does most of the work. It hands out addresses, answers questions about names and translates your private addresses into its public one. It talks to your provider's wide network, and that network joins the internet.

An office is bigger, and it has walls inside. Its LAN is split into virtual LANs, one for staff, one for printers and one for guests, with a firewall at the door. The public web server has to be reached from outside, so it gets a zone of its own. NIST's firewall guide puts it plainly, "It is common to put public-facing servers, such as web and email servers, on the DMZ" (Scarfone and Hoffman 2009) [4]. An old castle did the same with its gatehouse. Strangers were met at the gate, and nobody walked straight into the keep.

Staff who work from home come in through a VPN. NIST describes it as "a virtual network built on top of existing physical networks that provides a secure communications mechanism for data and control information transmitted between computers or networks" (Barker et al. 2020) [5]. In plain words, an encrypted tunnel from the kitchen table to the office LAN.

## A Tag on Every Frame

```
sudo ip link add link enp0s3 name enp0s3.10 type vlan id 10
ip -d link show enp0s3.10 | grep -o 'vlan protocol.*id 10'
ip -br link
sudo ip link delete enp0s3.10
```

A VLAN is a tag carried in each Ethernet frame. ip-link(8) lists the type as "vlan - 802.1q tagged virtual LAN interface" (iproute2, ip-link(8)) [6]. Our new interface, id 10, reported protocol 802.1Q and showed up as enp0s3.10@enp0s3, riding on the card it belongs to. A switch that reads the tag keeps the staff VLAN and the guest VLAN apart on the very same cable. When we had seen it, we deleted it.

For an investigator, a VLAN interface that nobody planned deserves a question. It puts the machine on a network that the drawing on the wall does not show.

## Exercises

Allow twenty minutes, in a virtual machine.

1. Find your address, your router and your own LAN with `ip -br addr` and `ip route`.
2. Check whether your address falls in one of the three private blocks.
3. Make a VLAN interface with id 10, look at it with `ip -d link`, then delete it.
4. Draw your own home network, with its devices, the router and your provider.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which of these is a private address, 192.168.1.20 or 203.0.113.20?
   <details><summary>Answer</summary>192.168.1.20, in the 192.168/16 block. 203.0.113.20 is set aside for documentation, which is why it appears in examples like this one.</details>
2. Where does a company put its public web server?
   <details><summary>Answer</summary>In the DMZ, behind the firewall and apart from the LAN.</details>
3. Your routing table says default via 10.0.2.2. What does that mean?
   <details><summary>Answer</summary>Everything that is not on your own LAN goes to 10.0.2.2, the router.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The LAN inside, the WAN outside, a firewall between them, and a VPN to come in. In the next lesson we open a packet and read what it carries, its addresses and its ports.

## References

1. Rekhter et al. 1996, "Address Allocation for Private Internets," RFC 1918, IETF, https://www.rfc-editor.org/rfc/rfc1918.txt. Accessed 21 December 2026.
2. Srisuresh and Egevang 2001, "Traditional IP Network Address Translator (Traditional NAT)," RFC 3022, IETF, https://www.rfc-editor.org/rfc/rfc3022.txt. Accessed 21 December 2026.
3. QEMU, "Network emulation," QEMU documentation, https://www.qemu.org/docs/master/system/devices/net.html. Accessed 21 December 2026.
4. Scarfone and Hoffman 2009, "Guidelines on Firewalls and Firewall Policy," NIST SP 800-41 Revision 1, https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-41r1.pdf. Accessed 21 December 2026.
5. Barker et al. 2020, "Guide to IPsec VPNs," NIST SP 800-77 Revision 1, https://doi.org/10.6028/NIST.SP.800-77r1. Accessed 21 December 2026.
6. iproute2, "ip-link(8): network device configuration," Linux manual page, https://man7.org/linux/man-pages/man8/ip-link.8.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
