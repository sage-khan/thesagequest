# 6.5 Watching traffic, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps capture traffic and need root, so we did not run them on our laptop. They describe what you should see in the virtual machine.

1. `sudo apt install tcpdump tshark`. tshark asks whether non-root users should be able to capture; "No" is the safer answer, and the lesson captures with tcpdump as root.
2. ```
   mkdir -p ~/tmp
   sudo timeout 20 tcpdump -i enp0s3 -n -Z student -w ~/tmp/lab.pcap &
   wget -4 -q -O /dev/null http://example.com/ https://ubuntu.com/; wait
   ```

   With `-Z` and your own name, the file belongs to you, not to root. tcpdump prints how many packets it captured when the timeout ends it.
3. `sha256sum ~/tmp/lab.pcap`. Keep the line with the file, written before you open it, so you can show later that the capture is the one you made.
4. ```
   tshark -r ~/tmp/lab.pcap -Y 'tcp.flags.syn==1 and tcp.flags.ack==0' -T fields -e ip.dst -e tcp.dstport
   tshark -r ~/tmp/lab.pcap -Y http.request -T fields -e http.host -e http.request.uri
   tshark -r ~/tmp/lab.pcap -Y 'tls.handshake.type==1' -T fields -e tls.handshake.extensions_server_name
   ```

   The first lists one line per new connection, port 80 and 443. The second shows `example.com` and `/`, readable because plain HTTP is not encrypted. The third shows `ubuntu.com`, since the name in the TLS greeting travels in the clear. On Ubuntu 26.04, tshark may only open files under `~/tmp` or `/tmp`, because of its AppArmor profile.
5. `tshark -r ~/tmp/lab.pcap -q --export-objects http,$HOME/tmp/out` writes the page from example.com into `~/tmp/out`. Nothing comes out of the HTTPS connection, which is the point of encryption.
