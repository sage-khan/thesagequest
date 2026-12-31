# 9.5 Priorities, notification and metrics

*Which incident first, who must be told, what to count*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 9](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Which incident first

Some incidents come together, and the team is small. Rahim was clear about this.

> **Not all incidents are equal. Treat them all alike and the team burns out**  
> Rahim's warning, and NIST agrees that it is never first come, first served.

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

> **The same lost laptop is high or low. Encryption decides which**  
> His list puts an unencrypted laptop with confidential data in the top class, and an encrypted one in the bottom.

## Escalation and tracking

And when nobody answers the phone?

> **If nobody answers, call again. After about 15 minutes, go one level up**  
> NIST's example of an escalation rule. Phones fail and people get ill; the plan says what happens then.

From the first call, the incident is tracked.

> **Every incident gets its own number, and every action goes under it**  
> For Rahim, who did what and when is recorded from the first minute. The trail of lesson 9.3 hangs on that number.

## Who must be told

Then comes notification.

**Who may need to be told**

1. The people named in the plan, such as management, legal and communications.
2. Anyone whose data was affected.
3. The regulator, where the law says so.
4. Partners whose data was in your hands.

In the European Union, the law sets a clock.

> **In the EU you tell the regulator without undue delay, and where feasible within 72 hours**  
> GDPR Article 33, unless the breach is unlikely to put people at risk. If late, the notice must give the reasons.

And sometimes the people themselves must hear it.

> **If the risk to people is high, they must be told too, in clear and plain language**  
> GDPR Article 34. A supplier that holds the data must tell its customer without undue delay.

Wherever you work.

> **Every country has its own rules and deadlines. Find yours before an incident, not during it**  
> Put them in the plan, with the address and the form to use.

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

> **Fewer incidents can mean better defences, not a lazier team**  
> NIST advises reading the count together with the other measures.

And collect only what you will use.

> **Count what you will act on. A chart of port scans up eight per cent helps nobody**  
> NIST's own example. The question is always what the number means for the business.

Rank the work, tell the right people, count what you will use. Next, Part 10, investigating a phone, a laptop, a server.

## Your turn

Do these in your practice machine, not on a computer you depend on.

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

   <details><summary>Answer</summary>72 hours. Article 33 gives 72 hours from becoming aware, where feasible.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- NIST SP 800-61 Rev. 2 (2012), sections 3.2.6 and 3.4.2
- Regulation (EU) 2016/679 (GDPR), Articles 33 and 34
- Rahim's incident response programme, session 1.2

---

Previous: [9.4 A breach through a supplier](../../module-9-understanding-and-managing-incidents/9-04-a-breach-through-a-supplier/) · Next: [10.1 Where to start](../../module-10-conducting-investigations/10-01-where-to-start/)
