# 10.2 What disappears first, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answer 4 on an Ubuntu 24.04 laptop, a minute apart instead of ten. The rest are written answers.

1. Following RFC 3227, from most volatile to least, with one command each for the first three:

   - registers and cache, which on a running Linux machine you capture only as part of memory, for instance with a memory tool or, in a virtual machine, from the host;
   - routing table, ARP cache, processes and memory, `ip route; ip neigh; ps -ef` and a memory capture;
   - temporary file systems, `ls -la /tmp /dev/shm /run`, then copies of what matters;
   - the disk, as a forensic image;
   - remote logs and monitoring data;
   - physical configuration and network layout;
   - archival media.
2. One page with four groups, namely where, when and by whom it was found and collected; where, when and by whom it was handled or examined; who had custody, for what period and how it was stored; and every transfer, when and how, with shipping numbers. Add the case number, an evidence number and a description with make, model and serial number at the top.
3. A filled line reads, for instance, "2026-12-31T04:20Z, evidence 03, USB stick, 16 GB, serial on the label, handed from you to the colleague in the lab, in a sealed bag numbered on the seal", with both signatures. The colleague signs only after checking the seal and the number.
4. On ours, a minute apart, nothing changed, two entries REACHABLE and three FAILED both times. Over ten minutes the state column usually moves, as entries go from REACHABLE to STALE or vanish and new neighbours appear, since the kernel keeps an unused address only for minutes. That is why the RFC puts the ARP cache second.
