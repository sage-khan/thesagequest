# 9.4 A breach through a supplier

*Target, 2013, step by step*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 9](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The case

Rahim liked to teach with real cases. This one comes from a public report.

> **Rahim taught incidents with real cases. This one is told by a US Senate committee report**  
> March 2014, built on press reports and expert analyses. The full forensic story was not public then, and the report says so.

What was taken.

**What was taken**

| What | How many | Made public |
|---|---|---|
| credit and debit card data | about 40 million cards | 19 December 2013 |
| names, addresses, phones, emails | up to 70 million customers | 10 January 2014 |

And how Target found out.

> **Target learned of the breach from outside, from the Department of Justice on 12 December**  
> As lesson 9.2 said, the first sign can be a call from someone else. Cards used between 27 November and 18 December were affected.

## The kill chain

The report reads the attack as a kill chain of seven steps.

**The kill chain: seven steps an attacker must complete**

| Step | In plain words |
|---|---|
| reconnaissance | learn about the target |
| weaponisation | pack malware into a file |
| delivery | send it: email, website, USB |
| exploitation | the file runs and opens a way in |
| installation | a back door stays behind |
| command and control | the attacker steers it from outside |
| actions on objectives | take what they came for |

Here is the point of it.

> **The attacker must finish every step. The defender only has to stop one**  
> The idea comes from a Lockheed Martin paper of 2011; the Senate report uses it to look for the missed chances.

## Step by step

It started with a supplier.

> **The way in was reportedly a small heating and refrigeration contractor**  
> It had remote access to Target's network for billing and projects. Phishing emails reportedly stole its login two months or more before the breach.

The report lists the chances to stop it.

**Where it could have been stopped, by the report**

| Step | What happened | A chance missed |
|---|---|---|
| delivery | phishing, then the stolen login | trained staff, a second factor |
| installation | from billing into card terminals | keep sensitive systems apart |
| exploitation | alerts at each install, none acted on | follow up every alert |
| the way out | data sent out by FTP for two weeks | allow only known destinations |

The hardest one to read.

> **The intrusion detection system sent alerts at each install. Nobody acted on them**  
> 30 November, 2 and 3 December, by the report. The automatic delete was switched off. The antivirus had also flagged the same server.

Why might that happen?

> **The report suggests one reason. If a system alarms all day, a real alarm looks like noise**  
> The alert was called simply malware.binary. Tuning alerts so that each one matters is part of the work.

And the timing was chosen.

> **The data left during shop hours, to hide among the busy traffic**  
> Between 10 in the morning and 6 in the evening, by the analysis the report cites. Lesson 6.5 made the point that knowing normal traffic is how you notice.

One more fact.

> **Target had passed a payment-card security assessment in September 2013**  
> Passing an audit shows the controls existed on the day. It does not show that anyone answered the alarm.

## On our machines

You have practised each of these lessons already.

**The same lessons on our Linux machines**

| Lesson of the case | What we did | Lesson |
|---|---|---|
| a supplier login is a door | keys, not passwords, and only where needed | 5.6 |
| keep sensitive systems apart | ufw: deny by default | 8.5 |
| watch what leaves | ss and tcpdump | 6.5 |
| an alert needs an owner | fail2ban, auditd, journal | 8.5 |
| know normal | a written profile | 9.3 |

The alarm rang. A response plan decides who answers it. Next, priorities, notification and metrics.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. List every outside company that can log in to your systems.
2. For each, ask what it can reach, whether it needs a second factor, and who reads its logins.
3. Pick one of the five missed chances and write how you would close it on Linux.

## Check yourself

1. In the kill chain, how many steps must the defender stop?

   - all seven
   - one
   - the first three
   - the last one

   <details><summary>Answer</summary>one. Breaking any one step stops the attack.</details>

2. What did the intrusion detection system do?

   - nothing
   - it raised alerts
   - it stopped the attack
   - it was not installed

   <details><summary>Answer</summary>it raised alerts. The alerts came; nobody followed them up.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- US Senate Commerce Committee, majority staff report: A 'Kill Chain' Analysis of the 2013 Target Data Breach (26 March 2014)
- Rahim's incident response programme, sessions 1.4 and 1.5

---

Previous: [9.3 Managing an incident](../../module-9-understanding-and-managing-incidents/9-03-managing-an-incident/) · Next: [9.5 Priorities, notification and metrics](../../module-9-understanding-and-managing-incidents/9-05-priorities-notification-metrics/)
