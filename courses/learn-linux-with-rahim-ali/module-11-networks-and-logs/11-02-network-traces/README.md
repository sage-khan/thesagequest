# 11.2 Network traces of an incident

*Every attack has to cross the network*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 11](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Where the evidence is

This lesson is about the network. It keeps records the attacker usually cannot reach.

> **An attacker can clean a machine. The network devices kept their own records**  
> Know where those records are, and who can get them for you, before the incident.

Here is where they are.

**Where network evidence lives**

| Device | What it keeps |
|---|---|
| switch | which device is on which port (its CAM table); a mirror port for capturing |
| router | routes, and flow records: who talked to whom, how much |
| firewall | allowed and blocked connections, alerts, changes to its rules |
| IDS or IPS | alerts on known attacks; an IPS can also block them |
| web proxy | every site visited, by which machine |
| login server | good and failed logins across the network |
| DHCP server | which machine had which address, and when |

A map tells you which ones to ask.

> **Keep a current map of your network. It tells you which devices the traffic crossed**  
> Traffic between your own machines is east-west; traffic in and out through the firewall is north-south. Attackers move east-west too.

## What to look for

Here is what to look for.

**What to look for**

1. Scanning: one source, many ports or many machines.
2. The first infection: a download just before the trouble.
3. Moving sideways: logins from one inside machine to others.
4. Command and control: a machine calling out at regular times.
5. Data leaving: large transfers to somewhere new.

Routers and switches record flows.

**A flow record**

| Field | Meaning |
|---|---|
| source and destination address | who talked to whom |
| source and destination port | the destination port usually names the service |
| protocol | TCP, UDP, ICMP |
| packets, bytes | how much |
| first and last seen | when |

Two ports deserve attention.

> **Port 22 is SSH; port 445 is Windows file sharing. Both are normal, and both are used to move sideways**  
> Ask whether that machine usually talks to that one on that port.

## A capture of our own

Now a capture of our own.

![Our own small incident, captured on the lab machine. Hash the capture first.](images/net-00-capture.png)

*Our own small incident, captured on the lab machine. Hash the capture first.*

Our first read fails. tshark is not allowed to open files in the home folder.

![tshark may not open it, though anyone may read the file. The kernel names the cause, AppArmor's profile for tshark (lesson 8.5).](images/net-00b-denied.png)

*tshark may not open it, though anyone may read the file. The kernel names the cause, AppArmor's profile for tshark (lesson 8.5).*

The kernel log tells us why. On Ubuntu, tshark is fenced in by AppArmor, the guard we met in lesson 8.5. So we copy the capture to a working folder and check that the copy has the same hash. From here on we work on the copy, never on the original.

![So we work on a copy in /tmp. Its hash matches the original.](images/net-00c-copy.png)

*So we work on a copy in /tmp. Its hash matches the original.*

First, who talked to whom.

![tshark, Wireshark without the windows. Its conversations table reads like flow records.](images/net-01-conv.png)

*tshark, Wireshark without the windows. Its conversations table reads like flow records.*

Here is a scan.

![One attempt on each of eleven ports in a row is a scan.](images/net-02-scan.png)

*One attempt on each of eleven ports in a row is a scan.*

Here are the web requests.

![A file fetched over the web, with the date and time of each request. Then the same small request, again and again.](images/net-03-http.png)

*A file fetched over the web, with the date and time of each request. Then the same small request, again and again.*

Always with the real time.

> **Show packets with their real date and time, so they line up with the logs**  
> In Wireshark it is under View, Time Display Format. Captures store UTC, so set the display, and note UTC.

Look at the repeated request.

![A little over two seconds apart, every time. People do not click that regularly; programs do.](images/net-03-http.png)

*A little over two seconds apart, every time. People do not click that regularly; programs do.*

Now follow the download.

![Following the stream shows the request as it was sent. And the answer, 200 OK, carries 30 bytes labelled as Word.](images/net-05-follow.png)

*Following the stream shows the request as it was sent. And the answer, 200 OK, carries 30 bytes labelled as Word.*

And take the file out.

![Every file sent over HTTP, taken out of the capture. The same hash as the file on the server proves this is what was sent.](images/net-06-export.png)

*Every file sent over HTTP, taken out of the capture. The same hash as the file on the server proves this is what was sent.*

One warning about names.

> **Names resolved today may not be the names of that day**  
> Wireshark's guide warns that resolved names may be missing later or on another machine. Record the addresses.

Then we clean up.

![The lab removed, the tools taken off again, and sudo locked.](images/net-07-clean.png)

*The lab removed, the tools taken off again, and sudo locked.*

Know where the network keeps its records, and read them with the right time. Next, logs on Linux.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Capture your loopback while you fetch a file and run a loop that calls out every few seconds.
2. Find the file's request and its time, and the loop's interval.
3. Export the file from the capture and compare its hash.

## Check yourself

1. One machine sent one attempt to each of hundreds of ports. What is it?

   - a backup
   - a scan
   - a software update
   - a printer

   <details><summary>Answer</summary>a scan. One source, many ports.</details>

2. Requests to the same address, exactly every 60 seconds, all night. What do you suspect?

   - a user browsing
   - command and control
   - a full disk
   - nothing

   <details><summary>Answer</summary>command and control. Programs call out on a timer; people do not.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Networks and logs as evidence](../reading/networks-and-logs-as-evidence.md) (reading)

## Sources

- tshark and tcpdump manual pages
- Wireshark User's Guide, name resolution
- RFC 3954 (NetFlow version 9) and RFC 7011 (IPFIX)
- Rahim's incident response programme, session 3.3

---

Previous: [11.1 First-line response, as a role play](../../module-11-networks-and-logs/11-01-first-line-response-role-play/) · Next: [11.3 Logs on Linux](../../module-11-networks-and-logs/11-03-logs-on-linux/)
