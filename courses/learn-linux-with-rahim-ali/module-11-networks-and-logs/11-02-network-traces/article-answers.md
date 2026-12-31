# 11.2 Network traces of an incident, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps capture on the loopback and need root, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `sudo apt install tcpdump tshark`, then `sudo tcpdump -i lo -n -Z student -w ~/net-lab/case.pcap &`. When it is stopped, `sha256sum ~/net-lab/case.pcap` before any tool opens the file.
2. `python3 -m http.server 8080 --bind 127.0.0.1` in the folder with the file, `curl -s -o /dev/null http://127.0.0.1:8080/invoice.doc`, and a loop such as `while true; do curl -s http://127.0.0.1:8081/ping; sleep 2; done` for the beacon, with a second small server on 8081.
3. `tshark -r case.pcap -Y http.request -T fields -e frame.time -e tcp.dstport -e http.request.uri` gives the request for `/invoice.doc` with its local time, in the lesson `2026-12-22T19:30:11.580378000+0500`. Take off the five hours of the offset for UTC, 14:30:11.58. `-e frame.time_epoch` gives seconds since 1970, which `date -u -d @` turns into UTC without any sum by hand.
4. In the lesson the `/ping` requests came at 11.71, 13.89, 16.05, 18.20, 20.36 and 22.53 seconds past the minute, about 2.16 seconds apart, the two seconds of `sleep` plus the time of each call. A steady beat like that, at any interval, is how a beacon gives itself away.
5. `tshark -r case.pcap -q --export-objects http,out`, then `sha256sum out/invoice.doc ~/net-lab/site/invoice.doc`. The two hashes match, so the capture holds the whole file as it was sent.
