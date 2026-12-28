# 11.5 A small SIEM with rsyslog

*All the logs in one place, and one rule*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## What a SIEM is

This lesson builds a small SIEM.

Here is what one does.

**What a SIEM does**

1. Collects logs from every machine, as they are written.
2. Keeps them on a machine the attacker has not reached.
3. Lines them up on one time scale.
4. Matches events across machines, and raises alerts.

The name says it.

And the core is small.

## Building it

Here is the whole configuration.

![Listen on TCP port 10514. In the lab only on this machine; a real collector listens on the network. One file per machine, named after it. And one rule: copy every failed login to an alerts file.](images/siem-00-conf.png)

*Listen on TCP port 10514. In the lab only on this machine; a real collector listens on the network. One file per machine, named after it. And one rule: copy every failed login to an alerts file.*

Check it, and start it.

![Check the configuration before trusting it. rsyslog is running, and listening.](images/siem-01-check.png)

*Check the configuration before trusting it. rsyslog is running, and listening.*

Now three machines send their logs.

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

## Your turn

Now build one yourself.

A short check. Why keep logs on a separate collector?

An intruder on one machine cannot erase them there. One address failed once on each of three machines, then logged in. What shows it?

The logs of all three, together. Collect everything in one place, and let one rule watch it. Next, identifying threats.

## Your turn

1. Make rsyslog listen on a local port, with one file per machine.
2. Send lines from three made-up machines, one address failing on all of them.
3. Write a rule that copies those lines to an alerts file.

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

## Sources

- rsyslog documentation: imtcp, omfile, filters; rsyslogd manual
- RFC 5424 (syslog) and RFC 5737 (addresses for examples)
- Wazuh documentation, overview
- Rahim's incident response programme, sessions 1.2, 3.4 and 4.1
