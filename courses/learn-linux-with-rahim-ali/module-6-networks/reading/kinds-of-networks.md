# Kinds of Networks, Near and Far

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 6](../README.md). Goes with lesson [6.1](../6-01-from-a-home-network-to-the-internet/).

Rahim handed his class three chapters on networks before any Linux command touched one. Lesson 6.1 tells the story from a home
network to the internet. This reading adds the names and the pieces of history those chapters went through, in our own words.

## Who Serves Whom

In a peer-to-peer network every computer is equal. Each shares its own folders or printer and decides who may use them, which
works for a handful of machines in a small office and becomes a muddle beyond that, since there is no single place to manage
accounts or backups. In a client-server network some machines, the servers, offer a service (files, mail, a database, logins)
and the others, the clients, use it. Accounts, rights and backups live in one place. Almost every network you will run on Linux
is client-server, even when the "server" is a small box in a cupboard. File sharing apps and some chat systems still use
peer-to-peer ideas across the internet.

## From the Desk to the World

Networks are often named by their reach:

- a PAN (personal area network) connects one person's devices, a phone and earbuds over Bluetooth;
- a LAN (local area network) covers a home, an office or a floor, usually with Ethernet and Wi-Fi;
- a CAN (campus area network) joins the LANs of several buildings of one university, hospital or factory;
- a MAN (metropolitan area network) spans a city, often run by a provider or a city government;
- a WAN (wide area network) connects places far apart, and the internet is the largest of them.

An intranet is a private network that uses the same protocols as the internet, for the people of one organisation. An extranet
opens part of it to chosen outsiders, such as suppliers. A DMZ is a separate network between the internet and the inside,
where the servers that the public must reach (a web server, a mail gateway) are kept, so that breaking into one of them does not
open the inside. A VPN carries private traffic across a public network, encrypted, as if the two ends were on one LAN (lesson
6.1 draws these).

## Inside the LAN

A hub repeated every frame to every port, so all machines shared one channel and saw each other's traffic. A bridge joined two
segments and passed on only what had to cross. A switch is a bridge with many ports; it learns which MAC address sits on which
port and sends each frame only there, which is why a capture on a switched network needs a mirror port or a tap (the reading of Module 11 explains
both). A VLAN
splits one switch into several separate LANs, for instance staff, guests and cameras, each with its own address range. Wi-Fi
joins the LAN without cables, and the access point is in effect a bridge between the radio and the wire.

## How Far Networks Grew

WANs began on the telephone network, and two ways of sending data are at the bottom of their history. Circuit switching sets up a
fixed path for the whole call, as a telephone call does, and keeps it whether anything is sent or not. Packet switching cuts the
data into packets, each finding its own way, and shares the lines among everyone; the internet is packet-switched.

Organisations joined their sites in turn with:

- dial-up modems over ordinary telephone lines, up to 56 kbit/s;
- leased lines, a permanent circuit rented from the telephone company, such as the T1 of 1.544 Mbit/s in North America or the E1
  of 2.048 Mbit/s elsewhere;
- ISDN, a digital telephone line with two 64 kbit/s channels;
- X.25, frame relay and ATM, packet services of the telephone companies, each faster than the one before, now mostly retired;
- SONET and SDH, the optical backbones the carriers built underneath;
- MPLS, the private network services that replaced frame relay for many companies.

Homes and small offices reach the internet today by broadband, which means DSL over the copper telephone line, cable over the TV
network, fibre to the building or the home (FTTx), fixed wireless, satellite, or a mobile network (4G and 5G). The name of the
technology matters less to a Linux administrator than what it gives, namely the speed in each direction, the delay, and whether
the address you get is public or shared behind the provider's own NAT.

## Sources

- IEEE 802.1Q (VLANs) and 802.11 (Wi-Fi) overviews from the IEEE standards association.
- ITU-T G.703 for E1, ANSI T1.403 for T1, as summarised in the ITU and ANSI catalogues.
