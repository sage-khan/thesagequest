# 8.3 Finding faults in a calm order

*Symptom, guess, test, fix, and write it down*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Like a doctor

When something breaks, the hardest part is staying calm. Rahim compared it to medicine.

> **Rahim's way was to troubleshoot like a doctor. Symptoms first, then a guess you can test**  
> Ask what the patient feels, make the best guess, test it, and check. A guess you cannot test is not a step forward.

And he kept coming back to one habit.

> **The answer is usually written on the screen. Read the whole error**  
> His own words in class were that whatever your problem is, it is written right there.

Put together, that gives an order to follow.

**A calm order**

1. What exactly fails, and since when?
2. Is the service running? Read its status.
3. Read its own log lines.
4. Check the usual suspects, i.e. disk, memory, network, rights and ports.
5. Change one thing, then test again.
6. Write down each step with the time.

## A service that will not start

In the lab, a small web service will not start. First, what failed?

![One unit has failed.](images/fault-01-failed.png)

*One unit has failed.*

Its status gives a reason.

![Its status says failed, with an exit reason.](images/fault-02-status.png)

*Its status says failed, with an exit reason.*

And its own log lines say it plainly.

![Its log names the cause, a missing folder.](images/fault-03-journal.png)

*Its log names the cause, a missing folder.*

We create the folder and restart. It fails again.

![Fixed one cause, and it fails again because the port is taken.](images/fault-04-second.png)

*Fixed one cause, and it fails again because the port is taken.*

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

> **The cause was a chain, first a missing folder, then a forgotten test server**  
> Stopping at the first cause would have left the second one waiting. After a fix, test again.

Now a harder question.

> **Fault or incident? Ask whether someone made it happen on purpose**  
> A forgotten test server is a fault. The same open port opened by a stranger is an incident, and the notes become evidence.

And how serious is it?

**How bad is it?**

| Impact | What users notice |
|---|---|
| none | nothing |
| low | everything works, just slower |
| medium | a critical service fails for some users |
| high | a critical service fails for everyone |

Rahim also told his class about a sudo bug.

> **His class heard of a sudo bug from about a year before. It was in sudo, not the kernel**  
> CVE-2021-3156, published 26 January 2021, let any local user become root. Fixed in sudo 1.9.5p2 and 1.8.32, released together that day.

Which adds one more question to every check.

> **So every check also asks whether the system is up to date**  
> apt list --upgradable shows what is waiting. Lesson 3.1 covers updates.

In our lab, we removed it all again.

![Service, folder and notes gone, sudo locked.](images/fault-08-clean.png)

*Service, folder and notes gone, sudo locked.*

Read the error, change one thing, test, and write it down. Next, building a small cluster.

## Your turn

Do these in your practice machine, not on a computer you depend on.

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

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- systemctl, systemd.service, journalctl and ss manual pages, Ubuntu 26.04
- Qualys, 26 January 2021: CVE-2021-3156 heap-based overflow in sudo; sudo.ws advisory; NVD
- NIST SP 800-61 Rev. 2 (2012), Table 3-2; NIST SP 800-61 Rev. 3 (2025)

---

Previous: [8.2 Automation with Ansible](../../module-8-containers-automation-cluster/8-02-automation-with-ansible/) · Next: [8.4 Building a small cluster](../../module-8-containers-automation-cluster/8-04-building-a-small-cluster/)
