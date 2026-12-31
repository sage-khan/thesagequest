# 6.4 Netplan, NetworkManager and a bridge

*Where the network settings live, and how virtual machines join the LAN*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 6](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Where the settings live

Rahim's work notes start in slash e t c slash netplan. Our machine has two files there. The installer wrote the first.

![Written by the installer. Hands every card to NetworkManager.](images/np-01-files.png)

*Written by the installer. Hands every card to NetworkManager.*

The second hands every card over to NetworkManager. The first one asks for both addresses by DHCP.

![The card asks for its addresses by DHCP.](images/np-02-installer.png)

*The card asks for its addresses by DHCP.*

The second names the renderer, the program that carries the settings out.

![renderer says who carries the settings out.](images/np-03-nm.png)

*renderer says who carries the settings out.*

Desktops use NetworkManager. Servers usually use networkd.

**Two ways the same YAML is carried out**

| Renderer | Usual on | Look with |
|---|---|---|
| NetworkManager | desktops | nmcli |
| networkd | servers | networkctl |

After an edit, Rahim ran netplan try first, and apply after.

> **sudo netplan try puts the old settings back after 120 seconds, unless you confirm**  
> Rahim used try first and apply after. On a remote server, try saves you from locking yourself out.

## A bridge for virtual machines

Why a bridge?

> **A bridge puts virtual machines on the same LAN as the host**  
> Without it, libvirt gives them a private network behind NAT, 192.168.122.0/24, like a home router of their own.

Rahim made his bridge with the nmcli command. First the bridge itself.

![A new bridge, br0.](images/np-04-add.png)

*A new bridge, br0.*

Then the card becomes its port.

![The card becomes a port of br0, and the answer is "successfully added".](images/np-05-port.png)

*The card becomes a port of br0, and the answer is "successfully added".*

His script took the old connection down and the bridge up. At first, the bridge stays down.

![Just switched on, still DOWN.](images/np-06b-early.png)

*Just switched on, still DOWN.*

The reason is the spanning tree protocol.

![STP on, 15 seconds per stage.](images/np-06d-stp.png)

*STP on, 15 seconds per stage.*

Ours needed forty three seconds.

> **Our bridge needed 43 seconds before it had an address**  
> STP listens, then learns, 15 seconds each, so that no loop forms. Then DHCP.

Now the card carries no address.

![The card has no address of its own now. The bridge now holds the address, 10.0.2.16, a new one.](images/np-07-after.png)

*The card has no address of its own now. The bridge now holds the address, 10.0.2.16, a new one.*

The bridge does, and it is a new one, because the bridge has its own hardware address. bridge link confirms the port.

![enp0s3 is a port of br0, forwarding.](images/np-08-bridge.png)

*enp0s3 is a port of br0, forwarding.*

And on Ubuntu today, NetworkManager wrote both as netplan files.

![NetworkManager saved both as netplan files.](images/np-09-saved.png)

*NetworkManager saved both as netplan files.*

## The same in netplan, and for KVM

Rahim also wrote the bridge into netplan by hand.

**The same bridge in netplan**

| In the YAML | What it means |
|---|---|
| enp4s0: dhcp4: no | the card asks for nothing itself |
| bridges: br0: | a bridge called br0 |
| interfaces: [enp4s0] | the card is its port |
| dhcp4: yes | the bridge asks for the address |

One fix to his file.

> **His file left dhcp4 on for the card as well. Turn it off**  
> Netplan's own bridge example lets only the bridge ask for an address.

And his bridge dot x m l tells KVM to use br0.

**His bridge.xml, for KVM**

| Line | What it does |
|---|---|
| <forward mode="bridge"/> | guests use a bridge the host already has |
| <bridge name="br0"/> | that bridge is br0 |
| virsh net-define bridge.xml | tells libvirt about it |
| virsh net-start br0 | and switches it on |

When we were done, we deleted the bridge.

![With the bridge deleted, the card and its files are as before.](images/np-11-back.png)

*With the bridge deleted, the card and its files are as before.*

## Files that steer traffic

Every setting we made today sits in a file, and files can be changed by others too.

> **A changed network file can quietly send traffic somewhere else**  
> ls -l /etc/netplan /etc/NetworkManager/system-connections shows when each was last changed. Compare that with the time a problem began.

The YAML says what, the renderer does it, and a bridge shares the card. Next, watching traffic.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Look at the files in /etc/netplan and find the renderer.
2. Make br0 with nmcli and add the card as its port.
3. Take the old connection down and br0 up, and time how long br0 needs.
4. Look at /etc/netplan again.
5. Delete br0 and bring the old connection back.

## Check yourself

1. What does sudo netplan try do if you do not confirm?

   - keeps the new settings
   - reboots
   - puts the old settings back after 120 seconds
   - deletes the YAML file

   <details><summary>Answer</summary>puts the old settings back after 120 seconds. That is the point of try, which gives a way back if the new settings cut you off.</details>

2. Under a bridge, which one should ask for the address by DHCP?

   - the card
   - the bridge
   - both
   - neither

   <details><summary>Answer</summary>the bridge. The card is only a port. The bridge carries the address.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Netplan documentation: netplan try, NetworkManager integration, bridge examples
- nmcli examples (NetworkManager)
- libvirt: network XML format

---

Previous: [6.3 Looking at your network](../../module-6-networks/6-03-looking-at-your-network/) · Next: [6.5 Watching traffic](../../module-6-networks/6-05-watching-traffic/)
