# 11.5 A small SIEM with rsyslog

*All the logs in one place, and one rule*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 11](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## What a SIEM is

This lesson builds a small SIEM. Here is what one does.

**What a SIEM does**

1. Collects logs from every machine, as they are written.
2. Keeps them on a machine the attacker has not reached.
3. Lines them up on one time scale.
4. Matches events across machines, and raises alerts.

The name says it.

> **SIEM stands for security information and event management**  
> In Rahim's decks, the security team runs it and the SOC analysts watch it. Products range from free and open source, such as Wazuh, to large commercial ones.

And the core is small.

> **The core of it fits in ten lines of rsyslog, which Ubuntu already has**  
> Lesson 4.8 showed rsyslog writing the local logs. Here it also receives them from other machines.

## Building it

Here is the whole configuration.

![Listen on TCP port 10514. In the lab only on this machine; a real collector listens on the network. One file per machine, named after it. And one rule copies every failed login to an alerts file.](images/siem-00-conf.png)

*Listen on TCP port 10514. In the lab only on this machine; a real collector listens on the network. One file per machine, named after it. And one rule copies every failed login to an alerts file.*

Check it, and start it.

![Check the configuration before trusting it. rsyslog is running, and listening.](images/siem-01-check.png)

*Check the configuration before trusting it. rsyslog is running, and listening.*

Now three machines send their logs.

> **Three machines, web01, db01 and mail01, now send their logs here**  
> Made up for the lab. The addresses in their lines come from blocks reserved for examples.

Each gets its own file.

![A file for each machine, and the alerts file.](images/siem-02-files.png)

*A file for each machine, and the alerts file.*

Here is one of them.

![Each line keeps its time, its machine and its program.](images/siem-03-host.png)

*Each line keeps its time, its machine and its program.*

And here is the alerts file.

![Failed logins from all three machines, in one place.](images/siem-04-alerts.png)

*Failed logins from all three machines, in one place.*

Now follow one address.

![One address failed on three machines. Then got in on the third. On one machine alone, that looks like a user who mistyped.](images/siem-05-corr.png)

*One address failed on three machines. Then got in on the third. On one machine alone, that looks like a user who mistyped.*

That is the whole point.

> **One machine shows a mistyped password. All of them together show an attack**  
> That is the reason to collect logs in one place.

Then we clean up.

![The rule and the files removed, rsyslog back to normal, and sudo locked.](images/siem-06-clean.png)

*The rule and the files removed, rsyslog back to normal, and sudo locked.*

A real deployment adds a few things.

**What a real deployment adds**

| Need | How |
|---|---|
| no one reads it in transit | TLS between machines and collector |
| nothing lost when the network drops | a queue on each sender |
| the same clock everywhere | NTP on every machine, lesson 4.8 |
| more rules, dashboards | a SIEM product built on the same idea |

Collect everything in one place, and let one rule watch it. Next, identifying threats.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make rsyslog listen on a local port, with one file per machine.
2. Send lines from three made-up machines, one address failing on all of them.
3. Write a rule that copies those lines to an alerts file.

## Files for this lesson

The [files](files/) folder holds [`30-lab-siem.conf`](files/30-lab-siem.conf) and [`send.sh`](files/send.sh). Its README says how to use them.

## Check yourself

1. Why keep logs on a separate collector?

   - to save disk on the server
   - an intruder on one machine cannot erase them there
   - rsyslog needs it
   - it is faster

   <details><summary>Answer</summary>an intruder on one machine cannot erase them there. And they can be read together.</details>

2. One address failed once on each of three machines, then logged in. What shows it?

   - one machine's log
   - the logs of all three, together
   - the firewall only
   - nothing

   <details><summary>Answer</summary>the logs of all three, together. Correlation across machines.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Networks and logs as evidence](../reading/networks-and-logs-as-evidence.md) (reading)

## Sources

- rsyslog documentation: imtcp, omfile, filters; rsyslogd manual
- RFC 5424 (syslog) and RFC 5737 (addresses for examples)
- Wazuh documentation, overview
- Rahim's incident response programme, sessions 1.2, 3.4 and 4.1

---

Previous: [11.4 Windows event logs, read on Linux](../../module-11-networks-and-logs/11-04-windows-event-logs/) · Next: [12.1 Identifying threats](../../module-12-threats-email-reports-systems/12-01-identifying-threats/)
