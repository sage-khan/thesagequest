# 5.10 Names and addresses: DNS and DHCP

*How a machine gets its address, finds names, and keeps the right time*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Three services

Three things are very important in any server environment. An address, a name, and the time.

**Three services every network needs**

| Service | What it gives | Port |
|---|---|---|
| DHCP | an address, the router, the DNS server | 67, 68 |
| DNS | the address that belongs to a name | 53 |
| NTP | the right time | 123 |

## How a machine gets its address

A new machine on the network has no address. It asks for one.

**How a machine gets an address**

| Step | Who | Says |
|---|---|---|
| Discover | client | is there a DHCP server? |
| Offer | server | you can have this address |
| Request | client | I would like that address |
| Ack | server | it is yours, for this long |

Our machine got its address this way.

![dynamic means the address was given by DHCP.](images/dns-06-lease.png)

*dynamic means the address was given by DHCP.*

The lease says how long it may keep it.

![Lent for 86400 seconds, one day. The DNS server and our address. And the router to the rest of the world.](images/dns-07-dhcpinfo.png)

*Lent for 86400 seconds, one day. The DNS server and our address. And the router to the rest of the world.*

It also brought the DNS server and our address. And the way out of the network. We connect again, and listen to the two ports.

![Asked again, it sends a request and gets a reply. The same address, renewed.](images/dns-08-renew.png)

*Asked again, it sends a request and gets a reply. The same address, renewed.*

The same address comes back.

## Names instead of numbers

Nobody wants to remember numbers. Every machine has a name.

![The machine's own name. Names it knows without asking anyone.](images/dns-01-hosts.png)

*The machine's own name. Names it knows without asking anyone.*

And a small file of names it knows by itself. Where do the other names come from? Programs ask a stub on the machine.

![Programs ask 127.0.0.53, a small stub on this machine. It passes the question to the DNS server from DHCP.](images/dns-02-stub.png)

*Programs ask 127.0.0.53, a small stub on this machine. It passes the question to the DNS server from DHCP.*

The stub asks the DNS server the network gave us. This is what Rahim's own notes showed, for one site after another.

![Answered through the stub, as in his notes. Two IPv4 and two IPv6 addresses.](images/dns-03-nslookup.png)

*Answered through the stub, as in his notes. Two IPv4 and two IPv6 addresses.*

One name can have several addresses. Rahim made the point in class that if you call a computer instructor P C, nobody needs its number.

![One line added to /etc/hosts, after a copy. The name now has an address. And it answers by name.](images/dns-04-name.png)

*One line added to /etc/hosts, after a copy. The name now has an address. And it answers by name.*

The machine finds it. And it answers.

## Why DNS is the weak spot

Rahim said it plainly. D N S is the weakest point of a network.

> **Plain DNS travels in the open, on port 53**  
> Rahim called it the weakest point of a network. Almost all DNS traffic is still unencrypted (RFC 9076). DNS over TLS or HTTPS hides it from the path, not from the resolver.

Now we listen to port fifty three while we ask for a site.

![dig asks for example.org. Question and answer, readable by anyone on the path.](images/dns-05-wire.png)

*dig asks for example.org. Question and answer, readable by anyone on the path.*

Anyone on the way can read which site we visit.

## A DNS server of your own

Your router at home does not do anything magic.

> **Your home router runs a small DHCP and DNS server**  
> dnsmasq, which we use next, is made for small networks and routers. It is in most Linux distributions.

We start the same kind of server, on one address only.

![Listen only on 127.0.0.2, so nothing else is disturbed. Pass other questions to the network's DNS server. Answer every name under lab.home itself. Started.](images/dns-09-conf.png)

*Listen only on 127.0.0.2, so nothing else is disturbed. Pass other questions to the network's DNS server. Answer every name under lab.home itself. Started.*

What it cannot answer goes on to the server of the network. Names under lab dot home, it answers itself. And it runs. It knows the names in the hosts file.

![Names from /etc/hosts. Its own lab.home names. Everything else, passed on.](images/dns-10-ask.png)

*Names from /etc/hosts. Its own lab.home names. Everything else, passed on.*

Its own names. And it passes the rest on. His notes used other servers. Here is what Ubuntu uses today.

**His notes, and today**

| Service | In manual 4.3 | On Ubuntu today |
|---|---|---|
| DHCP server | isc-dhcp-server | Kea; isc-dhcp got its last release in 2022 |
| DNS server | bind9 | bind9, or dnsmasq on small networks |
| Time | ntp | chrony, the default since 25.10 |

## The right time

The third service is the clock.

![The clock is kept in time by the NTP service.](images/dns-11-time.png)

*The clock is kept in time by the NTP service.*

The star marks the server the clock follows.

![The star marks the server it follows now. Plus means combined with it, and minus means kept in reserve.](images/dns-11-time.png)

*The star marks the server it follows now. Plus means combined with it, and minus means kept in reserve.*

The other servers stand by.

## Names that lie

The way a name becomes an address can be bent, too.

> **One line in /etc/hosts can send a name to a different machine**  
> Names in it are answered from the file, before any DNS server is asked. Check it after a break-in. DHCP leases, in turn, say which machine had which address, and when.

> **Nobody is born knowing this. Ask**  
> Rahim, when the room went quiet after the whiteboard.

If something is not clear, ask. Nobody is born knowing everything. D H C P gives the address, D N S finds the name, and N T P keeps the time. Next, from a home network to the internet.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find your address, lease time, router and DNS server with ip addr and nmcli.
2. Copy /etc/hosts, add a name for another machine, and ping it by name.
3. Run dnsmasq on 127.0.0.2 with your own lab.home names, and ask it with dig.
4. Check the clock with timedatectl and chronyc sources.

## Check yourself

1. On which port does plain DNS travel?

   - 22
   - 53
   - 67
   - 443

   <details><summary>Answer</summary>53. UDP and TCP port 53.</details>

2. Your address line says dynamic. Who gave the address?

   - you typed it
   - a DHCP server
   - the DNS server
   - the kernel chose it

   <details><summary>Answer</summary>a DHCP server. It is lent for a time, then renewed.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- RFC 1035, RFC 2131, RFC 9076
- systemd-resolved(8), resolvectl(1), hosts(5), chronyc(1)
- ISC: ISC DHCP end of life; Ubuntu Server docs: Kea, time synchronisation
- dnsmasq documentation

---

Previous: [5.9 LVM and ZFS on a running system](../../module-5-desktops-sources-and-remote-work/5-09-lvm-and-zfs-on-a-running-system/) · Next: [6.1 From a home network to the internet](../../module-6-networks/6-01-from-a-home-network-to-the-internet/)
