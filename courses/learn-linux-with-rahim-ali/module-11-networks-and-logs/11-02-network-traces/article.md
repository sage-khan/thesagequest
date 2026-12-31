# The Network Remembers

*An article to go with lesson 11.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Every attack has to cross the network. An attacker can clean a machine, and the switches, routers and firewalls along the way have kept their own records. Rahim's session on network evidence ran to twenty-seven slides, from where those records live to Wireshark's filters, and his capture was real malware traffic, which this course does not use. Ours is a small incident of our own on the loopback of our lab machine, Ubuntu 26.04.1, captured with tcpdump and read with tshark, the command-line form of Wireshark.

## Where the Records Are

Know where these records are, and who can get them for you, before the incident.

| Device | What it keeps |
|---|---|
| switch | which device is on which port, in its CAM table, and a mirror port for capturing |
| router | routes, and flow records of who talked to whom and how much |
| firewall | allowed and blocked connections, alerts, changes to its rules |
| IDS or IPS | alerts on known attacks, and an IPS can also block them |
| web proxy | every site visited, by which machine |
| login server | good and failed logins across the network |
| DHCP server | which machine had which address, and when |

A current map of the network tells you which of these the traffic crossed. Traffic between your own machines is east-west, and traffic in and out through the firewall is north-south. Attackers move east-west too, which is why a firewall at the edge sees only part of the story.

## What to Look For

- Scanning, one source trying many ports or many machines.
- The first infection, a download just before the trouble.
- Moving sideways, logins from one inside machine to others.
- Command and control, a machine calling out at regular times.
- Data leaving, large transfers to somewhere new.

Routers and switches summarise traffic as flows. IPFIX, the IETF's standard for exporting them, says "a Flow Record contains measured properties of the Flow (e.g., the total number of bytes for all the Flow's packets) and usually contains characteristic properties of the Flow (e.g., source IP address)" (Claise et al. 2013) [1]. Cisco's NetFlow version 9, described in RFC 3954, is its ancestor (Claise 2004) [2]. In practice a record carries the source and destination address, the ports, the protocol, the packets and bytes, and the first and last time seen. The destination port usually names the service. Port 22 is SSH and port 445 is Windows file sharing. Both are normal, and both are used to move sideways, so the question is whether that machine usually talks to that one on that port.

## Our Capture, and a Locked Door

We captured the incident to a file and hashed it first.

```
cd ~/net-lab; ls -l case.pcap; sha256sum case.pcap
```

The file was 11,426 bytes, readable by anyone, and its hash began 9c979d9e943b5d32. Then the first read failed.

```
tshark -r case.pcap -c 1 2>&1 | tail -1; sudo journalctl -k --since '-1 min' --no-pager | grep -o 'apparmor="DENIED".*' | tail -1
```

tshark said "You don't have permission to read the file," and the kernel log said why, apparmor="DENIED" operation="open" profile="tshark" name="/home/student/net-lab/case.pcap". On Ubuntu, AppArmor, the guard we met in lesson 8.5, fences tshark in. Its profile grants file access through the user-tmp abstraction, for files the user owns in places such as /tmp (AppArmor, tshark profile) [3]. So we copied the capture to a working folder and checked the copy.

```
mkdir -p /tmp/work && cp ~/net-lab/case.pcap /tmp/work/ && cd /tmp/work && sha256sum case.pcap ~/net-lab/case.pcap
```

Both lines carried the same hash. From here on we worked on the copy, never on the original, which is how evidence should be handled anyway.

## Who Talked to Whom

```
tshark -r case.pcap -q -z conv,tcp
```

-z conv builds "a table that lists all conversations that could be seen in the capture" (Wireshark, tshark(1)) [4], and it reads much like a set of flow records. Ours showed one conversation to port 8080 of 12 frames and 1,121 bytes, six conversations to port 8081 of 1,092 bytes each, one to port 22 of 9 frames, and a run of two-frame conversations to ports 20, 21, 23, 24, 25 and up.

Those two-frame conversations are the scan. We asked for every packet that opens a connection, with SYN set and ACK clear, and counted the destination ports.

```
tshark -r case.pcap -Y 'tcp.flags.syn==1 && tcp.flags.ack==0' -T fields -e tcp.dstport | sort -n | uniq -c
```

There was one attempt on each of ports 20 to 30, eleven ports in a row, then one on 8080 and six on 8081. One source and many ports in a row is a scan.

## The Requests, With Their Times

```
tshark -r case.pcap -Y http.request -T fields -e frame.time -e tcp.dstport -e http.request.uri
```

```
2026-12-22T19:30:11.580378000+0500 8080 /invoice.doc
2026-12-22T19:30:11.712298000+0500 8081 /ping
2026-12-22T19:30:13.892497000+0500 8081 /ping
2026-12-22T19:30:16.053195000+0500 8081 /ping
2026-12-22T19:30:18.204786000+0500 8081 /ping
2026-12-22T19:30:20.364510000+0500 8081 /ping
2026-12-22T19:30:22.527220000+0500 8081 /ping
```

A file was fetched, and then the same small request went out again and again. The gaps between the pings are 2.18, 2.16, 2.15, 2.16 and 2.16 seconds. People do not click that regularly, and programs on a timer do.

Packets need their real date and time, so they line up with the logs. In Wireshark that is View, Time Display Format, and in tshark it is the -t option. Precisely speaking, the capture file has no time zone to know. Each packet's time stamp gives "the time in seconds since January 1, 1970, 00:00:00 UTC" (tcpdump, pcap-savefile(5)) [5]. The zone comes from the machine that reads it. tshark's -t ad shows "the absolute date ... and time, as local time in your time zone," and -t ud shows the same in UTC [4]. The web server's reply in our capture carried "Date: Tue, 22 Dec 2026 14:30:11 GMT," the same moment as the 19:30:11+0500 above. Read a capture on a laptop set to another zone and every time moves, so write UTC in the notes.

## Following the Download

```
N=$(tshark -r case.pcap -Y 'http.request.uri contains "invoice"' -T fields -e tcp.stream | head -1); tshark -r case.pcap -q -z follow,tcp,ascii,$N
```

The download was stream 11, between 127.0.0.1:45890 and 127.0.0.1:8080. The request read GET /invoice.doc HTTP/1.1, with User-Agent curl/8.18.0. The answer read HTTP/1.0 200 OK, from Server SimpleHTTP/0.6 Python/3.14.4, with Content-type application/msword and Content-Length 30. The server called it a Word file because of its name. Thirty bytes cannot hold a real Word document, which is a small reminder that a content type is a label the sender chooses.

Then we took the file out of the capture.

```
tshark -r case.pcap -q --export-objects http,out; ls out; sha256sum out/invoice.doc ~/net-lab/site/invoice.doc
```

--export-objects will "export all objects within a protocol into directory destdir" [4]. The folder held invoice.doc and the pings, and the exported file had the same hash as the one on the server, beginning c442732fdbc41669f30d. This is exactly what was sent.

## Names Change, Addresses Stay

Wireshark can turn addresses into names, and its user's guide warns that "the resolved names might not be available if you open the capture file later or on a different machine" (Wireshark, User's Guide) [6]. A name looked up today may point somewhere else than it did on the day. Record the addresses, and treat names as notes.

Finally we removed the lab, took tshark off again and locked sudo. ls answered that ~/net-lab and /tmp/work no longer existed, and command -v found no tshark.

## Exercises

Allow forty-five minutes, in a virtual machine.

1. Install tcpdump and tshark, start a capture on the loopback with tcpdump -i lo -w, and hash the file when it stops.
2. While it runs, serve a folder with python3 -m http.server, fetch a file with curl, and run a loop that calls another port every few seconds.
3. Find the file's request and its time, in local time and in UTC.
4. Work out the loop's interval from the request times.
5. Export the file from the capture and compare its hash with the original.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. One machine sent one attempt to each of hundreds of ports. What is it?
   <details><summary>Answer</summary>A port scan.</details>
2. Requests to the same address every 60 seconds, all night. What do you suspect?
   <details><summary>Answer</summary>Command and control. Programs call out on a timer, and people do not.</details>
3. Does a pcap file record a time zone?
   <details><summary>Answer</summary>No. Its time stamps count seconds since 1970 in UTC, and the reader's machine picks the zone shown.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's advice was to know where the network keeps its records before you need them. Read them with the right time, on a copy, and with the addresses written down. In the next lesson we turn to the logs a Linux machine keeps about itself.

## References

1. Claise et al. 2013, "Specification of the IP Flow Information Export (IPFIX) Protocol for the Exchange of Flow Information," RFC 7011, IETF, September 2013, https://www.rfc-editor.org/rfc/rfc7011.txt. Accessed 22 December 2026.
2. Claise 2004, "Cisco Systems NetFlow Services Export Version 9," RFC 3954, IETF, October 2004, https://www.rfc-editor.org/rfc/rfc3954.txt. Accessed 22 December 2026.
3. AppArmor, "tshark," profile in the AppArmor project, https://gitlab.com/apparmor/apparmor/-/blob/master/profiles/apparmor.d/tshark. Accessed 22 December 2026.
4. Wireshark, "tshark(1): dump and analyze network traffic," manual page, https://www.wireshark.org/docs/man-pages/tshark.html. Accessed 22 December 2026.
5. tcpdump, "pcap-savefile(5): libpcap savefile format," manual page, https://www.tcpdump.org/manpages/pcap-savefile.5.html. Accessed 28 December 2026.
6. Wireshark, "Name Resolution," Wireshark User's Guide, https://www.wireshark.org/docs/wsug_html_chunked/ChAdvNameResolutionSection.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
