# The Case of press01

*An article to go with lesson 13.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Lantern Print House is a made-up print shop with one server, press01. It holds the shop's order database and the logins of its designers. The owner calls one evening. A process called kworker is busy on press01, and nobody started it. Everything in this case was staged by us on the lab machine, Ubuntu 26.04.1, with addresses from the ranges RFC 5737 reserves for documentation (Arkko et al. 2010) [1] and customers who do not exist, and all of it was removed afterwards. Every clue below comes from a lesson you have already done.

## Our Order of Work

1. Memory and connections first, then the disk, lesson 10.2.
2. Who logged in, and from where.
3. What changed, in accounts, programs and ways back in.
4. What crossed the network, and what was read.
5. A timeline, alternative explanations, then the report.

The memory capture of lesson 10.9 comes first on a real case. In this article we go straight to what the machine's own records say.

## Who Got In

The lab machine had been used for earlier runs, so we read auth.log only from 18:30 local time, when the trouble began. Its timestamps are ISO 8601 strings, so a plain text comparison in awk does the job.

```
sudo awk '$1 >= "2026-12-22T18:30"' /var/log/auth.log | grep -c 'Failed password for designer1 from 203.0.113.45'; sudo grep 'sshd.*Failed passwor[d]' /var/log/auth.log | tail -2 | cut -c1-125
```

Twelve failed passwords for designer1, all from 203.0.113.45. The last two were at 18:32:47 and 18:32:54, from source ports 33182 and 33196, a new connection every few seconds. People do not retry that fast, and programs do. The [d] in the pattern matters on this machine, because sudo writes each of our own commands into auth.log, and without it grep would also find our search for the words.

```
sudo grep 'Accepted passwor[d]' /var/log/auth.log | tail -1 | cut -c1-125
```

At 18:39:16 came "Accepted password for designer1 from 203.0.113.45 port 46502." The same address, six minutes after the last failure.

One remark for the report. Ubuntu 26.04's OpenSSH punishes this kind of guessing by default. Its PerSourcePenalties setting refuses, for a while, "clients that disconnect after making one or more unsuccessful authentication attempts" (OpenSSH, sshd_config(5)) [2]. We switched it off for the lab so that the guessing would get through. On a stock server, sshd would have started refusing that address for short spells.

## Root in Five Seconds

```
sudo awk '$1 >= "2026-12-22T18:30"' /var/log/auth.log | grep 'designer1 : ' | cut -c1-140
```

At 18:39:21 designer1 ran COMMAND=/usr/bin/bash /tmp/a.sh as USER=root, from PWD=/home/designer1. designer1 was in the sudo group. The script is no longer in /tmp, so we know its name and not its content, and everything it did has to be read from what it left.

## What They Left

```
awk -F: '$3==0' /etc/passwd; sudo grep 'new use[r]' /var/log/auth.log | tail -1 | cut -c1-125
```

Two accounts had user number 0, root and sysupd. Only root should. useradd had logged its creation at 18:39:22, "new user: name=sysupd, UID=0, GID=0, home=/root, shell=/bin/bash," one second after the script started.

```
sudo find / -xdev -type f -perm -4000 -mmin -60 2>/dev/null; ls -l /var/tmp/.x
```

A SUID file changed within the last hour, /var/tmp/.x, owned by root, -rwsr-xr-x and 1,540,520 bytes, hidden by the dot in its name. A SUID shell runs as its owner, root, for anyone who starts it.

```
systemctl list-unit-files --state=enabled | grep dbus-update; systemctl cat dbus-update.service | grep -v '^$'
```

A service with a harmless-sounding name, dbus-update.service, enabled at boot. Its unit file, /etc/systemd/system/dbus-update.service, gave the description D-Bus update helper, ExecStart=/tmp/.cache/kworker /tmp/.cache/.k, Restart=always and WantedBy=multi-user.target. A program in a hidden folder of /tmp, run as root at every boot and restarted whenever it stops.

## The Busy kworker

```
P=$(systemctl show -p MainPID --value dbus-update); ps -o pid,user,cmd -p $P; sudo ls -l /proc/$P/exe /proc/$P/fd/255 | awk '{print $(NF-3), $(NF-2), $(NF-1), $NF}'
```

Process 233160, user root, command /tmp/.cache/kworker /tmp/.cache/.k. Real kernel workers are threads of the kernel. ps shows them in square brackets, they have no program file, and /proc/PID/status marks them with "Kthread kernel thread flag, 1 is yes, 0 is no" (Linux kernel documentation, /proc) [3]. This one had a program file, and it was gone. /proc/233160/exe pointed to /tmp/.cache/kworker (deleted), and the proc manual says that when "the pathname has been unlinked, the symbolic link will contain the string ' (deleted)'" (Linux man-pages, proc_pid_exe(5)) [4]. Descriptor 255, where bash keeps the script it is running, pointed to /tmp/.cache/.k (deleted). So kworker is a renamed shell running a deleted script. While the process lives, both can still be copied out through /proc, and that copy belongs in the evidence before anyone stops the service.

```
sudo crontab -l | tail -1
```

root's crontab ended with */10 * * * * /tmp/.cache/kworker /tmp/.cache/.k > /dev/null 2>&1, a second way to start it again every ten minutes. With both files deleted, this line and the service would fail the next time they start the program. The running process holds the only copy left, which is one more reason to copy it out through /proc first.

```
sudo ls -l /home/designer1/.ssh/authorized_keys | cut -c1-11,35-; sudo cut -c1-24,70- /home/designer1/.ssh/authorized_keys
```

designer1's authorized_keys, mode -rw-------, was written at 18:39, and held an ssh-ed25519 key with the comment ops@vps. A way in that no longer needs the password, as lesson 5.6 showed.

```
grep ' install ' /var/log/dpkg.log | grep socat | tail -1 | cut -c1-110
```

socat 1.8.1.1-1ubuntu0.1 was installed at 18:39:28, inside the same minute. Nothing we found used it. A tool installed and unexplained goes into the report as exactly that.

## What Left the Machine

```
sudo timeout 50 tcpdump -l -n -i lo -c 2 'dst port 8082 and tcp[tcpflags] & tcp-syn != 0' 2>/dev/null | cut -c1-110
```

Two new connections to 198.51.100.7 on port 8082, at 18:48:45.594 and 18:49:05.653, twenty seconds apart. Calls on a fixed timer are the beacon of lesson 11.2. For the lab we had put 198.51.100.7 on an interface of the machine itself, which is why we listened on lo and why the source and destination show the same address.

```
sudo stat -c 'modified %y' /srv/orders/orders.db; sudo stat -c 'read %x' /srv/orders/orders.db
```

The order database was last modified on 2026-12-19 at 18:30:29, three days earlier, and last read on 2026-12-22 at 18:39:44, during the break-in. Under relatime, the default since Linux 2.6.30, the access time is updated when the old one is no later than the last change or "more than 1 day old" (util-linux, mount(8)) [5]. On a file left alone for three days one of the two holds, so the read was written down. It records the last read only, and our own investigation must not open the file before stat has run.

## The Story in UTC

```
sudo awk '$1 >= "2026-12-22T18:30"' /var/log/auth.log | grep -E 'Accepted password|COMMAND=|new user|new group' | grep -v ' student : \|name=designer1\|pkexec' | cut -c12-19,43-130
```

The lines filtered out are our own lab commands. The machine's clock ran at +05:00, so every time below is converted to UTC, as lesson 12.3 asked. dpkg.log writes local time with no zone at all, so its line is converted the same way and marked as such in the notes.

| Time, UTC | What happened | Source |
|---|---|---|
| 13:32:47 to 13:32:54 | the last of twelve failed passwords for designer1 from 203.0.113.45 | auth.log |
| 13:39:16 | password accepted for designer1 from 203.0.113.45 | auth.log |
| 13:39:21 | designer1 ran /tmp/a.sh as root through sudo | auth.log |
| 13:39:22 | sysupd created with UID 0 | auth.log |
| 13:39 | /var/tmp/.x written, SUID root | file time |
| 13:39:28 | socat installed | dpkg.log, local time converted |
| 13:39:44 | orders.db read | file time |
| 13:48:45 and 13:49:05 | connections to 198.51.100.7:8082 | tcpdump |

## What We Can Say, and What We Cannot

| Step | Evidence |
|---|---|
| guessed designer1's password over SSH | auth.log, twelve failures then success, one address |
| became root through sudo | auth.log, the script run as root |
| made ways back in | a UID 0 account, a SUID shell, a service, a cron line, an SSH key |
| called out to its server | the beacon, every twenty seconds |
| read the orders | the database's access time |

Two lines of this table need care. Did the orders leave? The read time says the file was opened. It does not say what happened next, so the report says the orders were read and leaves the question of sending open until the firewall and any outside logs have been checked. The six minutes between the last failure and the success need care too. A thirteenth guess is one explanation, and a password found somewhere else is another. NIST SP 800-86 asks for each plausible explanation to be proved or disproved (Kent et al. 2006) [6], so both go in the report with what was done to test them.

## What to Change

| Fix | Lesson |
|---|---|
| SSH keys only, no passwords | 5.6 |
| slow down repeated guessing, and leave PerSourcePenalties on | 8.5 |
| no sudo for accounts that do not need it | 2.7 |
| send logs to another machine | 11.5 |
| rebuild the server from a clean image, and do not just delete what we found | 10.5 |

The last row is the one people resist. We found five ways back in. We cannot prove there is no sixth, and NIST's guide asks responders to "check restored assets for indicators of compromise, and remediate the root causes of the incident before production use" (Nelson et al. 2025) [7]. A clean rebuild does both.

Then we cleaned up our staging. Only root had UID 0 again, designer1 no longer existed, /var/tmp/.x and /srv/orders were gone, dbus-update was not found, the lab interface was removed, SSH and socat were purged and sudo was locked.

## Exercises

Allow two hours, in a virtual machine.

1. Stage a case of your own, with a weak password, a sudo account and three ways back in, using only documentation addresses.
2. Ask a classmate to find every trace, starting from auth.log, with the commands of this article.
3. Copy the running program and its script out through /proc before stopping anything.
4. Put every trace on a timeline in UTC, converting each source.
5. Write the executive summary and the incident report of lesson 12.3, with two alternative explanations.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which evidence shows how the attacker got in?
   <details><summary>Answer</summary>Failed and then accepted passwords from one address. Everything else came after.</details>
2. How did we know kworker was not a real kernel worker?
   <details><summary>Answer</summary>It had a program file, in /tmp, already deleted, and it ran a script. Kernel threads have no program file.</details>
3. After finding all this, what is the safe fix?
   <details><summary>Answer</summary>Rebuild from a clean image. We cannot be sure we found everything.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Every clue in this case came from a lesson you had already done. In the next and last lesson, the assessment, you check how much of it stayed with you.

## References

1. Arkko et al. 2010, "IPv4 Address Blocks Reserved for Documentation," RFC 5737, IETF, January 2010, https://www.rfc-editor.org/rfc/rfc5737.txt. Accessed 21 December 2026.
2. OpenSSH, "sshd_config(5): OpenSSH daemon configuration file," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/sshd_config.5.html. Accessed 28 December 2026.
3. Linux kernel documentation, "The /proc Filesystem," https://docs.kernel.org/filesystems/proc.html. Accessed 21 December 2026.
4. Linux man-pages, "proc_pid_exe(5)," Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/proc_pid_exe.5.html. Accessed 22 December 2026.
5. util-linux, "mount(8)," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/mount.8.html. Accessed 22 December 2026.
6. Kent et al. 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST SP 800-86, August 2006, section 3.4, https://doi.org/10.6028/NIST.SP.800-86. Accessed 22 December 2026.
7. Nelson et al. 2025, "Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile," NIST SP 800-61r3, April 2025, https://doi.org/10.6028/NIST.SP.800-61r3. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
