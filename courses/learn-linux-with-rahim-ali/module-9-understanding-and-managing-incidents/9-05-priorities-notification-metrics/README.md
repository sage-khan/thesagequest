# 9.5 Priorities, notification and metrics

*Which incident first, who must be told, what to count*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Which incident first

Some incidents come together, and the team is small.

Rahim was clear about this.

NIST rates three things.

**NIST: three things set the priority**

| Factor | The question |
|---|---|
| functional impact | what can people no longer do, now and if it spreads? |
| information impact | was data seen, taken, changed or deleted? |
| recoverability | how much time and help will recovery need? |

First, functional impact.

**Functional impact**

| Level | Meaning |
|---|---|
| none | every service still works for everyone |
| low | critical services work, but slower or harder |
| medium | a critical service is lost for some users |
| high | some critical services are lost for everyone |

Then, what happened to the information.

**Information impact**

| Level | Meaning |
|---|---|
| none | nothing seen, taken, changed or deleted |
| privacy breach | personal data was accessed or taken |
| proprietary breach | the organisation's own secrets were accessed or taken |
| integrity loss | important data was changed or deleted |

And how hard recovery will be.

**Recoverability**

| Level | Meaning |
|---|---|
| regular | predictable, with the people we have |
| supplemented | predictable, with extra people |
| extended | unpredictable; outside help needed |
| not recoverable | for example, data already published; investigate |

Rahim used three simpler classes.

**Rahim's three classes**

| Class | Examples from his class |
|---|---|
| high | an intrusion into the network; malware on more than a quarter of the machines; a lost unencrypted laptop with confidential data; phishing in the company's own name |
| moderate | a denial of service; misuse of a valid login; malware kept to one area; suspicious changes |
| low | a policy breach found in a log review; a lost laptop that was encrypted; software installed without permission; malware on one PC |

Look at the laptop in his list.

## Escalation and tracking

And when nobody answers the phone?

From the first call, the incident is tracked.

## Who must be told

Then comes notification.

**Who may need to be told**

1. The people named in the plan: management, legal, communications.
2. Anyone whose data was affected.
3. The regulator, where the law says so.
4. Partners whose data was in your hands.

In the European Union, the law sets a clock.

And sometimes the people themselves must hear it.

Wherever you work.

## What to count

Finally, numbers.

**What to count**

| Measure | What it tells |
|---|---|
| incidents, by kind | the work done, not its quality |
| time to discover | how good detection is |
| time to respond and contain | how good the team is |
| hours and cost | what to ask for in the budget |
| the lessons acted on | whether anything changed |

Read them with care.

And collect only what you will use.

## Your turn

Now rate an incident you know.

A short check. A laptop with encrypted confidential data is lost. Which class?

That one is low. Under GDPR, the regulator is told within how long?

Seventy two hours. Rank the work, tell the right people, count what you will use. Next, Part 10, investigating a phone, a laptop, a server.

## Your turn

1. Rate the print shop incident of lesson 8.6 on NIST's three scales.
2. Put it in one of Rahim's three classes, and say why.
3. Find the breach notification rule of your own country, and its deadline.

## Check yourself

1. A laptop with encrypted confidential data is lost. In his classes it is...

   - high
   - moderate
   - low
   - not an incident

   <details><summary>Answer</summary>low. Encryption keeps the data safe, so the class drops.</details>

2. Under GDPR, the regulator is told within...

   - 24 hours
   - 72 hours
   - one week
   - one month

   <details><summary>Answer</summary>72 hours. Article 33: 72 hours from becoming aware, where feasible.</details>

## Sources

- NIST SP 800-61 Rev. 2 (2012), sections 3.2.6 and 3.4.2
- Regulation (EU) 2016/679 (GDPR), Articles 33 and 34
- Rahim's incident response programme, session 1.2
