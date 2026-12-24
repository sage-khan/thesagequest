# 8.3 Finding faults in a calm order

*Symptom, guess, test, fix, and write it down*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Like a doctor

When something breaks, the hardest part is staying calm.

Rahim compared it to medicine.

And he kept coming back to one habit.

Put together, that gives an order to follow.

**A calm order**

1. What exactly fails, and since when?
2. Is the service running? Read its status.
3. Read its own log lines.
4. Check the usual suspects: disk, memory, network, rights, ports.
5. Change one thing, then test again.
6. Write down each step with the time.

## A service that will not start

In the lab, a small web service will not start. First, what failed?

![One unit has failed.](images/fault-01-failed.png)

*One unit has failed.*

Its status gives a reason.

![Its status: failed, with an exit reason.](images/fault-02-status.png)

*Its status: failed, with an exit reason.*

And its own log lines say it plainly.

![Its log names the cause: the folder is missing.](images/fault-03-journal.png)

*Its log names the cause: the folder is missing.*

We create the folder and restart. It fails again.

![Fixed one cause, and it fails again: the port is taken.](images/fault-04-second.png)

*Fixed one cause, and it fails again: the port is taken.*

Who has the port?

![ss -p names the program holding port 8000. A test server someone left running.](images/fault-05-ss.png)

*ss -p names the program holding port 8000. A test server someone left running.*

A leftover from earlier testing. Stop it, restart the service, and test.

![Active, and the page loads.](images/fault-06-fixed.png)

*Active, and the page loads.*

And the notes, written as we went.

![Every step written down, in UTC.](images/fault-07-notes.png)

*Every step written down, in UTC.*

## Fault or incident

There were two causes, one behind the other.

Now a harder question.

And how serious is it?

**How bad is it?**

| Impact | What users notice |
|---|---|
| none | nothing |
| low | everything works, just slower |
| medium | a critical service fails for some users |
| high | a critical service fails for everyone |

Rahim also told his class about a sudo bug.

Which adds one more question to every check.

In our lab, we removed it all again.

![Service, folder and notes gone, sudo locked.](images/fault-08-clean.png)

*Service, folder and notes gone, sudo locked.*

## Your turn

Now break and fix a service of your own.

A short check. A service fails. What do you read first?

Its status and its own log lines. Which command names the program holding a port?

ss with the p option. Read the error, change one thing, test, and write it down. Next, building a small cluster.

## Your turn

1. Write a service with a missing working folder, start it, and find the cause from its log.
2. Then take its port with another program, and find who holds it with ss -p.
3. Keep notes with UTC times, and sort the problem as fault or incident.

## Check yourself

1. A service fails. What do you read first?

   - a forum post
   - its status and its own log lines
   - the kernel source
   - the firewall rules

   <details><summary>Answer</summary>its status and its own log lines. systemctl status and journalctl -u usually name the cause.</details>

2. Which command names the program holding a port?

   - ls -p
   - ss -ltnp
   - df -h
   - free -h

   <details><summary>Answer</summary>ss -ltnp. ss -p shows the process for each socket.</details>

## Sources

- systemctl, systemd.service, journalctl and ss manual pages, Ubuntu 26.04
- Qualys, 26 January 2021: CVE-2021-3156 heap-based overflow in sudo; sudo.ws advisory; NVD
- NIST SP 800-61 Rev. 2 (2012), Table 3-2; NIST SP 800-61 Rev. 3 (2025)
