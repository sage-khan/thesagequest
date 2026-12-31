# Module 5. The Canon day: desktops, sources and remote work

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions | Rahim on film |
|---|---|---|---|---|
| [5.1](5-01-desktops-and-display-managers/) | Display managers and desktops: GDM, SDDM, LightDM; X11 and Wayland | 5 | 2 | 14.5 min |
| [5.2](5-02-choosing-a-server/) | Choosing a server, and other distributions: `dnf`, Flatpak, AppImage | 5 | 2 | 5.4 min |
| [5.3](5-03-package-sources-and-keys/) | Package sources and their keys: `sources.list`, PPAs, `signed-by` | 5 | 2 | 14.8 min |
| [5.4](5-04-scheduled-jobs/) | Scheduled jobs: cron and timers | 5 | 2 | in 5.5 |
| [5.5](5-05-ssh-and-fingerprints/) | SSH and fingerprints, telnet and why not | 5 | 2 | 12.9 min |
| [5.6](5-06-ssh-keys-and-passwords/) | SSH keys and good passwords: `ssh-keygen`, `ssh-copy-id`, `pwgen`, KeePassXC | 5 | 2 | 6.1 min |
| [5.7](5-07-files-across-machines/) | Files across machines: `scp`, `rsync`, `sshfs`, the backup script | 5 | 2 | 6.0 min |
| [5.8](5-08-what-is-mounted-at-start/) | What is mounted at start: `fstab`, UUID, `blkid` | 5 | 2 | 14.5 min |
| [5.9](5-09-lvm-and-zfs-on-a-running-system/) | LVM and ZFS on a running system | 4 | 2 |  |
| [5.10](5-10-names-and-addresses/) | Names and addresses: DNS and DHCP | 4 | 2 | 7.5 min |

## What you practise

**[5.1](5-01-desktops-and-display-managers/) Display managers and desktops: GDM, SDDM, LightDM; X11 and Wayland**

1. Find your session type with echo $XDG_SESSION_TYPE.
2. Check which display manager runs with systemctl status display-manager.
3. Look for Xwayland in the list of processes.
4. In a virtual machine, install lightdm and choose it when asked.
5. Log out, and look at the new login screen.

**[5.2](5-02-choosing-a-server/) Choosing a server, and other distributions: `dnf`, Flatpak, AppImage**

1. Press Ctrl+Alt+F3, look at the console, and go back.
2. Read /etc/os-release and find ID_LIKE.
3. In a virtual machine, install tasksel and list its groups.
4. Run snap list and see what came as a snap.
5. Try a Fedora or AlmaLinux live image, and use dnf.

**[5.3](5-03-package-sources-and-keys/) Package sources and their keys: `sources.list`, PPAs, `signed-by`**

1. Read the sources file of your Ubuntu, and find its components.
2. List /usr/share/keyrings.
3. In a virtual machine, add DBeaver's source with its key.
4. Run apt-cache policy dbeaver-ce, then install it if you like.
5. Remove the list and the key, and run apt update again.

**[5.4](5-04-scheduled-jobs/) Scheduled jobs: cron and timers**

1. Write a one-line script that appends the date to a file.
2. Run it every minute from crontab, and check the file.
3. Find the runs in /var/log/syslog.
4. Change the schedule to every five minutes.
5. Remove it with crontab -r.

**[5.5](5-05-ssh-and-fingerprints/) SSH and fingerprints, telnet and why not**

1. Install openssh-server in a virtual machine.
2. Log in to it from another machine and read the fingerprint.
3. Compare it on the server with ssh-keygen -lf.
4. Look at ~/.ssh/known_hosts, and find your login on the server with journalctl and grep Accepted.
5. Hash a file with sha256sum, change one letter, and hash it again.

**[5.6](5-06-ssh-keys-and-passwords/) SSH keys and good passwords: `ssh-keygen`, `ssh-copy-id`, `pwgen`, KeePassXC**

1. Make a key with ssh-keygen, with a passphrase.
2. Copy it to a second machine or account with ssh-copy-id.
3. Log in, and see that no password is asked.
4. Install pwgen and make three 30-character passwords.
5. Put them in KeePassXC.

**[5.7](5-07-files-across-machines/) Files across machines: `scp`, `rsync`, `sshfs`, the backup script**

1. Copy one file and one folder from a second machine with scp.
2. Copy the folder with rsync, change one file there, run rsync again.
3. Mount the folder with sshfs, then let go with fusermount3 -u.
4. Write the backup script, run it by hand, then from cron.
5. Change the cron line to once an hour when it works.

**[5.8](5-08-what-is-mounted-at-start/) What is mounted at start: `fstab`, UUID, `blkid`**

1. In a virtual machine, take a snapshot.
2. Add a small second disk, make ext4 on it, read its UUID with blkid.
3. Copy fstab, then add a line for the disk with nofail.
4. Run findmnt --verify, then mount -a.
5. Restart the machine and see the disk mounted.

**[5.9](5-09-lvm-and-zfs-on-a-running-system/) LVM and ZFS on a running system**

1. In a virtual machine, add two small disks and take a snapshot of the machine.
2. Make a volume group from one disk and a 500 MB volume with ext4, then mount it.
3. Add the second disk and grow the volume with lvextend -r while it is mounted.
4. On two fresh disks, make a ZFS mirror, snapshot it, delete a file, roll back.

**[5.10](5-10-names-and-addresses/) Names and addresses: DNS and DHCP**

1. Find your address, lease time, router and DNS server with ip addr and nmcli.
2. Copy /etc/hosts, add a name for another machine, and ping it by name.
3. Run dnsmasq on 127.0.0.2 with your own lab.home names, and ask it with dig.
4. Check the clock with timedatectl and chronyc sources.

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
