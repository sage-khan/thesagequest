# Capture, Hash, Then Ask

*An article to go with lesson 6.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's work notes hold two lines for this part, `sudo apt install wireshark` and `sudo wireshark`. His incident response notes hold much more, how to set the time display, how to turn addresses into names, how to follow one conversation and how to pull files out of a capture. This lesson puts the two together on our lab machine, Ubuntu 26.04.1 with Wireshark 4.6.4, and keeps one habit from forensics throughout. Capture to a file, hash it, then ask it questions.

## Three Tools, One Format

| Tool | What it is | Use it for |
|---|---|---|
| tcpdump | terminal, small | capturing, on any server |
| tshark | terminal, Wireshark inside | filters and answers in text |
| Wireshark | a window | looking around a capture |

All three read and write the same pcap files, so a capture taken with tcpdump on a server can be opened in Wireshark on your desk.

## A Live Look

```
sudo timeout 20 tcpdump -i enp0s3 -n -c 6 udp port 53 &
getent hosts debian.org example.org > /dev/null; wait
```

tcpdump printed the name lookups as they left, our machine asking 10.0.2.3 for debian.org and the answer coming back.

In a second capture we read the card's promiscuity counter from lesson 6.3 while tcpdump ran, and it said 1. Once the capture had ended and the tools were gone, it was back at 0. That rise is the trace a sniffer leaves. tcpdump has an option to leave the card alone, and its manual explains `-p` as "Don't put the interface into promiscuous mode," with the warning that "the interface might be in promiscuous mode for some other reason" (tcpdump, tcpdump(1)) [1]. A bridge port, as lesson 6.3 showed, is one such reason.

## A Capture as Evidence

```
mkdir -p ~/tmp
sudo timeout 20 tcpdump -i enp0s3 -n -Z student -w ~/tmp/lab.pcap &
wget -4 -q -O /dev/null http://example.com/ https://ubuntu.com/; wait
sha256sum ~/tmp/lab.pcap
```

186 packets went into the file. The `-Z` option matters here. The manual says tcpdump, when it runs as root, will "change the user ID to user and the group ID to the primary group of user" after opening the card and "before opening any savefiles for output" [1]. So the file belongs to student, not to root. Then we hashed it at once, exactly as with any saved file in lesson 6.2. From that moment, a different hash means a different file.

## The Surprise on 26.04

Our first capture sat in the home folder, and tshark refused to read it. "You don't have permission to read the file," it said, although the file was ours. The kernel log named the real reason.

```
sudo journalctl -k -o cat | grep DENIED | grep lab.pcap | tail -1
```

The line said profile="tshark", operation open, and the path of our file. Ubuntu 26.04 confines tshark with AppArmor. Its profile gives file access through the user-tmp abstraction, which allows "owner @{HOME}/tmp/**," "owner /var/tmp/**" and "owner /tmp/**" (AppArmor, abstractions/user-tmp) [2], and the profile itself includes that abstraction (AppArmor, profile tshark) [3]. In plain words, tshark may open only your own files in /tmp, /var/tmp or ~/tmp. So keep captures in ~/tmp, as above, or feed one in on standard input with `tshark -r - < lab.pcap`.

## Asking Questions

```
tshark -r ~/tmp/lab.pcap -Y 'tcp.flags.syn==1 and tcp.flags.ack==0' -T fields -e ip.dst -e tcp.dstport
tshark -r ~/tmp/lab.pcap -Y http.request -T fields -e http.host -e http.request.uri
tshark -r ~/tmp/lab.pcap -Y 'tls.handshake.type==1' -T fields -e tls.handshake.extensions_server_name
tshark -r ~/tmp/lab.pcap -q --export-objects http,$HOME/tmp/out
```

The first asks where this machine opened connections, which shows up as SYN without ACK. There were two, one to port 80 and one to 443. The second lists plain web requests, and the host example.com and the page / were there in clear text. The third reads the TLS hello of the encrypted connection, and the server name ubuntu.com was there too. The fourth pulled the page itself out of the capture into a file named %2f, which is the slash, URL-encoded. tshark's manual says objects "are directly saved in the given directory" and "typically" named "after the basename of a file" (Wireshark, tshark(1)) [4].

| Filter | Shows |
|---|---|
| `tcp.flags.syn==1 and tcp.flags.ack==0` | connections opened |
| `http.request` | web requests in clear text |
| `tls.handshake.type==1` | TLS hellos, with server names |
| `dns` | name lookups |

## What HTTPS Hides

The film's line on the third filter is that encrypted traffic still shows the server's name. For our capture it did. The name travels in the server_name extension that RFC 6066 defines for the client's hello (Eastlake 2011) [5]. As a rule, though, the film leaves out a change from this very year. In March 2026 the IETF published Encrypted Client Hello. RFC 9849 calls the plaintext name "perhaps the most sensitive information left unencrypted in TLS 1.3," and its extension "protects the SNI" (Rescorla et al. 2026) [6]. With ECH, the outer hello carries only the public name of the provider's front server, and the real site stays hidden.

So the honest version for an investigator runs like this. Without ECH, a capture shows where a machine went even when it cannot show what it read. With ECH, it shows which provider the machine reached, and the DNS lookups or the addresses may still give the rest away, as the RFC itself points out [6].

## Wireshark, as in His Notes

```
wireshark ~/tmp/lab.pcap
```

Wireshark opened the same file in a window, and the same filters go in its bar. His notes asked for date and time first, the `-t ad` of tshark, which the manual describes as "the actual time and date the packet was captured" [4].

| Menu | Why |
|---|---|
| View, Time Display Format | match packets to the time of an event, in UTC if the network logs in UTC |
| View, Name Resolution | names instead of bare addresses |
| Follow, TCP Stream | read one conversation from start to end |
| File, Export Objects, HTTP | pull out the files that were sent |

One change to his habit. He ran `sudo wireshark`. The Wireshark wiki explains that with privilege separation "the Wireshark GUI (or the tshark CLI) can run as a normal user while the dumpcap capture utility runs as root," and that "the vast majority of Wireshark's code is run as a normal user (where it can do much less damage)" (Wireshark Wiki, Capture Privileges) [7]. A dissector bug in a hostile capture is far worse when the whole program runs as root.

When we were done we deleted the capture, purged tshark and Wireshark, checked that the card was back at promiscuity 0, and locked sudo again.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Install tcpdump and tshark.
2. Capture into `~/tmp/lab.pcap` with `-Z` and your own user name while you open one web page.
3. Hash the file with sha256sum.
4. List the connections, the HTTP requests and the TLS server names.
5. Export the HTTP objects and look at what came out.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A site uses HTTPS without Encrypted Client Hello. What can the capture still show?
   <details><summary>Answer</summary>The server name, in the TLS hello, along with the addresses and the times.</details>
2. Why did tshark refuse a capture in the home folder?
   <details><summary>Answer</summary>Its AppArmor profile on Ubuntu 26.04 lets it open only your own files in /tmp, /var/tmp and ~/tmp.</details>
3. Why hash a capture as soon as it is written?
   <details><summary>Answer</summary>So that anyone can later check it is the same file. A different hash means it changed.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His incident response notes still read well, menu by menu, and only the sudo needed to go. Capture to a file, hash it, then ask it questions. In the next lesson we leave the wire and turn to databases.

## References

1. tcpdump, "tcpdump(1): dump traffic on a network," manual page, https://www.tcpdump.org/manpages/tcpdump.1.html. Accessed 22 December 2026.
2. AppArmor, "abstractions/user-tmp," AppArmor profiles, https://gitlab.com/apparmor/apparmor/-/blob/master/profiles/apparmor.d/abstractions/user-tmp. Accessed 22 December 2026.
3. AppArmor, "tshark," AppArmor profile, https://gitlab.com/apparmor/apparmor/-/blob/master/profiles/apparmor.d/tshark. Accessed 22 December 2026.
4. Wireshark, "tshark(1): dump and analyze network traffic," manual page, https://www.wireshark.org/docs/man-pages/tshark.html. Accessed 22 December 2026.
5. Eastlake 2011, "Transport Layer Security (TLS) Extensions: Extension Definitions," RFC 6066, IETF, https://www.rfc-editor.org/rfc/rfc6066.txt. Accessed 28 December 2026.
6. Rescorla et al. 2026, "TLS Encrypted Client Hello," RFC 9849, IETF, https://www.rfc-editor.org/rfc/rfc9849.txt. Accessed 28 December 2026.
7. Wireshark Wiki, "CaptureSetup/CapturePrivileges," https://wiki.wireshark.org/CaptureSetup/CapturePrivileges. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
