# Check What You Closed

*An article to go with lesson 8.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

No film exists of this part of the course, only Rahim's notes, and one rule in them belongs at the top of every change. Always make a copy of a config file, then work on it. Every step in this lesson changes a file the system trusts, the firewall, the sudo rules, the audit rules, so the rule earns its place at the top. His notes also say what ufw stands for, the uncomplicated firewall, and advise setting 755 recursively during deployment, a line we will correct. We closed the doors of our lab machine, Ubuntu 26.04.1, one at a time, and then checked each one, since a door you never tested may still be open.

## The Firewall

```
sudo ufw status verbose
sudo ufw default deny incoming
sudo ufw limit 22/tcp
sudo ufw deny from 203.0.113.45
sudo ufw enable
sudo ufw status numbered
```

Before we began, ufw said "Status: inactive." Its manual explains the starting point, that "on installation, ufw is disabled with a default incoming policy of deny" (ufw, ufw(8)) [1]. After our lines, the rules read 22/tcp LIMIT IN from anywhere, a DENY for 203.0.113.45, an address reserved for documentation, and the same SSH rule for IPv6. Everything else coming in was refused by the default. limit is the useful word here. ufw "will deny connections if an IP address attempts to initiate 6 or more connections within 30 seconds" [1], which slows a password guesser to a crawl.

## Bans That Work

fail2ban reads the logs and bans an address that keeps failing. Its jail settings define maxretry as the "number of failures that have to occur in the last findtime seconds to ban the IP" (fail2ban, jail.conf(5)) [2].

```
sudo fail2ban-client status
sudo fail2ban-client status sshd
sudo fail2ban-client set sshd banip 203.0.113.45
```

One jail was running, sshd, matching journal lines from ssh.service. After a ban we added by hand to show where it appears, the jail listed "Currently banned: 1" and the address.

Installed is not the same as working. In the case study at the end of this course, fail2ban was installed on the server and never switched on for SSH, and that gap is part of the root cause. `fail2ban-client status sshd` answers the question in one line. Ask it on every server you look after.

## Who May Use sudo

Rahim's class once gave an automation account its sudo rights with a file in /etc/sudoers.d, made with touch and edited directly. A broken sudo rule can lock every admin out, so check it before it goes in. First a deliberate mistake, a rule missing one colon.

```
printf 'deploy ALL=(root) NOPASSWD /usr/bin/systemctl restart ssh\n' > /tmp/deploy
sudo visudo -cf /tmp/deploy
```

visudo refused it with "syntax error: expecting ':' but found '/'" and "invalid sudoers file." Its manual describes `-c` as "check-only mode" for syntax errors (sudo project, visudo(8)) [3]. With `NOPASSWD:` it printed "parsed OK."

We installed it as /etc/sudoers.d/deploy.conf, read-only and owned by root, mode 0440, which the sudoers manual gives as "the default file mode" (sudo project, sudoers(5)) [4]. Then we asked what deploy could do.

```
sudo install -m 0440 -o root -g root /tmp/deploy /etc/sudoers.d/deploy.conf
sudo -l -U deploy
```

"User deploy is not allowed to run sudo." The rule was right and sudo ignored it. Renamed to plain /etc/sudoers.d/deploy, the same command listed "(root) NOPASSWD: /usr/bin/systemctl restart ssh." The manual explains it. sudo reads each file in /etc/sudoers.d, "skipping file names that end in '~' or contain a '.' character to avoid causing problems with package manager or editor temporary/backup files" [4]. sudo-rs, the sudo of Ubuntu 26.04, says the same in its own manual (sudo-rs, sudoers(5)) [5]. Editor backups never become rules, which is good. A rule named web.conf never works either, and nothing warns you.

Keep the rule narrow as well. One command for a tool account, never all of them. MITRE ATT&CK quotes the line to avoid, `user1 ALL=(ALL) NOPASSWD: ALL`, and warns that adversaries "can also abuse poor configurations of these mechanisms to escalate privileges without needing the user's password" (MITRE ATT&CK, T1548.003 Sudo and Sudo Caching) [6].

One more correction from his notes. 755 for everything on deployment makes every file a program anyone may run. Folders want 755 and files 644, as lesson 7.4 showed.

## Fences

AppArmor keeps each program inside a fence of rules. On our machine `aa-status` reported 244 profiles loaded, 165 of them in enforce mode, among them cupsd and rsyslogd. Ubuntu's documentation names the two modes.

| Mode | What happens |
|---|---|
| enforce | a forbidden action is blocked and logged |
| complain | it is only logged, for testing a profile |

In complain mode "profile violations are permitted and logged," and in enforce mode AppArmor "enforces profile policy in addition to logging the violation" (Ubuntu Server documentation, AppArmor) [7]. We met one fence already in lesson 6.5, when tshark could not read a capture in our home folder.

## A Trail

The audit system is the closest thing Linux has to Windows' security event log. One rule watches the account file.

```
sudo auditctl -a always,exit -F arch=b64 -F path=/etc/passwd -F perm=wa -F key=passwd
sudo useradd auditdemo
sudo ausearch -k passwd -i | grep 'type=SYSCALL.*comm=useradd'
```

The older form, `-w /etc/passwd -k passwd`, still works, and the manual has marked it as deprecated. "The -w form of writing watches is for backwards compatibility," and watches should be converted "to the syscall form of rules" (Linux Audit, auditctl(8)) [8]. Our rule is that form, the same shape as the manual's own example for /etc/shadow.

As for who and what, the record answered both. success=yes, comm=useradd, exe=/usr/sbin/useradd, uid=root, and auid=student. auid is the account that logged in, and it stays the same through sudo. The pam_loginuid manual explains why. The module sets the login user for entry points such as login and sshd, and must not be used "for applications like sudo or su as that defeats the purpose by changing the loginuid to the account they just switched to" (Linux-PAM, pam_loginuid(8)) [9]. sudo changes uid and leaves auid alone, which is why the audit log can still name a person after an incident.

## Updates, and What Each Door Is For

```
apt list --upgradable | wc -l
systemctl is-enabled unattended-upgrades
```

Our machine had 388 lines of updates waiting, and automatic security updates were enabled. Each door answers something attackers do.

| Attackers try | ATT&CK | Door |
|---|---|---|
| guessing passwords | T1110 | ufw limit, fail2ban |
| using a loose sudo rule | T1548.003 | visudo, one command |
| switching the firewall off | T1686 | auditd, alerts |

MITRE describes brute force as adversaries who "may use brute force techniques to gain access to accounts when passwords are unknown" (MITRE ATT&CK, T1110 Brute Force) [10], and T1686 as adversaries who "may disable or modify host-based or network firewalls to impair defensive mechanisms" (MITRE ATT&CK, T1686 Disable or Modify System Firewall) [11]. The second is why a firewall needs a trail of its own. An attacker who turns it off would rather you did not find out.

When we were done, we removed every rule, user and package again, turned ufw off and locked sudo.

## Exercises

Allow forty minutes, in a virtual machine.

1. Copy the folder /etc/ufw somewhere safe, then turn on ufw with SSH limited, and read the rules back.
2. Write a sudo rule for one command, check it with visudo -cf, and install it with mode 0440 under a name without a dot.
3. Watch /etc/passwd with auditd, add a user with sudo, and find the event and its auid with ausearch.
4. Ask fail2ban-client status sshd whether the jail is really on.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You save a sudo rule as /etc/sudoers.d/web.conf. What happens?
   <details><summary>Answer</summary>sudo skips it, because the name contains a dot. Nothing warns you.</details>
2. In an audit record, which field shows who logged in, even after sudo?
   <details><summary>Answer</summary>auid, the audit user id. sudo changes uid and leaves auid alone.</details>
3. fail2ban is installed. Does that protect SSH?
   <details><summary>Answer</summary>Only if the sshd jail is enabled. Check with fail2ban-client status sshd.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His first rule, copy the file before you touch it, belongs above every step here. Close what you do not need, check what you closed, and keep a trail. In the next lesson comes the final project.

## References

1. ufw project, "ufw(8): program for managing a netfilter firewall," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/ufw.8.html. Accessed 22 December 2026.
2. fail2ban project, "jail.conf(5): configuration for the fail2ban server," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/jail.conf.5.html. Accessed 22 December 2026.
3. sudo project, "visudo(8): edit the sudoers file," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/visudo.8.html. Accessed 22 December 2026.
4. sudo project, "sudoers(5): default sudo security policy plugin," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/sudoers.5.html. Accessed 22 December 2026.
5. Trifecta Tech Foundation, "sudoers(5)," sudo-rs documentation, https://github.com/trifectatechfoundation/sudo-rs. Accessed 22 December 2026.
6. MITRE ATT&CK, "Abuse Elevation Control Mechanism: Sudo and Sudo Caching, Sub-technique T1548.003," https://attack.mitre.org/techniques/T1548/003/. Accessed 22 December 2026.
7. Ubuntu Server documentation, "AppArmor," https://ubuntu.com/server/docs/how-to/security/apparmor/. Accessed 22 December 2026.
8. Linux Audit, "auditctl(8): a utility to assist controlling the kernel's audit system," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/auditctl.8.html. Accessed 22 December 2026.
9. Linux-PAM, "pam_loginuid(8): Record user's login uid to the process attribute," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/pam_loginuid.8.html. Accessed 22 December 2026.
10. MITRE ATT&CK, "Brute Force, Technique T1110," https://attack.mitre.org/techniques/T1110/. Accessed 22 December 2026.
11. MITRE ATT&CK, "Disable or Modify System Firewall, Technique T1686," https://attack.mitre.org/techniques/T1686/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
