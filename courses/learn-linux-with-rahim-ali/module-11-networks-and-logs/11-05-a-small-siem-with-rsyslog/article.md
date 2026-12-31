# Ten Lines of SIEM

*An article to go with lesson 11.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's decks kept coming back to the same people, the security team that runs the SIEM and the SOC analysts who watch it. In his session on log analysis he asked for one more thing, that logs be kept somewhere the intruder cannot reach. This lesson puts those two ideas together in the smallest form that still works. rsyslog, which already writes Ubuntu's own logs as lesson 4.8 showed, receives the logs of three machines, keeps one file for each, and copies every failed login to an alerts file. Everything runs on our lab machine, Ubuntu 26.04.1.

## What a SIEM Does

SIEM stands for security information and event management. Strip away the dashboards and it does four jobs.

1. It collects logs from every machine, as they are written.
2. It keeps them on a machine the attacker has not reached.
3. It lines them up in time, so events from different machines can be read in order.
4. It matches events across machines, and raises alerts.

Products range from free and open source to large commercial ones. Wazuh, for one, describes itself as "a free and open source security platform that unifies XDR (Extended Detection and Response) and SIEM (Security Information and Event Management) capabilities" (Wazuh, getting started) [1]. Underneath each of them sits the idea we build here.

## The Whole Configuration

```
cat /etc/rsyslog.d/30-lab-siem.conf
```

```
# Lab: receive logs from other machines and keep one file per machine
module(load="imtcp")
template(name="perhost" type="string" string="/var/log/remote/%HOSTNAME%.log")
ruleset(name="remote") {
    action(type="omfile" dynaFile="perhost")
    if $msg contains "Failed password" then {
        action(type="omfile" file="/var/log/remote/alerts.log")
    }
}
input(type="imtcp" port="10514" address="127.0.0.1" ruleset="remote")
```

Ten lines, and each one has a job.

| Line | Does |
|---|---|
| module(load="imtcp") | loads the module that receives syslog over TCP |
| template perhost | builds a file name from the machine's name |
| action with dynaFile | writes each line to its machine's file |
| if $msg contains | picks out the failed logins |
| the second action | copies them to alerts.log |
| input | listens on TCP port 10514, on this machine only |

The rsyslog documentation describes each piece in plain terms. imtcp's port setting "starts a TCP server on the specified port," and address is the "local address that the listener binds to; * uses all interfaces" (rsyslog, imtcp) [2]. A real collector listens on the network. Ours listens on 127.0.0.1, because the three senders are made up and live on the same machine. For dynaFile, "for each message, the file name is generated based on the given template" (rsyslog, omfile) [3]. And contains "searches for the value anywhere inside the property value" (rsyslog, filters) [4], so any line whose message holds the words Failed password goes to the alerts file as well.

One caution about the file names. %HOSTNAME% is the name the sender wrote into its own line, so a sender can call itself anything. A real collector accepts lines only from known machines, for which imtcp has a setting that "restricts TCP syslog senders by source address or hostname" [2], and better still over TLS.

## Check It Before Trusting It

```
sudo rsyslogd -N1 2>&1 | tail -2; systemctl is-active rsyslog; ss -ltn | grep 10514
```

rsyslogd answered "version 8.2512.0, config validation run (level 1)," then "End of config validation run. Bye." The manual explains the switch, that you run rsyslogd "specifying -f <config-file> and -N level," and that level 1 "actually activates the code" (rsyslogd(8)) [5]. A typo caught here costs nothing, while a typo found after a restart means a collector that silently drops logs. systemctl said active, and ss showed a listener on 127.0.0.1:10514.

## Three Machines Send

Three made-up machines, web01, db01 and mail01, send their lines. A small script writes each line in the format of RFC 5424, the syslog standard, straight to the port.

```
s() { printf '<38>1 %s %s %s %s - - %s\n' "$(date -u +%FT%T.%3NZ)" "$1" "$2" "$3" "$4" > /dev/tcp/127.0.0.1/10514; sleep 1; }
s db01 sshd 3310 "Failed password for admin from 203.0.113.50 port 51140 ssh2"
```

The line opens with a priority in angle brackets, and the RFC builds it by "first multiplying the Facility number by 8 and then adding the numerical value of the Severity" (Gerhards 2009) [6]. 38 is facility 4, "security/authorization messages," times 8, plus severity 6, informational. Then come the version, 1, a time in UTC, the machine, the program and its process number. The attacker's address is 203.0.113.50. RFC 5737 sets the blocks 192.0.2.0/24, 198.51.100.0/24 and 203.0.113.0/24 aside "for use in documentation" (Arkko et al. 2010) [7], so nothing real is behind it.

The script sent six lines in all. web01 recorded a normal login by deploy from 198.51.100.7, and db01 its nightly backup job. Then the same address failed once on each machine, and on mail01 it got in.

## One File per Machine

```
sudo ls -l /var/log/remote/ | cut -c1-90
```

The folder held alerts.log at 306 bytes, db01.log at 180, mail01.log at 210 and web01.log at 206, all owned by syslog. One of them reads like this.

```
sudo cat /var/log/remote/db01.log | cut -c1-140
```

```
2026-12-22T12:13:38.263Z db01 CRON[3302] (root) CMD (/usr/local/bin/backup.sh)
2026-12-22T12:13:40.650Z db01 sshd[3310] Failed password for admin from 203.0.113.50 port 51140 ssh2
```

Each line keeps its time, its machine and its program. The times end in Z, which is UTC. The clock on the lab screen read 17:13, five hours ahead, so the lines can be compared with any other log once both are in UTC.

## The Alerts File

```
sudo cat /var/log/remote/alerts.log | cut -c1-140
```

```
2026-12-22T12:13:39.486Z web01 sshd[2207] Failed password for root from 203.0.113.50 port 51122 ssh2
2026-12-22T12:13:40.650Z db01 sshd[3310] Failed password for admin from 203.0.113.50 port 51140 ssh2
2026-12-22T12:13:41.845Z mail01 sshd[4401] Failed password for oracle from 203.0.113.50 port 51166 ssh2
```

Failed logins from all three machines, in one place, and nothing else.

## Following One Address

```
sudo grep -h 203.0.113.50 /var/log/remote/web01.log /var/log/remote/db01.log /var/log/remote/mail01.log | sort | cut -c1-140
```

The three failures came back, and a fourth line below them.

```
2026-12-22T12:13:43.051Z mail01 sshd[4402] Accepted password for oracle from 203.0.113.50 port 51170 ssh2
```

Sorting works because every line starts with a UTC time in the same format. One address failed on three machines within about two seconds, a different account each time, and then got in on the third. The administrator of mail01, reading only her own log, sees one failed password and then a success, which looks like a user who mistyped. Hence the point of collecting logs in one place. One machine shows a typo, while all of them together show an attack.

Then we cleaned up. ls could not find /var/log/remote, /etc/rsyslog.d held only 20-ufw.conf, 21-cloudinit.conf and 50-default.conf, ss counted no listener on 10514, rsyslog was active again, and sudo was locked.

## What a Real Deployment Adds

| Need | How |
|---|---|
| no one reads the logs in transit | TLS between each machine and the collector |
| nothing lost when the network drops | a queue on each sender |
| the same clock everywhere | NTP on every machine, as in lesson 4.8 |
| more rules, dashboards, search | a SIEM product built on the same idea |

The SIEM does not set any clocks. It can show times in one zone, as UTC did for us, but a machine whose clock is wrong sends wrong times, and only NTP on that machine fixes it.

## Exercises

Allow forty minutes, in a virtual machine.

1. Write a file in /etc/rsyslog.d that makes rsyslog listen on 127.0.0.1, port 10514, with one file per machine.
2. Check it with rsyslogd -N1, then restart rsyslog.
3. Send lines from three made-up machines, with an address from 203.0.113.0/24 failing on all of them.
4. Add a rule that copies those lines to an alerts file, and follow the address across the files.
5. Remove the file and the logs, restart rsyslog, and check that the port is closed.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why keep logs on a separate collector?
   <details><summary>Answer</summary>An intruder on one machine cannot erase them there, and they can be read together.</details>
2. One address failed once on each of three machines, then logged in. What shows it?
   <details><summary>Answer</summary>The logs of all three, together. Each machine alone shows almost nothing.</details>
3. What does rsyslogd -N1 do?
   <details><summary>Answer</summary>It checks the configuration without starting the service.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim asked for logs kept off the machine and for someone who watches them. Ten lines of rsyslog do both in miniature. Therefore start small, collect everything in one place, and let one rule watch it. In the next lesson we turn to identifying threats.

## References

1. Wazuh, "Getting started with Wazuh," Wazuh documentation, https://documentation.wazuh.com/current/getting-started/index.html. Accessed 22 December 2026.
2. rsyslog, "imtcp: TCP Syslog Input Module," rsyslog documentation, https://docs.rsyslog.com/doc/configuration/modules/imtcp.html. Accessed 22 December 2026.
3. rsyslog, "omfile: File Output Module," rsyslog documentation, https://docs.rsyslog.com/doc/configuration/modules/omfile.html. Accessed 22 December 2026.
4. rsyslog, "Filter Conditions," rsyslog documentation, https://docs.rsyslog.com/doc/configuration/filters.html. Accessed 22 December 2026.
5. rsyslog, "rsyslogd(8): reliable and extended syslogd," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/rsyslogd.8.html. Accessed 22 December 2026.
6. Gerhards 2009, "The Syslog Protocol," RFC 5424, IETF, March 2009, https://www.rfc-editor.org/rfc/rfc5424.txt. Accessed 22 December 2026.
7. Arkko et al. 2010, "IPv4 Address Blocks Reserved for Documentation," RFC 5737, IETF, January 2010, https://www.rfc-editor.org/rfc/rfc5737.txt. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
