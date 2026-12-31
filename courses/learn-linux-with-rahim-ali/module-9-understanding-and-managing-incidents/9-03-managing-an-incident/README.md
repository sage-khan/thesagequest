# 9.3 Managing an incident

*Normal first, then triage, a trail and the signs*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 9](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Normal first

Managing an incident starts long before the incident. Rahim put it simply.

> **You can only see what is abnormal if you know what is normal**  
> A user says the server is slow. Slow compared with what? Without a record of its usual speed, nobody can say.

So four things must be in place.

**What must be in place before anything happens**

1. A profile of each system, showing what runs and how busy it usually is.
2. A baseline of the network, i.e. who talks to whom, how much and when.
3. A rule for how long logs are kept.
4. Clocks kept in step on every machine.

A profile can be as plain as what top shows on a normal day.

![Lesson 4.6 showed load and uptime. Write down what a normal day looks like. And which processes are usually at the top.](images/proc-02-top.png)

*Lesson 4.6 showed load and uptime. Write down what a normal day looks like. And which processes are usually at the top.*

NIST adds one more.

> **NIST adds checksums of the important files, taken while they are known to be good**  
> Lesson 0.2 checked a download with sha256sum. A changed sum later is a sign worth following.

Then the logs, and how long they are kept.

![Logins and sudo go to auth.log. Nearly everything else to syslog.](images/svc-12-varlog.png)

*Logins and sudo go to auth.log. Nearly everything else to syslog.*

![As lesson 4.8 showed, logrotate decides how long each log lives. That is the retention rule, written down.](images/time-11-lrd.png)

*As lesson 4.8 showed, logrotate decides how long each log lives. That is the retention rule, written down.*

Why keep them so long?

> **Many incidents are found weeks or months later. The logs must still be there**  
> NIST SP 800-61 notes that older entries may show the first probing, or an earlier attack of the same kind.

And the clocks.

![Kept in step over the network.](images/time-01-tdc.png)

*Kept in step over the network.*

> **Three logs that say 00:07:01 tell one story. Logs that say 00:07, 00:10 and 11:07 tell three**  
> NIST's own example of why every clock follows the same time source.

## Triage and the trail

Now a report comes in.

> **A slow computer is a support case until there is a sign of more**  
> Rahim's point was to start with plain troubleshooting, as in lesson 8.3. Sending a security responder to every slow machine wastes the team.

And one more question at the start.

> **Ask how often it happens. If it is not happening now, set things up to catch it next time**  
> A longer journal, a capture ready to start, a note of when the user saw it.

From then on, every step goes into a trail.

**The audit trail of the response**

1. What step was taken, and when.
2. Who did it.
3. How long it should take.
4. What it was expected to show.

But collect with care.

> **More data is not a better investigation**  
> Too much of it buries the cause. Collect what answers the two questions, how bad and how.

## Seeing the signs

Tools help detect an attack.

> **An intrusion detection system watches events and warns of attempts to get in**  
> His slide wrote incident detection system. The standard name, in NIST's glossary, is intrusion detection system.

People help more than you would think.

> **The best sensor is often a person who says "this looks wrong"**  
> Rahim asked for users who are trained to notice and to report, not only for better tools.

And whatever you collect follows the rules.

> **Collect only what the policy allows, and keep it so that it can be proven unchanged**  
> If it may go to court, its integrity has to be shown. Hashes, lesson 10.3, do that.

NIST names two kinds of sign.

> **A precursor says an attack may come. An indicator says one may have happened**  
> NIST SP 800-61. A port scan is a precursor. A new account nobody made is an indicator.

You have already met many of them.

**Small signs, and where you have seen them**

| Sign | Where on Linux | Lesson |
|---|---|---|
| many failed logins | auth.log, fail2ban | 8.5 |
| an account nobody made | the accounts audit key | 8.5 |
| a connection nobody started | ss | 6.5 |
| a new service or timer | systemctl, list-timers | 4.7, 5.4 |
| a changed file | a checksum that no longer matches | 0.2 |

The skill is putting them together.

> **One sign proves little. Several, lined up in time, prove an attack**  
> NIST calls it event correlation. The firewall has the address, the application has the user name, and the host shows whether it worked.

And then looking wider.

> **Once you know one sign of the attack, look for it on every other machine**  
> The same file name, hash or address. Lesson 8.2 ran one command on many machines at once.

## After the incident

When it is over, the team asks these questions.

**Lessons learned: the questions**

1. Exactly what happened, and when?
2. Who noticed first, a person or a system?
3. Was the priority right? Were the first steps right?
4. What did we need to know sooner?
5. Did anything we did slow the recovery?
6. What would stop it happening again?

And keeps what it collected.

> **Everything collected is kept as the retention rule says, unless the case needs it longer**  
> A legal case can require evidence to be kept beyond the usual time.

Normal first, then the signs, then the trail they leave. Next, a breach that came through a supplier.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write the normal profile of your lab machine, with uptime, load, top processes and listening ports.
2. Find how long your system keeps auth.log, and where that is set.
3. Check that the clock is in step, and write the command you used.

## Check yourself

1. A user reports a slow laptop, nothing else. What comes first?

   - call the security team
   - plain troubleshooting
   - image the disk
   - report it to the police

   <details><summary>Answer</summary>plain troubleshooting. Until there is a sign of more, it is a support case.</details>

2. A new account nobody created is...

   - a precursor
   - an indicator
   - a baseline
   - a playbook

   <details><summary>Answer</summary>an indicator. A sign that something may already have happened.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Incident response, from the plan to the lessons learned](../reading/from-plan-to-lessons-learned.md) (reading)

## Sources

- NIST SP 800-61 Rev. 2 (2012), sections 3.2.2, 3.2.4, 3.4.1
- NIST glossary: intrusion detection system; indicators of compromise
- Rahim's incident response programme, session 1.3

---

Previous: [9.2 The order of work](../../module-9-understanding-and-managing-incidents/9-02-the-order-of-work/) · Next: [9.4 A breach through a supplier](../../module-9-understanding-and-managing-incidents/9-04-a-breach-through-a-supplier/)
