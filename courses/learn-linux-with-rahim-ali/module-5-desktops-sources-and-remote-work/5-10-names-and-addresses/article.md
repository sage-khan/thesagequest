# An Address, a Name and the Time

*An article to go with lesson 5.10 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim opened this class with one sentence. Three things are very important in any server environment. Every machine needs an address, it needs to turn names into addresses, and it needs the right time. Three small services do that work on every network, from a home router to a data centre, and this lesson looks at each one on our own lab machine.

| Service | What it gives | Port |
|---|---|---|
| DHCP | an address, the router, the DNS server | 67, 68 |
| DNS | the address that belongs to a name | 53 |
| NTP | the right time | 123 |

## How a Machine Gets Its Address

A new machine on the network has no address, so it asks for one. DHCP does it in four messages, defined in RFC 2131 (Droms 1997) [1].

| Step | Who | Says |
|---|---|---|
| Discover | client | is there a DHCP server? |
| Offer | server | you can have this address |
| Request | client | I would like that address |
| Ack | server | it is yours, for this long |

The standard describes DHCPDISCOVER as a "client broadcast to locate available servers," and DHCPACK as the server's reply "with configuration parameters, including committed network address" [1]. Messages to the server go to port 67 and messages to the client to port 68 [1].

```
ip addr show
nmcli device show | grep -i dhcp4
```

On our lab machine the address line said dynamic, which means DHCP gave it. nmcli showed the lease, 86400 seconds or one day, along with the DNS server and the router, the way out of the network. We then connected again while listening with tcpdump on ports 67 and 68, and saw a request and a reply. The same address came back, renewed. That renewal is the third case the RFC lists for DHCPREQUEST, "extending the lease on a particular network address" [1].

## Names Instead of Numbers

Nobody wants to remember numbers, so every machine has a name, and a small file of names it knows by itself.

```
cat /etc/hosts
```

The hosts file is a "static table lookup for hostnames" (Linux man-pages, hosts(5)) [2]. Rahim's point in class was that you can call a computer instructor-pc and nobody needs its number. We copied the file first, added one line, and the name answered. On a real network the line would look like this, with a documentation address standing in for a real one.

```
sudo cp /etc/hosts /etc/hosts.bak
echo '192.0.2.20  instructor-pc' | sudo tee -a /etc/hosts
getent hosts instructor-pc
```

Every other name comes from DNS. Programs on Ubuntu ask a small stub on the machine itself. systemd-resolved "provides a local DNS stub listener on the IP addresses 127.0.0.53 and 127.0.0.54 on the local loopback interface" (systemd, systemd-resolved.service(8)) [3], and passes each question on to the DNS server that DHCP gave us.

```
resolvectl status
nslookup example.org
```

His own notes held a loop of nslookup over popular sites, and every answer in them came from 127.0.0.53, the same stub. Ours did too, and one name came back with two IPv4 and two IPv6 addresses.

## Why DNS Is the Weak Spot

Rahim said it plainly. DNS is the weakest point of a network. What can be shown is this. DNS runs on port 53 over UDP and TCP (Mockapetris 1987, RFC 1035) [4], and the IETF's own privacy analysis says that "almost all this DNS traffic is currently sent unencrypted" (Wicinski 2021, RFC 9076) [5].

```
sudo tcpdump -i any -n port 53 &
dig example.org
```

We listened on port 53 while dig asked for example.org. Question and answer were in clear text, readable by anyone on the path. DNS over TLS or over HTTPS hides the question from the path, and RFC 9076 notes their "increasing deployment" [5]. The resolver you send it to still sees every name.

## A DNS Server of Your Own

Your router at home does nothing magic. dnsmasq "provides network infrastructure for small networks: DNS, DHCP, router advertisement and network boot," and is "suitable for resource constrained routers and firewalls" (dnsmasq, Dnsmasq) [6]. We started the same kind of server on our lab machine, on one loopback address only, so that nothing else was disturbed.

```
cat > /tmp/lab-dns.conf <<'EOF'
listen-address=127.0.0.2
bind-interfaces
no-resolv
server=<the DNS server from DHCP>
address=/lab.home/127.0.0.9
pid-file=/tmp/lab-dns.pid
EOF
sudo dnsmasq -C /tmp/lab-dns.conf
dig @127.0.0.2 instructor-pc
dig @127.0.0.2 www.lab.home
dig @127.0.0.2 example.org
```

It answered names from the hosts file, its own lab.home names, and passed everything else on to the network's server. Then we stopped it with `sudo kill $(cat /tmp/lab-dns.pid)` and put the hosts file back, checked against a checksum taken before.

His notes used other servers. Here is what Ubuntu uses today.

| Service | In his manual | On Ubuntu today |
|---|---|---|
| DHCP server | isc-dhcp-server | Kea, the successor |
| DNS server | bind9 | bind9, or dnsmasq on small networks |
| Time | ntp | chrony, the default since 25.10 |

ISC says the versions of ISC DHCP "released on October 5, 2022, are the last maintenance versions of this software that ISC plans to publish" (ISC, ISC DHCP Server has reached EOL) [7]. Ubuntu's guide calls Kea "the DHCP server developed by ISC to replace isc-dhcp" (Ubuntu Server documentation, How to install and configure isc-kea) [8]. For time, Ubuntu's documentation says chrony "is replacing systemd-timesyncd as the default in Ubuntu 25.10 and ntpdate / ntpd, which was the default before Ubuntu 18.04 LTS" (Ubuntu Server documentation, About time synchronisation) [9].

## The Right Time

```
timedatectl
chronyc sources
```

timedatectl said the clock was kept in time by the NTP service. In chronyc's list, a star "indicates the best source which is currently selected for synchronisation," a plus marks "other sources selected for synchronisation, which are combined with the best source," and a minus a source that is "selectable for synchronisation, but not currently selected" (chrony, chronyc(1)) [10]. Lesson 4.8 showed why every log needs this.

## Names That Lie

The way a name becomes an address can be bent, too. On Ubuntu the line in `/etc/nsswitch.conf` reads `hosts: files mdns4_minimal [NOTFOUND=return] dns`, and its manual explains that "the order of the services on the line determines the order in which those services will be queried" (glibc, nsswitch.conf(5)) [11]. Files come first. One line added to `/etc/hosts` therefore sends a name to a different machine before any DNS server is asked. systemd-resolved reads the file as well, so the stub gives the same false answer [3]. Check the file after a break-in, and compare it with a known copy. DHCP leases, in turn, say which machine had which address and when, which an investigator needs to put a name to an address in an old log.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Find your address, lease time, router and DNS server with `ip addr` and nmcli.
2. Copy `/etc/hosts`, add a name for another machine, and look it up with getent.
3. Run dnsmasq on 127.0.0.2 with your own lab.home names, and ask it with dig.
4. Watch port 53 with tcpdump while dig asks for a name.
5. Check the clock with timedatectl and `chronyc sources`.
6. Put the hosts file back and compare it with your copy.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. On which port does plain DNS travel?
   <details><summary>Answer</summary>Port 53, over UDP and TCP.</details>
2. Your address line says dynamic. Who gave the address?
   <details><summary>Answer</summary>A DHCP server. It is lent for a time, then renewed.</details>
3. Why can one line in /etc/hosts redirect a website?
   <details><summary>Answer</summary>The hosts file is read before DNS, so its answer wins.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's other lesson from that day stays with me too. When the room went quiet after the whiteboard, he told us that nobody is born knowing this, so ask. DHCP gives the address, DNS finds the name, NTP keeps the time. In the next lesson we go from a home network to the internet.

## References

1. Droms 1997, "Dynamic Host Configuration Protocol," RFC 2131, IETF, https://www.rfc-editor.org/rfc/rfc2131.txt. Accessed 21 December 2026.
2. Linux man-pages, "hosts(5): static table lookup for hostnames," https://man7.org/linux/man-pages/man5/hosts.5.html. Accessed 21 December 2026.
3. systemd, "systemd-resolved.service(8): Network Name Resolution manager," Linux manual page, https://man7.org/linux/man-pages/man8/systemd-resolved.service.8.html. Accessed 21 December 2026.
4. Mockapetris 1987, "Domain Names: Implementation and Specification," RFC 1035, IETF, https://www.rfc-editor.org/rfc/rfc1035.txt. Accessed 21 December 2026.
5. Wicinski 2021, "DNS Privacy Considerations," RFC 9076, IETF, https://www.rfc-editor.org/rfc/rfc9076.txt. Accessed 21 December 2026.
6. dnsmasq, "Dnsmasq: network services for small networks," https://thekelleys.org.uk/dnsmasq/doc.html. Accessed 21 December 2026.
7. ISC, "ISC DHCP Server has reached EOL," https://www.isc.org/blogs/isc-dhcp-eol/. Accessed 21 December 2026.
8. Ubuntu Server documentation, "How to install and configure isc-kea," https://ubuntu.com/server/docs/how-to/networking/install-isc-kea/. Accessed 21 December 2026.
9. Ubuntu Server documentation, "About time synchronisation," https://ubuntu.com/server/docs/explanation/networking/about-time-synchronisation/. Accessed 21 December 2026.
10. chrony, "chronyc(1): command-line interface for chrony daemon," chrony 4.8 documentation, https://chrony-project.org/doc/4.8/chronyc.html. Accessed 21 December 2026.
11. glibc, "nsswitch.conf(5): Name Service Switch configuration file," manual page as installed with Ubuntu 24.04. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
