# 6.5 Watching traffic

*tcpdump, tshark and Wireshark, from a live look to a saved capture*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 6](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Seeing packets

Rahim's work notes have two lines here. Install Wireshark, then run it. Before the window, the tools around it.

**Three tools, one capture format**

| Tool | What it is | Use it for |
|---|---|---|
| tcpdump | terminal, small | capturing, on any server |
| tshark | terminal, Wireshark inside | filters and answers in text |
| Wireshark | a window | looking around a capture |

tcpdump shows packets as they pass. Here, a name lookup going out.

![A name lookup for debian.org, seen as it leaves.](images/ws-01-live.png)

*A name lookup for debian.org, seen as it leaves.*

While it runs, the card is in promiscuous mode.

![While tcpdump runs, the card takes in every frame.](images/ws-02-promisc.png)

*While tcpdump runs, the card takes in every frame.*

That is the trace a capture leaves behind.

> **Promiscuity rises while a capture runs, and falls when it ends**  
> tcpdump -p leaves the card alone. Lesson 6.3 showed how to look for it.

## A capture as evidence

For an investigation, write the packets to a file.

![186 packets into a file. With -Z student, the file is ours, not root's.](images/ws-12-cap4.png)

*186 packets into a file. With -Z student, the file is ours, not root's.*

And treat that file like any other evidence.

> **A capture is evidence. Hash it as soon as it is written**  
> sha256sum lab.pcap, the same as any saved file in lesson 6.2.

On Ubuntu today, a surprise. tshark will not read the file.

![Our own file, in our home folder, and tshark refuses.](images/ws-10-denied.png)

*Our own file, in our home folder, and tshark refuses.*

The kernel log names the reason.

![The kernel log gives the reason, the AppArmor profile tshark.](images/ws-11-why.png)

*The kernel log gives the reason, the AppArmor profile tshark.*

So keep captures where tshark is allowed to look.

> **On Ubuntu 26.04, tshark may open only your own files in /tmp, /var/tmp or ~/tmp**  
> Keep captures in ~/tmp, or feed one in with tshark -r - < lab.pcap.

## Asking the capture questions

First, where did this machine connect?

![Every connection this machine opened shows as SYN without ACK.](images/ws-04-syn.png)

*Every connection this machine opened shows as SYN without ACK.*

Plain web traffic shows the host and the page.

![Plain HTTP shows the host and the page asked for.](images/ws-05-http.png)

*Plain HTTP shows the host and the page asked for.*

Without Encrypted Client Hello, encrypted traffic still shows the server's name.

![Without Encrypted Client Hello, the server name is in the clear.](images/ws-06-sni.png)

*Without Encrypted Client Hello, the server name is in the clear.*

That one field answers a lot in an investigation.

> **HTTPS hides the page, but the hello usually names the server**  
> The TLS Client Hello carries the server name, unless Encrypted Client Hello (RFC 9849) hides it. A capture shows where a machine went, even when it cannot show what it read.

And files that went over plain HTTP can be pulled out.

![The page itself, pulled out of the capture. %2f is the slash.](images/ws-07-export.png)

*The page itself, pulled out of the capture. %2f is the slash.*

Here are the filters we used.

**Filters from this lesson**

| Filter | Shows |
|---|---|
| tcp.flags.syn==1 and tcp.flags.ack==0 | connections opened |
| http.request | web requests in clear text |
| tls.handshake.type==1 | TLS hellos, with server names |
| dns | name lookups |

## Wireshark, as in his notes

Wireshark opens the same file in a window.

![The same filters go in this bar. Date and time, as his notes asked, come from -t ad.](images/ws-08-gui.png)

*The same filters go in this bar. Date and time, as his notes asked, come from -t ad.*

His incident response notes set the time to date and time first. His notes went through these menus one by one.

**His IR notes, in Wireshark**

| Menu | Why |
|---|---|
| View, Time Display Format | match packets to the time of an event, UTC if the network uses it |
| View, Name Resolution | names instead of bare addresses |
| Follow, TCP Stream | read one conversation from start to end |
| File, Export Objects, HTTP | pull out the files that were sent |

One change to his habit.

> **Rahim ran sudo wireshark. Run the window as yourself instead**  
> Wireshark's own advice is that only dumpcap needs privileges to capture. The rest of Wireshark is far safer as a normal user.

When we were done, we cleaned up.

![Capture deleted, tools removed, card back to normal, sudo locked.](images/ws-09-gone.png)

*Capture deleted, tools removed, card back to normal, sudo locked.*

Capture to a file, hash it, then ask it questions. Next, databases.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Install tcpdump and tshark.
2. Capture into ~/tmp/lab.pcap with -Z and your own user name while you open one web page.
3. Hash the file with sha256sum.
4. List the connections, the HTTP requests and the TLS server names.
5. Export the HTTP objects and look at what came out.

## Check yourself

1. A site uses HTTPS. What can the capture still show?

   - the password typed
   - the server name
   - the page text
   - nothing at all

   <details><summary>Answer</summary>the server name. The server name travels in the TLS hello, before encryption starts, unless the site uses Encrypted Client Hello.</details>

2. Why did tshark refuse a file in the home folder?

   - wrong owner
   - the file was empty
   - its AppArmor profile
   - it needs sudo

   <details><summary>Answer</summary>its AppArmor profile. On 26.04 tshark may open only your own files in /tmp, /var/tmp and ~/tmp.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- tcpdump manual
- tshark and Wireshark manuals
- Wireshark wiki: capture privileges
- AppArmor profile for tshark and the user-tmp abstraction

---

Previous: [6.4 Netplan, NetworkManager and a bridge](../../module-6-networks/6-04-netplan-networkmanager-and-a-bridge/) · Next: [7.1 Databases and MariaDB](../../module-7-your-own-server/7-01-databases-and-mariadb/)
