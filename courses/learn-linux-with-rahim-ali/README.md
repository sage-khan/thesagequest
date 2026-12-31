<p align="center"><img src="../../assets/sagequest-logo.png" alt="The SageQuest" height="80"></p>

# Learn Linux with Rahim Ali

A course that starts with installing Linux on your own computer and ends with investigating a broken server. In between come users,
permissions, scripts, disks, start-up, networks, databases, containers and automation, and then incident response and forensics,
all done on Linux.

*Dedicated to my late mentor, Rahim Ali.*

## Why This Course

Rahim Ali taught Linux in Karachi in the winter of 2021 to 2022, and I filmed his classes. He was my mentor and my co-author on
*Open for Business*, and he passed away in December 2025. He had written and planned far more than he could teach in those
weeks, namely an eight-week Linux course, a manual and an incident response programme. This course follows the order in which he
taught, adds the parts he planned, and corrects what has changed since.

## How to Work Through It

Take it in order, because each step uses what the one before it taught.

1. Set up a practice machine first. [Lab set-up](lab-setup.md) says what you need, and Module 0 shows every screen of it.
2. Take the modules in order, and the lessons inside each module in order. For each lesson:
   - watch the video, then open the lesson's notes in its folder;
   - if the notes begin with "Get ready", paste those lines into your practice machine, so you start from the same files we did;
   - type the commands yourself as you read, and look at what each one prints before you go on;
   - do the tasks under "Your turn", and answer "Check yourself" before you open the answers;
   - read the lesson's article, `article.md` in the same folder, for the longer story behind the video and more exercises,
     with their answers in `article-answers.md`.
3. Each module lists its extra reading and exercise sheets on its own page. The exercise sheets come with an answers file
   beside them; try every task before you open it.
4. Finish every module with its quiz, `quiz.md` in the module folder. Write your answers down, then compare them with
   `answers.md`.
5. Rahim's own [case studies](rahim-ali/case-studies.md) come after the lesson that prepares you for each one, and the notes
   of that lesson point to them.
6. After Module 8, build the final Linux project (lesson 8.6). Its scripts build a model server, mark yours out of 40 and take
   everything away again. 28 points pass, as in Rahim's class.
7. Module 9 opens with a [self-check](module-9-understanding-and-managing-incidents/self-check.md). Do it before the incident
   response part of the course, to see where you stand.
8. After Module 13, open the final case (lesson 13.4). A script breaks into your own practice machine, and you find out how.

My own notes from Rahim's class, cleaned up into steps you can follow, are in [rahim-ali/class-notes.md](rahim-ali/class-notes.md).
They are rougher than the lessons, and closer to the way he taught on the day.

## Three Ways to Watch

The first is the live class as filmed, one long film with chapters, with his students' faces hidden. Then there are the lessons,
each on its own, with slides, demonstrations on a real machine, a task and a short quiz; every lesson has a playlist with its
live passage, its parts and its Shorts. The third, the full version, puts the live passages and the lessons together in class
order.

The videos are on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The lessons

Each module has its own page with the tasks of every lesson, and a quiz with the answers in a separate file.

### [Module 0. Before the first class](module-0-before-the-first-class/)

| Lesson | Topic |
|---|---|
| [0.1](module-0-before-the-first-class/0-01-three-ways-to-try-linux/) | Three ways to try Linux without losing Windows |
| [0.2](module-0-before-the-first-class/0-02-download-and-check/) | Download Ubuntu and prove it is the right file |
| [0.3](module-0-before-the-first-class/0-03-a-boot-drive-with-ventoy/) | A boot drive with Ventoy |
| [0.4](module-0-before-the-first-class/0-04-a-boot-drive-with-rufus/) | A boot drive with Rufus |
| [0.5](module-0-before-the-first-class/0-05-before-you-install/) | Before you install: the five checks |
| [0.6](module-0-before-the-first-class/0-06-starting-from-the-stick/) | Starting from the stick: boot menu, UEFI, Secure Boot |
| [0.7](module-0-before-the-first-class/0-07-the-installer-screen-by-screen/) | The installer, screen by screen |
| [0.8](module-0-before-the-first-class/0-08-how-a-disk-is-divided/) | Disks: how a drive is divided |
| [0.9](module-0-before-the-first-class/0-09-normal-lvm-encrypted-or-zfs/) | Normal, LVM, encrypted or ZFS |
| [0.10](module-0-before-the-first-class/0-10-dividing-the-disk-by-hand/) | Dividing the disk by hand, and beside Windows |
| [0.11](module-0-before-the-first-class/0-11-the-first-ten-minutes/) | First start: updates, drivers, backup |
| [0.12](module-0-before-the-first-class/0-12-when-it-does-not-start/) | When it does not start |
| [0.13](module-0-before-the-first-class/0-13-wsl2-and-a-virtual-machine/) | WSL2 and a virtual machine, for those who cannot install |

[Module 0 quiz](module-0-before-the-first-class/quiz.md) · [answers](module-0-before-the-first-class/answers.md)

### [Module 1. Day one: meeting Linux](module-1-meeting-linux/)

| Lesson | Topic | Rahim on film |
|---|---|---|
| [1.1](module-1-meeting-linux/1-01-what-linux-is/) | What Linux is and where it comes from: kernel, distribution, open source | 12.5 min |
| [1.2](module-1-meeting-linux/1-02-terminal-and-shell/) | Terminal, shell and first commands | 11.8 min |
| [1.3](module-1-meeting-linux/1-03-root-sudo-packages/) | Root, sudo and the first packages | 4.0 min |
| [1.4](module-1-meeting-linux/1-04-looking-at-your-system/) | Looking at your own system: `lscpu`, `lsmem`, `lsblk`, `/proc`, `free` | 20.2 min |
| [1.5](module-1-meeting-linux/1-05-the-tree-of-folders/) | Folders, paths and the home directory | 23.7 min |

[Module 1 quiz](module-1-meeting-linux/quiz.md) · [answers](module-1-meeting-linux/answers.md)

### [Module 2. Day two: users, editors and rights](module-2-users-editors-and-rights/)

| Lesson | Topic | Rahim on film |
|---|---|---|
| [2.1](module-2-users-editors-and-rights/2-01-system-users/) | System users and passwords: `lslogins`, user id ranges | 7.9 min |
| [2.2](module-2-users-editors-and-rights/2-02-nano-and-vi/) | Text editors: nano, then enough vi to get out | 20.5 min |
| [2.3](module-2-users-editors-and-rights/2-03-copy-move-delete/) | Copy, move and delete | 6.2 min |
| [2.4](module-2-users-editors-and-rights/2-04-help-and-kinds-of-commands/) | Help, man pages and kinds of commands: `type`, `which`, `whatis`, `info` | 5.9 min |
| [2.5](module-2-users-editors-and-rights/2-05-inside-the-file-of-users/) | Inside the file of users: `/etc/passwd`, `/etc/shadow`, `/etc/skel`, `useradd` defaults | 14.6 min |
| [2.6](module-2-users-editors-and-rights/2-06-shell-and-environment/) | The shell and its environment: `$SHELL`, `PATH`, capitals by habit | 4.9 min |
| [2.7](module-2-users-editors-and-rights/2-07-groups-and-ownership/) | Groups and ownership: `groupadd`, `usermod -aG`, `chown` | 8.4 min |
| [2.8](module-2-users-editors-and-rights/2-08-permissions/) | Permissions in letters and numbers | 10.5 min |
| [2.9](module-2-users-editors-and-rights/2-09-redirection/) | Redirection: `>`, `>>`, `2>`, `&>` (from his history) | with 2.8 |
| [2.10](module-2-users-editors-and-rights/2-10-special-rights-and-acls/) | Special bits and access lists: setuid, sticky, `setfacl` (from his history) |  |

[Module 2 quiz](module-2-users-editors-and-rights/quiz.md) · [answers](module-2-users-editors-and-rights/answers.md)

### [Module 3. Day four, first half: software and scripts](module-3-software-and-scripts/)

| Lesson | Topic | Rahim on film |
|---|---|---|
| [3.1](module-3-software-and-scripts/3-01-packages-and-updates/) | Packages and why updates matter: `apt`, `dpkg`, `apt-cache`, `apt download` | 7.4 min |
| [3.2](module-3-software-and-scripts/3-02-variables/) | Shell scripts: variables, quotes, arithmetic, slices | 24.2 min |
| [3.3](module-3-software-and-scripts/3-03-input-and-conditions/) | Reading input and testing conditions: `read`, `readarray`, `[[ ]]` | 14.6 min |
| [3.4](module-3-software-and-scripts/3-04-case-loops-functions/) | Case, loops and functions | 8.7 min |
| [3.5](module-3-software-and-scripts/3-05-running-your-own-scripts/) | Running your own scripts: `chmod u+x`, `/usr/local/bin`, `PATH` | 7.7 min |
| [3.6](module-3-software-and-scripts/3-06-text-tools/) | Text tools: `grep`, `cut`, `sort`, `uniq`, `sed`, `awk`, `tr`, regular expressions |  |
| [3.7](module-3-software-and-scripts/3-07-chaining-and-jobs/) | Chaining commands and jobs: `;` `&&` `\|\|`, `&`, `jobs`, `fg` |  |
| [3.8](module-3-software-and-scripts/3-08-make-the-shell-your-own/) | Make the shell your own: `.bashrc`, aliases, history |  |
| [3.9](module-3-software-and-scripts/3-09-finding-files/) | Finding files: `find`, `locate` |  |
| [3.10](module-3-software-and-scripts/3-10-a-case-study-with-real-data/) | A case study with real data (his taxi and payroll exercises, with a public data set we download ourselves) |  |

[Module 3 quiz](module-3-software-and-scripts/quiz.md) · [answers](module-3-software-and-scripts/answers.md)

### [Module 4. Day four, second half: hardware and start](module-4-hardware-and-start/)

| Lesson | Topic | Rahim on film |
|---|---|---|
| [4.1](module-4-hardware-and-start/4-01-virtual-machines/) | Virtual machines: KVM, VirtualBox, containers compared | 11.1 min |
| [4.2](module-4-hardware-and-start/4-02-kernel-modules-and-drivers/) | Kernel modules and drivers: `lsmod`, `modprobe`, `rmmod` | 10.2 min |
| [4.3](module-4-hardware-and-start/4-03-how-linux-starts/) | How Linux starts: firmware, boot loader, kernel, initramfs, systemd, `dmesg` | 16.6 min |
| [4.4](module-4-hardware-and-start/4-04-grub-the-boot-menu/) | GRUB, the boot menu | 3.7 min |
| [4.5](module-4-hardware-and-start/4-05-disks-and-partitions/) | Disks and partitions: `fdisk`, `parted`, `mkfs`, `dd`, mounting | 19.2 min |
| [4.6](module-4-hardware-and-start/4-06-processes/) | Processes: `ps`, `pstree`, `top`, `htop`, `kill` | in 4.3 |
| [4.7](module-4-hardware-and-start/4-07-services-and-logs/) | systemd units and logs: `systemctl`, `journalctl` | in 4.3 |
| [4.8](module-4-hardware-and-start/4-08-clock-and-log-rotation/) | Clock and logs: `timedatectl`, chrony, rsyslog, logrotate |  |

[Module 4 quiz](module-4-hardware-and-start/quiz.md) · [answers](module-4-hardware-and-start/answers.md)

### [Module 5. The Canon day: desktops, sources and remote work](module-5-desktops-sources-and-remote-work/)

| Lesson | Topic | Rahim on film |
|---|---|---|
| [5.1](module-5-desktops-sources-and-remote-work/5-01-desktops-and-display-managers/) | Display managers and desktops: GDM, SDDM, LightDM; X11 and Wayland | 14.5 min |
| [5.2](module-5-desktops-sources-and-remote-work/5-02-choosing-a-server/) | Choosing a server, and other distributions: `dnf`, Flatpak, AppImage | 5.4 min |
| [5.3](module-5-desktops-sources-and-remote-work/5-03-package-sources-and-keys/) | Package sources and their keys: `sources.list`, PPAs, `signed-by` | 14.8 min |
| [5.4](module-5-desktops-sources-and-remote-work/5-04-scheduled-jobs/) | Scheduled jobs: cron and timers | in 5.5 |
| [5.5](module-5-desktops-sources-and-remote-work/5-05-ssh-and-fingerprints/) | SSH and fingerprints, telnet and why not | 12.9 min |
| [5.6](module-5-desktops-sources-and-remote-work/5-06-ssh-keys-and-passwords/) | SSH keys and good passwords: `ssh-keygen`, `ssh-copy-id`, `pwgen`, KeePassXC | 6.1 min |
| [5.7](module-5-desktops-sources-and-remote-work/5-07-files-across-machines/) | Files across machines: `scp`, `rsync`, `sshfs`, the backup script | 6.0 min |
| [5.8](module-5-desktops-sources-and-remote-work/5-08-what-is-mounted-at-start/) | What is mounted at start: `fstab`, UUID, `blkid` | 14.5 min |
| [5.9](module-5-desktops-sources-and-remote-work/5-09-lvm-and-zfs-on-a-running-system/) | LVM and ZFS on a running system |  |
| [5.10](module-5-desktops-sources-and-remote-work/5-10-names-and-addresses/) | Names and addresses: DNS and DHCP | 7.5 min |

[Module 5 quiz](module-5-desktops-sources-and-remote-work/quiz.md) · [answers](module-5-desktops-sources-and-remote-work/answers.md)

### [Module 6. Networks](module-6-networks/)

| Lesson | Topic |
|---|---|
| [6.1](module-6-networks/6-01-from-a-home-network-to-the-internet/) | From a home network to the internet: LAN, WAN, DMZ, VPN, VLAN |
| [6.2](module-6-networks/6-02-addresses-ports-packets/) | Addresses, ports, packets; IPv4 and IPv6 |
| [6.3](module-6-networks/6-03-looking-at-your-network/) | Looking at your network: `ip`, `nmcli`, `resolv.conf`, `nslookup`, `traceroute` |
| [6.4](module-6-networks/6-04-netplan-networkmanager-and-a-bridge/) | Netplan and NetworkManager, and a bridge for virtual machines |
| [6.5](module-6-networks/6-05-watching-traffic/) | Watching traffic: `ss`, `tcpdump`, Wireshark on our own lab network |

[Module 6 quiz](module-6-networks/quiz.md) · [answers](module-6-networks/answers.md)

### [Module 7. Days five and six: your own server](module-7-your-own-server/)

| Lesson | Topic | Rahim on film |
|---|---|---|
| [7.1](module-7-your-own-server/7-01-databases-and-mariadb/) | Databases: kinds, MariaDB, `mysql_secure_installation`, users by host | 20.5 min |
| [7.2](module-7-your-own-server/7-02-the-database-exercise/) | The database exercise: a table filled by cron, a dump, a copy on a second machine | in 7.1 |
| [7.3](module-7-your-own-server/7-03-designing-a-database-with-dbml/) | Designing a database with DBML |  |
| [7.4](module-7-your-own-server/7-04-a-web-server-with-apache/) | A web server: Apache, sites, permissions | 7.1 min |
| [7.5](module-7-your-own-server/7-05-servers-in-the-browser-and-in-the-cloud/) | Servers in the browser and in the cloud: Cockpit, a cloud server | in 7.4 |
| [7.6](module-7-your-own-server/7-06-building-software-from-its-source/) | Building software from its source: `./configure`, `make`, `make install` | 6.7 min |
| [7.7](module-7-your-own-server/7-07-curl-wget-and-rest/) | curl, wget and REST |  |
| [7.8](module-7-your-own-server/7-08-keeping-your-scripts-in-git/) | Keeping your scripts in git |  |

[Module 7 quiz](module-7-your-own-server/quiz.md) · [answers](module-7-your-own-server/answers.md)

### [Module 8. Day seven: containers, automation, cluster](module-8-containers-automation-cluster/)

| Lesson | Topic | Rahim on film |
|---|---|---|
| [8.1](module-8-containers-automation-cluster/8-01-containers-and-kubernetes/) | Containers and Kubernetes: Docker, compose, microk8s | 24.4 min |
| [8.2](module-8-containers-automation-cluster/8-02-automation-with-ansible/) | Automation with Ansible | 14.0, with 8.3 |
| [8.3](module-8-containers-automation-cluster/8-03-finding-faults-in-a-calm-order/) | Finding faults in a calm order | in 8.2 |
| [8.4](module-8-containers-automation-cluster/8-04-building-a-small-cluster/) | Building a small cluster: kubeadm, flannel, a NodePort service | 8.5 min |
| [8.5](module-8-containers-automation-cluster/8-05-closing-the-doors/) | Closing the doors: firewall, updates, fail2ban, sudoers, AppArmor, auditd |  |
| [8.6](module-8-containers-automation-cluster/8-06-the-final-project/) | Final Linux project: a site with database, backup and monitoring, marked by a script |  |

[Module 8 quiz](module-8-containers-automation-cluster/quiz.md) · [answers](module-8-containers-automation-cluster/answers.md)

Modules 9 to 13 cover incident response and forensics, in the order of Rahim's five-day programme.

### [Module 9. Day one: understanding and managing incidents](module-9-understanding-and-managing-incidents/)

| Lesson | Topic |
|---|---|
| [9.1](module-9-understanding-and-managing-incidents/9-01-what-an-incident-is/) | What an incident is, and what a good response saves |
| [9.2](module-9-understanding-and-managing-incidents/9-02-the-order-of-work/) | The order of work: NIST, SANS and CSF 2.0 side by side |
| [9.3](module-9-understanding-and-managing-incidents/9-03-managing-an-incident/) | Managing an incident: normal first, triage, an audit trail, detection |
| [9.4](module-9-understanding-and-managing-incidents/9-04-a-breach-through-a-supplier/) | Case: a breach through a supplier (Target, 2013) |
| [9.5](module-9-understanding-and-managing-incidents/9-05-priorities-notification-metrics/) | Priorities, notification and metrics |

[Module 9 quiz](module-9-understanding-and-managing-incidents/quiz.md) · [answers](module-9-understanding-and-managing-incidents/answers.md)

### [Module 10. Day two: conducting investigations](module-10-conducting-investigations/)

| Lesson | Topic |
|---|---|
| [10.1](module-10-conducting-investigations/10-01-where-to-start/) | Investigating a phone, a laptop, a server: where to start |
| [10.2](module-10-conducting-investigations/10-02-what-disappears-first/) | Approaching the problem: what disappears first, notes, chain of custody |
| [10.3](module-10-conducting-investigations/10-03-a-forensic-copy/) | A forensic copy with hashes; `ddrescue` for a failing drive |
| [10.4](module-10-conducting-investigations/10-04-first-steps-of-malware-analysis/) | Analysing the evidence: first steps of malware analysis on a harmless lab program |
| [10.5](module-10-conducting-investigations/10-05-getting-back-to-normal/) | Getting back to normal: containment choices, cleaning, lessons learned |
| [10.6](module-10-conducting-investigations/10-06-the-computer-system-for-an-investigator/) | The computer system for an investigator: boot, firmware, where traces live |
| [10.7](module-10-conducting-investigations/10-07-file-systems-by-hand/) | File systems by hand: FAT, NTFS, ext4, a lost partition table, TRIM, slack space |
| [10.8](module-10-conducting-investigations/10-08-the-hex-exercise/) | The hex exercise: find a book inside a disk image, change a file without changing its time |
| [10.9](module-10-conducting-investigations/10-09-memory/) | Memory: what is in it and how it is read (Volatility 3 on our own capture) |

[Module 10 quiz](module-10-conducting-investigations/quiz.md) · [answers](module-10-conducting-investigations/answers.md)

### [Module 11. Day three: networks and logs](module-11-networks-and-logs/)

| Lesson | Topic |
|---|---|
| [11.1](module-11-networks-and-logs/11-01-first-line-response-role-play/) | First-line response, as a role play |
| [11.2](module-11-networks-and-logs/11-02-network-traces/) | Network traces of an incident |
| [11.3](module-11-networks-and-logs/11-03-logs-on-linux/) | Logs on Linux: who logged in, what ran, what changed |
| [11.4](module-11-networks-and-logs/11-04-windows-event-logs/) | Windows event logs read on Linux: logon types, 4624, 4672, 4697, 7045 |
| [11.5](module-11-networks-and-logs/11-05-a-small-siem-with-rsyslog/) | A small SIEM with rsyslog |

[Module 11 quiz](module-11-networks-and-logs/quiz.md) · [answers](module-11-networks-and-logs/answers.md)

### [Module 12. Day four: threats, email, reports, systems](module-12-threats-email-reports-systems/)

| Lesson | Topic |
|---|---|
| [12.1](module-12-threats-email-reports-systems/12-01-identifying-threats/) | Identifying threats: the common kinds, and the signs on a system |
| [12.2](module-12-threats-email-reports-systems/12-02-email-as-evidence/) | Email as evidence: headers, attachments, mailboxes, a PST on Linux |
| [12.3](module-12-threats-email-reports-systems/12-03-writing-the-report/) | Writing the report |
| [12.4](module-12-threats-email-reports-systems/12-04-windows-for-the-investigator/) | Windows for the investigator: structure, logs, registry, USB history |
| [12.5](module-12-threats-email-reports-systems/12-05-linux-for-the-investigator/) | Linux for the investigator: a summary pointing back to Modules 1 to 8 |

[Module 12 quiz](module-12-threats-email-reports-systems/quiz.md) · [answers](module-12-threats-email-reports-systems/answers.md)

### [Module 13. Forensics practical and the final case](module-13-forensics-and-the-final-case/)

| Lesson | Topic |
|---|---|
| [13.1](module-13-forensics-and-the-final-case/13-01-imaging-a-disk-on-linux/) | Imaging a disk on Linux (`dd`, `dcfldd`, `ewfacquire`), the same steps as FTK Imager |
| [13.2](module-13-forensics-and-the-final-case/13-02-autopsy/) | Autopsy: a case, data sources, reviewing the results |
| [13.3](module-13-forensics-and-the-final-case/13-03-the-sleuth-kit-timeline/) | The Sleuth Kit timeline: `fls -r -m /`, `mactime` |
| [13.4](module-13-forensics-and-the-final-case/13-04-final-case-press01/) | Final case `press01`: a small server was broken into; find out how, with evidence we prepared ourselves |
| [13.5](module-13-forensics-and-the-final-case/13-05-the-assessment/) | The assessment, with answers explained |

[Module 13 quiz](module-13-forensics-and-the-final-case/quiz.md) · [answers](module-13-forensics-and-the-final-case/answers.md)

## Practice beyond the lessons

- [Lab set-up](lab-setup.md): the practice machine every lesson uses.
- [Rahim's own material](rahim-ali/): his course outline and the case studies he set his class.
- [Final Linux project](module-8-containers-automation-cluster/8-06-the-final-project/files/): scripts that build a model server, mark yours and remove it.
- [Final case press01](module-13-forensics-and-the-final-case/13-04-final-case-press01/files/): scripts that stage a break-in on your own practice machine for you to investigate.

## What you need

A computer with at least 4 GB of memory and 25 GB of free disk, or a virtual machine. Module 0 shows how to get there without
losing Windows.

## Credits

Rahim Ali did the teaching and wrote the course plan and the case studies. Sage Khan wrote the script, slides, lab files and
these notes, and did the filming and editing.
Each lesson lists its own sources at the end of its notes.

Course content after the teaching of the late Rahim Ali. Notes and pictures (c) 2026 Muhammad Danyal Khan (SageQuest).

---

<sub>The lessons are narrated by an AI voice made from Rahim's own recordings, with the approval of his family.</sub>
