# Module 6 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 6.1

1. **b**, 192.168.1.20. 192.168/16 is one of the three private blocks.

2. **b**, in the DMZ. Open to the outside, behind the firewall, apart from the LAN.

## Lesson 6.2

3. **c**, 256. 8 bits are left for machines, and 2 to the 8th is 256. Two of them are kept for the network and broadcast.

4. **b**, the neighbours, routes and connections. They change in minutes. The disk can wait.

## Lesson 6.3

5. **b**, ip route. The netstat manual itself names ip route as the replacement for netstat -r.

6. **b**, something captures its traffic, or it is a bridge port. Sniffers such as tcpdump switch the card into promiscuous mode. A bridge does the same for its ports.

## Lesson 6.4

7. **c**, puts the old settings back after 120 seconds. That is the point of try, which gives a way back if the new settings cut you off.

8. **b**, the bridge. The card is only a port. The bridge carries the address.

## Lesson 6.5

9. **b**, the server name. The server name travels in the TLS hello, before encryption starts, unless the site uses Encrypted Client Hello.

10. **c**, its AppArmor profile. On 26.04 tshark may open only your own files in /tmp, /var/tmp and ~/tmp.
