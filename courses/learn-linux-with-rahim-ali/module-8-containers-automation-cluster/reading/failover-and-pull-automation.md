# A Floating Address, and Machines That Fetch Their Own Settings

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). Goes with lessons [8.2](../8-02-automation-with-ansible/) and [8.4](../8-04-building-a-small-cluster/).

Two topics from Rahim's manuals did not fit into the videos of Module 8. Both answer a question that comes up as soon as there is
more than one server, namely what happens when one of them dies, and how every machine stays configured the same way.

## A Floating Address with keepalived

Users reach a service by one address. If that address belongs to one machine and the machine stops, the service stops. With
keepalived, two machines share a virtual address. One is the master and holds it, the other is the backup and listens. They speak
VRRP (the Virtual Router Redundancy Protocol), the master sending a short advertisement every second; when the advertisements stop,
the backup takes the address over, usually within a few seconds, and tells the switches with a gratuitous ARP that the address
has moved.

A minimal configuration, `/etc/keepalived/keepalived.conf` on the first machine, looks like this:

```
vrrp_instance web {
    state MASTER
    interface enp1s0
    virtual_router_id 51
    priority 150
    advert_int 1
    authentication {
        auth_type PASS
        auth_pass YOUR_SECRET
    }
    virtual_ipaddress {
        192.0.2.100/24
    }
}
```

The second machine has the same file with `state BACKUP` and a lower priority, for instance 100. `sudo apt install keepalived`
and `sudo systemctl enable --now keepalived` on both, then `ip addr show enp1s0` shows the virtual address on the master only.
Stop keepalived there and it appears on the backup. Use your own interface name (`ip link` shows it) and an address of your own
lab network.

The VRRP password is sent in the clear and only stops accidents, not attackers, so keep VRRP on a trusted network. keepalived can
also run a check script, for instance one that asks the local web server for a page, and give up the address when the check
fails, so that the address follows a working service and not only a running machine. A floating address does not copy data;
the two web servers still need the same files and the same database behind them.

## Machines That Pull Their Own Settings

Lesson 8.2 pushes settings from one control machine with `ansible-playbook`. `ansible-pull` turns this round. Each machine
fetches a git repository and runs a playbook from it against itself, which suits machines that are not always reachable, such as
laptops, or fleets too large to push to one by one.

```
sudo apt install ansible git
sudo ansible-pull -U https://github.com/YOUR_USER/YOUR_SETTINGS.git
```

Without a playbook name, `ansible-pull` looks in the repository for a file named after the machine (its host name with `.yml`)
and then for `local.yml`. The playbook names `localhost` as its host and uses a local connection:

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

- keepalived documentation and `keepalived.conf(5)`; RFC 9568, Virtual Router Redundancy Protocol version 3.
- Ansible documentation, ansible-pull command line reference.
