# 11.3 Logs on Linux

*Who logged in, what ran, what changed*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 11](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Logs as evidence

This lesson is about logs on Linux. The work starts before any incident.

> **Decide what to log, and for how long, before anything happens**  
> Rahim held that the incident team should help write the logging policy, because they know which logs answer which questions.

Rahim listed what makes logs hold up later.

**Logs that hold up later**

| Point | Why |
|---|---|
| logging is normal business | written in the policy, not started to watch one person |
| written at the time | automatic logs are made as things happen |
| consistent and complete | the same everywhere, not here and there |
| a named custodian | someone who can explain how the logs are made |
| failures written down | a gap with a reason is better than an unexplained gap |

And one warning.

> **Logs on a broken-into machine may have been changed. Copy them off early, and hash the copies**  
> Keep a chain of custody for each copy, as for any evidence. Lesson 10.2. Sending logs to another machine as they are written is better still, as lesson 11.5 shows.

Here is where to look on Ubuntu.

**Where to look on Ubuntu**

| Question | Where |
|---|---|
| who logged in, who failed | /var/log/auth.log, and last (package wtmpdb) |
| what ran with sudo | auth.log: each sudo line names the command |
| what services did | journalctl -u name |
| what changed | find, with a marker file or a time |

## Our own tracks

Now we make some tracks to find.

> **On the lab machine we break in a little ourselves, then look for our own tracks**  
> Wrong sudo passwords, a new user, a scheduled job, and a new service that starts at boot.

First, the failed attempts.

![Our wrong sudo password, logged to the microsecond, with the time zone.](images/logs-00-fail.png)

*Our wrong sudo password, logged to the microsecond, with the time zone.*

Then every sudo command.

![Every sudo command, with who ran it, from which folder, and the full command.](images/logs-01-sudo.png)

*Every sudo command, with who ran it, from which folder, and the full command.*

The new user.

![A new user and its group, with its home folder.](images/logs-02-user.png)

*A new user and its group, with its home folder.*

The scheduled job.

![A job that runs every five minutes.](images/logs-03-cron.png)

*A job that runs every five minutes.*

The new service.

![A service set to start at boot. And the sudo line that enabled it, with the time.](images/logs-04-svc.png)

*A service set to start at boot. And the sudo line that enabled it, with the time.*

And everything that changed.

![Every file changed since our marker points to the user, the job and the service.](images/logs-05-changed.png)

*Every file changed since our marker points to the user, the job and the service.*

Remember these three.

> **A new user, a scheduled job and a service are three easy ways back in**  
> Check all three on every machine you investigate. Lessons 4.7 and 5.4.

Who logged in? On this Ubuntu, the old tool for that is not even installed, so auth.log is where the sign-ins are.

![last is not installed on this Ubuntu. The package wtmpdb provides it.](images/logs-06-last.png)

*last is not installed on this Ubuntu. The package wtmpdb provides it.*

Then copy the logs off.

![The logs copied off, with their hashes. And the time of the copy, for the notes.](images/logs-07-copy.png)

*The logs copied off, with their hashes. And the time of the copy, for the notes.*

And clean up.

![User, job and service removed, and sudo locked.](images/logs-08-clean.png)

*User, job and service removed, and sudo locked.*

Mark the time, follow the tracks, copy the logs off. Next, Windows event logs, read on Linux.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Touch a marker file, then add a user, a cron job and a service.
2. Find each one in auth.log, the journal, and with find -newer.
3. Copy the logs to a folder, hash them, and note the time.

## Check yourself

1. Where does Ubuntu record each command run with sudo?

   - /etc/sudoers
   - /var/log/auth.log
   - ~/.bashrc
   - /tmp

   <details><summary>Answer</summary>/var/log/auth.log. One line per command, with who and from where.</details>

2. Why copy logs off a broken-into machine early?

   - to save space
   - the intruder may change or delete them
   - they are encrypted
   - to speed it up

   <details><summary>Answer</summary>the intruder may change or delete them. Copy, hash, and keep the chain of custody.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Networks and logs as evidence](../reading/networks-and-logs-as-evidence.md) (reading)

## Sources

- journalctl, sudo, useradd and find manual pages
- Rahim's incident response programme, session 3.4

---

Previous: [11.2 Network traces of an incident](../../module-11-networks-and-logs/11-02-network-traces/) · Next: [11.4 Windows event logs, read on Linux](../../module-11-networks-and-logs/11-04-windows-event-logs/)
