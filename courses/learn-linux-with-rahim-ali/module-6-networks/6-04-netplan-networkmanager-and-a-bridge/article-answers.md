# 6.4 Netplan, NetworkManager and a bridge, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps take the network down, so we did not run them on our laptop. They describe what you should see in the virtual machine.

1. `ls /etc/netplan` shows the installer's file and, on a desktop, `01-network-manager-all.yaml`, which holds `renderer: NetworkManager`. A server without NetworkManager uses systemd-networkd instead.
2. ```
   sudo nmcli con add type bridge ifname br0 con-name br0
   sudo nmcli con add type bridge-slave ifname enp0s3 master br0
   ```

   Use your own card's name. Nothing changes on the wire until the next step.
3. `sudo nmcli con down netplan-enp0s3; sudo nmcli con up br0`, then repeat `ip -br addr` every few seconds. br0 stays DOWN or without an address for some time, because spanning tree listens and learns for 15 seconds each before traffic flows. Ours needed 43 seconds, and the bridge got a new address, since it has its own hardware address.
4. `ls /etc/netplan` now shows files named `90-NM-` followed by a UUID, one for br0 and one for its port. `ip -d link show enp0s3` shows `master br0`. Its promiscuity is 1, because a bridge must take in frames meant for other machines.
5. `sudo nmcli con delete br0` and the port's connection, then `sudo nmcli con up netplan-enp0s3`. `ip -br addr` shows the card with an address again. If the network does not come back, restore the snapshot.
