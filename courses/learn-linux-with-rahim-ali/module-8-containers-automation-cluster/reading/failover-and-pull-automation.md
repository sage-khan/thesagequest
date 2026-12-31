# A Floating Address, and Machines That Fetch Their Own Settings

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). Goes with lessons [8.2](../8-02-automation-with-ansible/) and [8.4](../8-04-building-a-small-cluster/).

Two topics from Rahim's manuals did not fit into the videos of Module 8. Both answer a question that comes up as soon as there is
more than one server, namely what happens when one of them dies, and how every machine stays configured the same way.

## A Floating Address with keepalived

Users reach a service by one address. If that address belongs to one machine and the machine stops, the service stops. With
keepalived, two machines share a virtual address. One is the master and holds it, the other is the backup and listens. They speak
VRRP (the Virtual Router Redundancy Protocol), version 2 unless you set another, and the master sends a short advertisement every
second. When three advertisements in a row are missing, a little over three seconds, the backup takes the address over and sends
gratuitous ARP messages, so that the switches and the other machines on the network learn where the address now lives.

A minimal configuration, `/etc/keepalived/keepalived.conf` on the first machine, looks like this:

```
vrrp_instance web {
    state MASTER
    interface enp1s0
    virtual_router_id 51
    priority 150
    advert_int 1
    virtual_ipaddress {
        192.0.2.100/24
    }
}
```

The second machine has the same file with `state BACKUP` and a lower priority, for instance 100; the keepalived manual suggests
a master 50 above the others, and a different priority on every machine. `virtual_router_id` must be the same on both and unused
by any other pair on that network. Install with `sudo apt install keepalived` on both, write the file, then start it with
`sudo systemctl enable --now keepalived` (the service does not start while the file is missing). `ip addr show enp1s0` now shows
the virtual address on the master only. Stop keepalived there and it appears on the backup. Use your own interface name
(`ip link` shows it) and an address of your own lab network.

Older guides add an `authentication` block with `auth_type PASS`. Leave it out. The keepalived manual notes that authentication
was removed from VRRP version 2 by RFC 3768 in 2004, calls the option non-compliant and says to avoid it, and only the first eight
characters of the password were ever used. VRRP itself does not prove who sent an advertisement, so keep it on a network you
trust, where no stranger can send one.

keepalived can also run a check, and give up the address when the check fails, so that the address follows a working service
and not only a running machine. This one asks the local web server for its front page every two seconds:

```
vrrp_script web_up {
    script "/usr/bin/curl -fs -o /dev/null http://127.0.0.1/"
    interval 2
    fall 2
    rise 2
}
```

Add `track_script { web_up }` inside the `vrrp_instance` block. After two failed checks in a row the instance goes to its fault
state and the backup takes over. keepalived warns in its log when it has no user to run checks under; `script_user` in a
`global_defs` block names one, and the manual explains `enable_script_security` for scripts that should not run as root. A
floating address does not copy data, so the two web servers still need the same files and the same database behind them.

## Machines That Pull Their Own Settings

Lesson 8.2 pushes settings from one control machine with `ansible-playbook`. `ansible-pull` turns this round. Each machine
fetches a git repository and runs a playbook from it against itself, which suits machines that are not always reachable, such as
laptops, or fleets too large to push to one by one.

```
sudo apt install ansible git
sudo ansible-pull -U https://github.com/YOUR_USER/YOUR_SETTINGS.git
```

Without a playbook name, `ansible-pull` looks in the repository for a file named after the machine, first its full name
with `.yml` (for instance `web1.example.org.yml`), then its short host name with `.yml`, and finally `local.yml`. The playbook names `localhost` as its host and uses a local connection:

```
- hosts: localhost
  connection: local
  become: true
  tasks:
    - name: Keep chrony installed
      ansible.builtin.apt:
        name: chrony
        state: present
```

A timer or a cron job (lesson 5.4) runs `ansible-pull` every hour or so, and `-o` makes it run only when the repository has
changed. Whoever can write to that repository can now run commands as root on every machine that pulls it, so protect it as you
would the root password, with reviewed changes and signed commits (lesson 7.8 keeps scripts in git).

## Sources

- keepalived 2.2.8, `keepalived.conf(5)`, as shipped with Ubuntu 24.04; RFC 3768, Virtual Router Redundancy Protocol (version 2); RFC 9568, version 3.
- ansible-core 2.16, `ansible-pull(1)`, as shipped with Ubuntu 24.04.
