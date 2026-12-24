# 9.3 Managing an incident

*Normal first, then triage, a trail and the signs*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Normal first

Managing an incident starts long before the incident.

Rahim put it simply.

So four things must be in place.

**What must be in place before anything happens**

1. A profile of each system: what runs, how busy it usually is.
2. A baseline of the network: who talks to whom, how much, when.
3. A rule for how long logs are kept.
4. Clocks kept in step on every machine.

A profile can be as plain as what top shows on a normal day.

![Lesson 4.6: load and uptime. Write down what a normal day looks like. And which processes are usually at the top.](images/proc-02-top.png)

*Lesson 4.6: load and uptime. Write down what a normal day looks like. And which processes are usually at the top.*

NIST adds one more.

Then the logs, and how long they are kept.

![Logins and sudo go to auth.log. Nearly everything else to syslog.](images/svc-12-varlog.png)

*Logins and sudo go to auth.log. Nearly everything else to syslog.*

![Lesson 4.8: logrotate decides how long each log lives. That is the retention rule, written down.](images/time-11-lrd.png)

*Lesson 4.8: logrotate decides how long each log lives. That is the retention rule, written down.*

Why keep them so long?

And the clocks.

![Kept in step over the network.](images/time-01-tdc.png)

*Kept in step over the network.*

## Triage and the trail

Now a report comes in.

And one more question at the start.

From then on, every step goes into a trail.

**The audit trail of the response**

1. What step was taken, and when.
2. Who did it.
3. How long it should take.
4. What it was expected to show.

But collect with care.

## Seeing the signs

Tools help detect an attack.

People help more than you would think.

And whatever you collect follows the rules.

NIST names two kinds of sign.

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

And then looking wider.

## After the incident

When it is over, the team asks these questions.

**Lessons learned: the questions**

1. Exactly what happened, and when?
2. Who noticed first: a person, or a system?
3. Was the priority right? Were the first steps right?
4. What did we need to know sooner?
5. Did anything we did slow the recovery?
6. What would stop it happening again?

And keeps what it collected.

## Your turn

Now write down what normal looks like on your machine.

A short check. A user reports a slow laptop, nothing else. What comes first?

Plain troubleshooting. A new account nobody created is a precursor, or an indicator?

An indicator. Normal first, then the signs, then the trail they leave. Next, a breach that came through a supplier.

## Your turn

1. Write the normal profile of your lab machine: uptime, load, top processes, listening ports.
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

## Sources

- NIST SP 800-61 Rev. 2 (2012), sections 3.2.2, 3.2.4, 3.4.1
- NIST glossary: intrusion detection system; indicators of compromise
- Rahim's incident response programme, session 1.3
