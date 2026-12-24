# 6.1 From a home network to the internet

*LAN and WAN, private addresses, VLANs, a DMZ and a VPN*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Networks by size

Rahim's outline for this week starts with the internet protocol. First, where our machine sits.

Networks have names by their size.

**Networks by size**

| Name | Covers | For example |
|---|---|---|
| PAN | a few metres | a phone and its earbuds |
| LAN | one home or office | everything behind your router |
| CAN | a campus | the buildings of a university |
| MAN | a city | a city's own network |
| WAN | countries | an ISP's network; the internet is the largest |

And by who is allowed to reach them.

**Internet, intranet, extranet**

| Name | Who can reach it |
|---|---|
| Internet | everyone |
| Intranet | only the people of one organisation |
| Extranet | a part of the intranet opened to partners |

## Our own little network

Here is the address of our machine.

![Our machine: 10.0.2.15.](images/nets-01-addr.png)

*Our machine: 10.0.2.15.*

It starts with ten, so it is private.

Where do packets go? Everything that is not local goes to the router.

![default: everything else goes to the router, 10.0.2.2. Our own LAN, 10.0.2.0/24, reached directly.](images/nets-01-addr.png)

*default: everything else goes to the router, 10.0.2.2. Our own LAN, 10.0.2.0/24, reached directly.*

Machines on our own network are reached directly. The router answers.

![The router answers. And through it, a web site on the internet.](images/nets-02-gw.png)

*The router answers. And through it, a web site on the internet.*

And through it we reach a web site. So our lab is a small home network.

## From home to the office

At home, your devices sit behind a router that gives addresses, finds names and translates.

![nets](images/nets-5.png)

The router talks to your provider's wide network, and that joins the internet. An office is bigger. Its LAN is split into virtual LANs, and a firewall stands at the door. The web server must be open to the world, so it sits in a zone of its own, the DMZ. And staff come in from home through the VPN, an encrypted tunnel.

## A VLAN on our machine

A virtual network, or VLAN, is a tag on each frame. Make one on our network card.

![A VLAN interface, id 10, on our network card. Its frames carry an 802.1Q tag.](images/nets-03-vlan.png)

*A VLAN interface, id 10, on our network card. Its frames carry an 802.1Q tag.*

The tag is the 802.1Q standard. It appears next to the card it belongs to. Then we delete it again.

![The new interface rides on enp0s3.](images/nets-04-links.png)

*The new interface rides on enp0s3.*

## Your turn

Now look at your own network.

A short check. Which of these addresses is private?

One nine two one six eight, one of the three private blocks. Where does a company put its public web server?

In the DMZ, behind the firewall and apart from the LAN. The LAN inside, the WAN outside, a firewall between them, and the VPN to come in. Next, addresses, ports and packets.

## Your turn

1. Find your address, your router and your own LAN with ip -br addr and ip route.
2. Check whether your address is in one of the three private blocks.
3. In a virtual machine, make a VLAN interface with id 10, look at it, then delete it.
4. Draw your own home network: devices, router, ISP.

## Check yourself

1. Which of these is a private address?

   - 8.8.8.8
   - 192.168.1.20
   - 9.9.9.9
   - 104.20.26.136

   <details><summary>Answer</summary>192.168.1.20. 192.168/16 is one of the three private blocks.</details>

2. Where does a company put its public web server?

   - in the staff VLAN
   - in the DMZ
   - on the home router
   - inside the VPN

   <details><summary>Answer</summary>in the DMZ. Open to the outside, behind the firewall, apart from the LAN.</details>

## Sources

- RFC 1918, RFC 3022
- ip-link(8); QEMU documentation: network emulation
- NIST SP 800-41r1: firewalls and firewall policy
- NIST SP 800-77r1: guide to IPsec VPNs
