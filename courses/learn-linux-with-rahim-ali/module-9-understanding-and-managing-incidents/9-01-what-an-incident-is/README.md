# 9.1 What an incident is

*And what a good response saves*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 9](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why this part exists

This is the part Rahim built the whole course for. Responding when something has happened.

> **Rahim built the Linux course for this part, the response when something has happened**  
> Everything from Parts 1 to 8 comes back here, as the tools of an investigation.

## What counts as an incident

He started with one idea.

> **An incident does not mean data was lost. It means something was threatened**  
> Rahim's starting point. Waiting until the damage is certain is waiting too long.

The American standards body, NIST, puts it like this.

> **NIST calls it an occurrence that actually or imminently puts at risk the confidentiality, integrity or availability of information**  
> Or one that breaks the law, a security policy or the rules of acceptable use. NIST SP 800-61 Revision 3, April 2025.

It also separates three words.

**Event, adverse event, incident**

| Word | Meaning | Example |
|---|---|---|
| event | anything that can be observed | a login attempt, an update |
| adverse event | an event with a bad result, whatever the cause | a power cut, an attack |
| incident | security put at risk, or a rule broken | a flood of connections from a botnet |

And that difference matters.

> **Most adverse events are not incidents. Deciding which ones are takes analysis**  
> That analysis is what the rest of this part teaches.

## Seven kinds

His class listed seven kinds. Each leaves traces you have already learned to read.

**Seven kinds from his class, and where Linux shows them**

| Kind | A trace on Linux | Lesson |
|---|---|---|
| phishing | a mail and what its link fetched | 12.2 |
| ransomware | many files changed in minutes | 3.9 |
| denial of service | a flood of connections | 6.5 |
| misconfiguration | a door left open | 8.5 |
| SQL injection | odd requests in the web log | 7.4 |
| remote access tool | a connection nobody started | 6.5 |
| backdoor | a new service, job or key | 4.7, 5.4, 5.6 |

And in every one of them, two questions come first.

> **Every incident raises two questions. How bad is it, and how did it happen?**  
> The first decides who is called and how fast. The second decides whether you look at the computer, the network or the devices around them.

## Why manage incidents

Why manage incidents at all? He gave four reasons.

**Why manage incidents at all**

1. Because an incident is chaos, and chaos makes mistakes.
2. To limit the damage while it is still small.
3. To recover what was damaged.
4. To explain what happened, and improve so it does not repeat.

Preparation pays off.

> **A prepared response means fewer incidents, smaller ones, and faster recovery**  
> That is the aim NIST gives its guide, namely to prepare, reduce the number and impact, and detect, respond and recover better.

And one habit starts every case.

> **The first thing you do in any incident is start your notes, with the time in UTC**  
> Lessons 1.1 and 2.9 showed how. Notes made at the time are worth more than memory made later.

Something was put at risk. Now, how bad, and how? Next, the order of work.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write down three adverse events from your own week, at work or at home.
2. For each, decide whether it is an incident or not. Use the NIST words.
3. For one that is, answer his two questions in two lines each.

## Check yourself

1. Does an incident always mean data was stolen?

   - yes
   - no, it means something was put at risk
   - only on servers
   - only if the police are called

   <details><summary>Answer</summary>no, it means something was put at risk. Actual or imminent risk is enough.</details>

2. Which question decides who is called, and how fast?

   - who did it
   - how bad is it
   - which tool to use
   - when it started

   <details><summary>Answer</summary>how bad is it. The size of the incident sets the response.</details>

## Read and practise more

- Before you begin this lesson, [Self-check before the incident response modules](../self-check.md)
- [The article for this lesson](article.md), with exercises
- [Incident response, from the plan to the lessons learned](../reading/from-plan-to-lessons-learned.md) (reading)

## Sources

- NIST SP 800-61 Rev. 3 (April 2025): event, adverse event, incident; abstract
- Rahim's incident response programme, session 1.1

---

Previous: [8.6 The final project](../../module-8-containers-automation-cluster/8-06-the-final-project/) · Next: [9.2 The order of work](../../module-9-understanding-and-managing-incidents/9-02-the-order-of-work/)
