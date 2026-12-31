# 6.1 From a home network to the internet, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 and 2 on an Ubuntu 24.04 laptop; the VLAN in answer 3 belongs in the virtual machine.

1. `ip -br addr` gives one line per card, with the address and its prefix, for instance `192.168.1.20/24` on the card that is UP. `ip route` gives the router on the line `default via`, and your own LAN on the line with `proto kernel scope link`, such as `192.168.1.0/24`. In a VirtualBox machine with NAT the answers are usually `10.0.2.15/24` and the router `10.0.2.2`.
2. The private blocks are `10.0.0.0/8`, `172.16.0.0/12` and `192.168.0.0/16`. `192.168.1.20` falls in the third, `10.0.2.15` in the first. An address of `100.64.0.0/10`, such as the one a VPN like Tailscale gives, is shared address space, not private, though it is not reachable from the internet either.
3. ```
   sudo ip link add link enp0s3 name enp0s3.10 type vlan id 10
   ip -d link show enp0s3.10
   sudo ip link delete enp0s3.10
   ```

   The detailed line contains `vlan protocol 802.1Q id 10`. Use your own card's name from `ip -br link`.
4. A sound drawing shows each device with its address, the router with its inside address and its outside address from the provider, and the provider's line to the internet. Mark which devices are on Wi-Fi and which on cable, and which ones you do not recognise.
