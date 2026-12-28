# 6.5 Watching traffic

*tcpdump, tshark and Wireshark, from a live look to a saved capture*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Seeing packets

Rahim's work notes have two lines here. Install Wireshark, then run it.

Before the window, the tools around it.

**Three tools, one capture format**

| Tool | What it is | Use it for |
|---|---|---|
| tcpdump | terminal, small | capturing, on any server |
| tshark | terminal, Wireshark inside | filters and answers in text |
| Wireshark | a window | looking around a capture |

tcpdump shows packets as they pass. Here, a name lookup going out.

![A name lookup, seen as it leaves: debian.org.](images/ws-01-live.png)

*A name lookup, seen as it leaves: debian.org.*

While it runs, the card is in promiscuous mode.

![While tcpdump runs, the card takes in every frame.](images/ws-02-promisc.png)

*While tcpdump runs, the card takes in every frame.*

That is the trace a capture leaves behind.

## A capture as evidence

For an investigation, write the packets to a file.

![186 packets into a file. -Z student: the file is ours, not root's.](images/ws-12-cap4.png)

*186 packets into a file. -Z student: the file is ours, not root's.*

And treat that file like any other evidence.

On Ubuntu today, a surprise. tshark will not read the file.

![Our own file, in our home folder, and tshark refuses.](images/ws-10-denied.png)

*Our own file, in our home folder, and tshark refuses.*

The kernel log names the reason.

![The kernel log says why: AppArmor, profile tshark.](images/ws-11-why.png)

*The kernel log says why: AppArmor, profile tshark.*

So keep captures where tshark is allowed to look.

## Asking the capture questions

First, where did this machine connect?

![Every connection this machine opened: SYN without ACK.](images/ws-04-syn.png)

*Every connection this machine opened: SYN without ACK.*

Plain web traffic shows the host and the page.

![Plain HTTP: the host and the page asked for.](images/ws-05-http.png)

*Plain HTTP: the host and the page asked for.*

Without Encrypted Client Hello, encrypted traffic still shows the server's name.

![Without Encrypted Client Hello, the server name is in the clear.](images/ws-06-sni.png)

*Without Encrypted Client Hello, the server name is in the clear.*

That one field answers a lot in an investigation.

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

![The same filters go in this bar. Date and time, as his notes asked: -t ad.](images/ws-08-gui.png)

*The same filters go in this bar. Date and time, as his notes asked: -t ad.*

His incident response notes set the time to date and time first. His notes went through these menus one by one.

**His IR notes, in Wireshark**

| Menu | Why |
|---|---|
| View, Time Display Format | match packets to the time of an event, UTC if the network uses it |
| View, Name Resolution | names instead of bare addresses |
| Follow, TCP Stream | read one conversation from start to end |
| File, Export Objects, HTTP | pull out the files that were sent |

One change to his habit.

When we were done, we cleaned up.

![Capture deleted, tools removed, card back to normal, sudo locked.](images/ws-09-gone.png)

*Capture deleted, tools removed, card back to normal, sudo locked.*

## Your turn

Now in a virtual machine of your own.

A short check. A site uses HTTPS. What can the capture still show?

The server name. Why did tshark refuse the file in the home folder?

The AppArmor profile is the reason, as we saw earlier. Capture to a file, hash it, then ask it questions. Next, databases.

## Your turn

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

## Sources

- tcpdump manual
- tshark and Wireshark manuals
- Wireshark wiki: capture privileges
- AppArmor profile for tshark and the user-tmp abstraction
