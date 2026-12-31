# The YAML Says What, the Renderer Does It

*An article to go with lesson 6.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's work notes for this part start with `cd /etc/netplan`. In that folder he kept a netplan file with a bridge in it, a small script that took the old connection down and brought the bridge up, and an XML file that told KVM to use the bridge. A bridge is how virtual machines join the same LAN as their host. This lesson rebuilds his bridge on our lab machine, times it, fixes one line of his file and takes it all down again.

## Where the Settings Live

```
ls /etc/netplan
sudo cat /etc/netplan/00-installer-config.yaml
cat /etc/netplan/01-network-manager-all.yaml
```

Our machine had two files there. The installer wrote the first, and it asks for both addresses by DHCP. The second does one job, it names the renderer. Netplan's reference defines the renderer as the tool that "will be used to set up your configuration," lists the "valid values" as "networkd and NetworkManager," and adds that it "defaults to networkd if not defined" (Netplan, YAML configuration) [1].

| Renderer | Usual on | Look with |
|---|---|---|
| NetworkManager | desktops | nmcli |
| networkd | servers | networkctl |

So the YAML says what the network should be, and the renderer carries it out.

After an edit Rahim ran `sudo netplan try` first and `sudo netplan apply` after. try is the safe one. Its manual says it will "wait for TIMEOUT seconds before reverting" and that this "defaults to 120 seconds" (Netplan, netplan try) [2]. If the new settings cut you off from a remote server, you simply wait two minutes and the old ones come back. Confirm within that time and they stay.

## Why a Bridge

Without a bridge, a virtual machine gets a private network of its own, behind NAT. The film says KVM does that. Strictly it is libvirt, the management layer above KVM. Its documentation says that when the libvirt daemon "is first installed on a server, it comes with an initial virtual network switch configuration" in NAT mode (libvirt, Virtual Networking) [3], and that network is 192.168.122.0/24. That is a home router for your guests. Fine for a test, no good when the guest is a server the LAN must reach. A bridge turns the host's card into a small switch, and the guests plug into it beside the host.

## His Bridge, Timed

```
sudo nmcli con add type bridge ifname br0 con-name br0
sudo nmcli con add type bridge-slave ifname enp0s3 master br0
sudo nmcli con down netplan-enp0s3; sudo nmcli con up br0
```

These follow his history and his bridge.sh. The first makes br0, the second makes the card a port of it, and nmcli answered "successfully added." Today's nmcli examples write a port as `type ethernet ... controller br0` (NetworkManager, nmcli-examples) [4]. His older words still work.

Then we waited. Just after it came up, br0 was still DOWN. NetworkManager had switched on the spanning tree protocol, with a forward delay of 15 seconds. STP listens for 15 seconds, then learns for another 15, so that no loop forms, and only after that does DHCP get its turn. Our bridge needed 43 seconds before it had an address. The netplan try manual warns about exactly this, "some network configurations (such as STP) may take over a minute to settle" [2].

```
ip -br addr
bridge link
ls /etc/netplan
```

Now the card had no address of its own. The bridge carried it, and it was a new one, 10.0.2.16, because the bridge came up with a hardware address of its own and the DHCP server saw a new machine. `bridge link` showed enp0s3 as a port of br0, forwarding.

The folder had grown as well. On Ubuntu today, NetworkManager does not keep its own connection files. Netplan's documentation explains that it "creates a Netplan YAML file in /etc/netplan/ called 90-NM-<connection UUID>.yaml" for each one (Netplan, Netplan everywhere) [5]. We found two, one for br0 and one for its port.

## One Line to Fix

Rahim also wrote the bridge into netplan by hand. In his file the card kept `dhcp4: true` under the bridge, so both the card and the bridge would ask for an address. Netplan's own example lets only the bridge ask [6].

```
network:
  version: 2
  ethernets:
    enp4s0:
      dhcp4: no
  bridges:
    br0:
      dhcp4: yes
      interfaces: [enp4s0]
```

The card is only a port. The bridge carries the address.

## Telling KVM

His bridge.xml holds two lines that matter, and two virsh commands load it.

| Line | What it does |
|---|---|
| `<forward mode="bridge"/>` | guests use a bridge the host already has |
| `<bridge name="br0"/>` | that bridge is br0 |
| `virsh net-define bridge.xml` | tells libvirt about it |
| `virsh net-start br0` | and switches it on |

libvirt's network format shows the same shape, a network whose guests' "IP addresses will all be on the subnet of the physical network" (libvirt, Network XML format) [7]. When we were done, we deleted br0, brought netplan-enp0s3 back, and the card and the folder were as before.

## Files That Steer Traffic

Every setting in this lesson lives in a file, and anyone with root can change a file. A changed network file can quietly send traffic somewhere else, through another gateway or another DNS server. During an investigation, list the folders with their times and compare those with the time the trouble began.

```
ls -l --time-style=full-iso /etc/netplan /etc/NetworkManager/system-connections
```

## Exercises

Allow thirty minutes, in a virtual machine you can afford to lose the network on.

1. Look at the files in `/etc/netplan` and find the renderer.
2. Make br0 with nmcli and add the card as its port.
3. Take the old connection down and br0 up, and time how long br0 needs for an address.
4. Look at `/etc/netplan` again, and run `ip -d link` on the card. Note its promiscuity.
5. Delete br0 and bring the old connection back.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does `sudo netplan try` do if you do not confirm?
   <details><summary>Answer</summary>It puts the old settings back after 120 seconds.</details>
2. Under a bridge, which one should ask for the address by DHCP?
   <details><summary>Answer</summary>The bridge. The card is only its port.</details>
3. Why did our bridge take 43 seconds?
   <details><summary>Answer</summary>STP spent 15 seconds listening and 15 learning before the bridge forwarded anything, and then DHCP ran.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The YAML says what, the renderer does it, and a bridge shares the card. In the next lesson we watch the traffic that crosses it.

## References

1. Netplan, "YAML configuration," Netplan documentation, https://netplan.readthedocs.io/en/stable/netplan-apply/netplan-yaml/. Accessed 21 December 2026.
2. Netplan, "netplan try," Netplan documentation, https://netplan.readthedocs.io/en/stable/netplan-apply/netplan-try/. Accessed 21 December 2026.
3. libvirt, "Virtual Networking," https://wiki.libvirt.org/VirtualNetworking.html. Accessed 21 December 2026.
4. NetworkManager, "nmcli-examples: usage examples of nmcli," NetworkManager Reference Manual, https://networkmanager.dev/docs/api/latest/nmcli-examples.html. Accessed 21 December 2026.
5. Netplan, "Netplan everywhere," Netplan documentation, https://netplan.readthedocs.io/en/stable/netplan-apply/netplan-everywhere/. Accessed 21 December 2026.
6. Netplan, "Examples: how to configure network bridges," Netplan documentation, https://netplan.readthedocs.io/en/stable/netplan-apply/examples/. Accessed 21 December 2026.
7. libvirt, "Network XML format," https://libvirt.org/formatnetwork.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
