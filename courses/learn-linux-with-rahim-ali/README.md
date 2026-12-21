<p align="center"><img src="../../assets/sagequest-logo.png" alt="The SageQuest" height="80"></p>

# Learn Linux with Rahim Ali

A course that starts with installing Linux on your own computer and ends with investigating a broken server: users,
permissions, scripts, disks, start-up, networks, databases, containers and automation, then incident response and forensics,
done on Linux.

*Dedicated to my late mentor, Rahim Ali.*

## About the course

Rahim Ali taught Linux in Karachi in the winter of 2021 to 2022, and I filmed his classes. He was my mentor and my co-author on
*Open for Business*. He passed away in December 2025. He had written and planned far more than he could teach in those weeks:
an eight-week Linux course, a manual and an incident response programme. This course follows the order in which he taught, adds
the parts he planned, and corrects what has changed since.

## Three ways to watch

- **Live**: Rahim's class as filmed, one long film with chapters. His students' faces are hidden.
- **Lessons**: each lesson on its own, with slides, demonstrations on a real machine, a task and a short quiz. Each lesson
  has a playlist with its live passage, its parts and its Shorts.
- **Full**: the live passages and the lessons together, in class order.

The lessons are narrated by an AI voice made from Rahim's own recordings, with the approval of his family. The script follows his
notes and was written and checked by me. The live passages are his own voice.

## The lessons

### Module 0. Before the first class

| Lesson | Topic |
|---|---|
| 0.1 | Three ways to try Linux without losing Windows |
| 0.2 | Download Ubuntu and prove it is the right file |
| 0.3 | A boot drive with Ventoy |
| 0.4 | A boot drive with Rufus |
| 0.5 | Before you install: the five checks |
| 0.6 | Starting from the stick: boot menu, UEFI, Secure Boot |
| 0.7 | The installer, screen by screen |
| 0.8 | Disks: how a drive is divided |
| 0.9 | Normal, LVM, encrypted or ZFS |
| 0.10 | Dividing the disk by hand, and beside Windows |
| 0.11 | First start: updates, drivers, backup |
| 0.12 | When it does not start |
| 0.13 | WSL2 and a virtual machine, for those who cannot install |

### Module 1. Day one: meeting Linux

| Lesson | Topic | Rahim on film |
|---|---|---|
| 1.1 | What Linux is and where it comes from: kernel, distribution, open source | 12.5 min |
| 1.2 | Terminal, shell and first commands | 11.8 min |
| 1.3 | Root, sudo and the first packages | 4.0 min |
| 1.4 | Looking at your own system: `lscpu`, `lsmem`, `lsblk`, `/proc`, `free` | 20.2 min |
| 1.5 | Folders, paths and the home directory | 23.7 min |

### Module 2. Day two: users, editors and rights

| Lesson | Topic | Rahim on film |
|---|---|---|
| 2.1 | System users and passwords: `lslogins`, user id ranges | 7.9 min |
| 2.2 | Text editors: nano, then enough vi to get out | 20.5 min |
| 2.3 | Copy, move and delete | 6.2 min |
| 2.4 | Help, man pages and kinds of commands: `type`, `which`, `whatis`, `info` | 5.9 min |
| 2.5 | Inside the file of users: `/etc/passwd`, `/etc/shadow`, `/etc/skel`, `useradd` defaults | 14.6 min |
| 2.6 | The shell and its environment: `$SHELL`, `PATH`, capitals by habit | 4.9 min |
| 2.7 | Groups and ownership: `groupadd`, `usermod -aG`, `chown` | 8.4 min |
| 2.8 | Permissions in letters and numbers | 10.5 min |
| 2.9 | Redirection: `>`, `>>`, `2>`, `&>` | in the film of 2.8 |
| 2.10 | Special bits and access lists: setuid, sticky, `setfacl` |  |

### Module 3. Day four, first half: software and scripts

| Lesson | Topic | Rahim on film |
|---|---|---|
| 3.1 | Packages and why updates matter: `apt`, `dpkg`, `apt-cache`, `apt download` | 7.4 min |
| 3.2 | Shell scripts: variables, quotes, arithmetic, slices | 24.2 min |
| 3.3 | Reading input and testing conditions: `read`, `readarray`, `[[ ]]` | 14.6 min |
| 3.4 | Case, loops and functions | 8.7 min |
| 3.5 | Running your own scripts: `chmod u+x`, `/usr/local/bin`, `PATH` | 7.7 min |
| 3.6 | Text tools: `grep`, `cut`, `sort`, `uniq`, `sed`, `awk`, `tr`, regular expressions |  |
| 3.7 | Chaining commands and jobs: `;` `&&` `\ |  |
| 3.8 | Make the shell your own: `.bashrc`, aliases, history |  |
| 3.9 | Finding files: `find`, `locate` |  |
| 3.10 | A case study with real data |  |

### Module 4. Day four, second half: hardware and start

| Lesson | Topic | Rahim on film |
|---|---|---|
| 4.1 | Virtual machines: KVM, VirtualBox, containers compared | 11.1 min |
| 4.2 | Kernel modules and drivers: `lsmod`, `modprobe`, `rmmod` | 10.2 min |
| 4.3 | How Linux starts: firmware, boot loader, kernel, initramfs, systemd, `dmesg` | 16.6 min |
| 4.4 | GRUB, the boot menu | 3.7 min |
| 4.5 | Disks and partitions: `fdisk`, `parted`, `mkfs`, `dd`, mounting | 19.2 min |
| 4.6 | Processes: `ps`, `pstree`, `top`, `htop`, `kill` | in the film of 4.3 |
| 4.7 | systemd units and logs: `systemctl`, `journalctl` | in the film of 4.3 |
| 4.8 | Clock and logs: `timedatectl`, chrony, rsyslog, logrotate |  |

### Module 5. The Canon day: desktops, sources and remote work

| Lesson | Topic | Rahim on film |
|---|---|---|
| 5.1 | Display managers and desktops: GDM, SDDM, LightDM; X11 and Wayland | 14.5 min |
| 5.2 | Choosing a server, and other distributions: `dnf`, Flatpak, AppImage | 5.4 min |
| 5.3 | Package sources and their keys: `sources.list`, PPAs, `signed-by` | 14.8 min |
| 5.4 | Scheduled jobs: cron and timers | in the film of 5.5 |
| 5.5 | SSH and fingerprints, telnet and why not | 12.9 min |
| 5.6 | SSH keys and good passwords: `ssh-keygen`, `ssh-copy-id`, `pwgen`, KeePassXC | 6.1 min |
| 5.7 | Files across machines: `scp`, `rsync`, `sshfs`, the backup script | 6.0 min |
| 5.8 | What is mounted at start: `fstab`, UUID, `blkid` | 14.5 min |
| 5.9 | LVM and ZFS on a running system |  |
| 5.10 | Names and addresses: DNS and DHCP | 7.5 min |

### Module 6. Networks

| Lesson | Topic | Rahim on film |
|---|---|---|
| 6.1 | From a home network to the internet: LAN, WAN, DMZ, VPN, VLAN |  |
| 6.2 | Addresses, ports, packets; IPv4 and IPv6 |  |
| 6.3 | Looking at your network: `ip`, `nmcli`, `resolv.conf`, `nslookup`, `traceroute` |  |
| 6.4 | Netplan and NetworkManager, and a bridge for virtual machines |  |
| 6.5 | Watching traffic: `ss`, `tcpdump`, Wireshark on our own lab network |  |

### Module 7. Days five and six: your own server

| Lesson | Topic | Rahim on film |
|---|---|---|
| 7.1 | Databases: kinds, MariaDB, `mysql_secure_installation`, users by host | 20.5 min |
| 7.2 | The database exercise: a table filled by cron, a dump, a copy on a second machine | in the film of 7.1 |
| 7.3 | Designing a database with DBML |  |
| 7.4 | A web server: Apache, sites, permissions | 7.1 min |
| 7.5 | Servers in the browser and in the cloud: Cockpit, a cloud server | in the film of 7.4 |
| 7.6 | Building software from its source: `./configure`, `make`, `make install` | 6.7 min |
| 7.7 | curl, wget and REST |  |
| 7.8 | Keeping your scripts in git |  |

### Module 8. Day seven: containers, automation, cluster

| Lesson | Topic | Rahim on film |
|---|---|---|
| 8.1 | Containers and Kubernetes: Docker, compose, microk8s | 24.4 min |
| 8.2 | Automation with Ansible | in the film of 8.3 |
| 8.3 | Finding faults in a calm order | 14.0 min |
| 8.4 | Building a small cluster: kubeadm, flannel, a NodePort service | 8.5 min |
| 8.5 | Closing the doors: firewall, updates, fail2ban, sudoers, AppArmor, auditd |  |
| 8.6 | Final Linux project: a site with database, backup and monitoring, marked by a script |  |

### Modules 9 to 13. Incident response and forensics, in the order of his five-day programme


### Module 9. Day one: understanding and managing incidents

| Lesson | Topic |
|---|---|
| 9.1 | What an incident is, and what a good response saves |
| 9.2 | The order of work: NIST, SANS and CSF 2.0 side by side |
| 9.3 | Managing an incident: normal first, triage, an audit trail, detection |
| 9.4 | Case: a breach through a supplier (Target, 2013) |
| 9.5 | Priorities, notification and metrics |

### Module 10. Day two: conducting investigations

| Lesson | Topic |
|---|---|
| 10.1 | Investigating a phone, a laptop, a server: where to start |
| 10.2 | Approaching the problem: what disappears first, notes, chain of custody |
| 10.3 | A forensic copy with hashes; `ddrescue` for a failing drive |
| 10.4 | Analysing the evidence: first steps of malware analysis on a harmless lab program |
| 10.5 | Getting back to normal: containment choices, cleaning, lessons learned |
| 10.6 | The computer system for an investigator: boot, firmware, where traces live |
| 10.7 | File systems by hand: FAT, NTFS, ext4, a lost partition table, TRIM, slack space |
| 10.8 | The hex exercise: find a book inside a disk image, change a file without changing its time |
| 10.9 | Memory: what is in it and how it is read (Volatility 3 on our own capture) |

### Module 11. Day three: networks and logs

| Lesson | Topic |
|---|---|
| 11.1 | First-line response, as a role play |
| 11.2 | Network traces of an incident |
| 11.3 | Logs on Linux: who logged in, what ran, what changed |
| 11.4 | Windows event logs read on Linux: logon types, 4624, 4672, 4697, 7045 |
| 11.5 | A small SIEM with rsyslog |

### Module 12. Day four: threats, email, reports, systems

| Lesson | Topic |
|---|---|
| 12.1 | Identifying threats: the common kinds, and the signs on a system |
| 12.2 | Email as evidence: headers, attachments, mailboxes, a PST on Linux |
| 12.3 | Writing the report |
| 12.4 | Windows for the investigator: structure, logs, registry, USB history |
| 12.5 | Linux for the investigator: a summary pointing back to Modules 1 to 8 |

### Module 13. Forensics practical and the final case (his DF practical and Day five)

| Lesson | Topic |
|---|---|
| 13.1 | Imaging a disk on Linux (`dd`, `dcfldd`, `ewfacquire`), the same steps as FTK Imager |
| 13.2 | Autopsy: a case, data sources, reviewing the results |
| 13.3 | The Sleuth Kit timeline: `fls -r -m /`, `mactime` |
| 13.4 | Final case `press01`: a small server was broken into; find out how, with evidence we prepared ourselves |
| 13.5 | The assessment, with answers explained |

## What you need

A computer with at least 4 GB of memory and 25 GB of free disk, or a virtual machine. Module 0 shows how to get there without
losing Windows.

## Credits

Teaching and course plan: Rahim Ali. Script, slides, filming, editing and these notes: Sage Khan.
Each lesson lists its own sources at the end of its notes.

Course content after the teaching of the late Rahim Ali. Notes and pictures (c) 2026 Muhammad Danyal Khan (SageQuest).
