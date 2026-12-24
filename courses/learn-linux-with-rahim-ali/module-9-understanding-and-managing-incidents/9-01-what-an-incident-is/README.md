# 9.1 What an incident is

*And what a good response saves*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Why this part exists

This is the part Rahim built the whole course for.

Responding when something has happened.

## What counts as an incident

He started with one idea.

The American standards body, NIST, puts it like this.

It also separates three words.

**Event, adverse event, incident**

| Word | Meaning | Example |
|---|---|---|
| event | anything that can be observed | a login attempt, an update |
| adverse event | an event with a bad result, whatever the cause | a power cut, an attack |
| incident | security put at risk, or a rule broken | a flood of connections from a botnet |

And that difference matters.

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

## Why manage incidents

Why manage incidents at all? He gave four reasons.

**Why manage incidents at all**

1. Because an incident is chaos, and chaos makes mistakes.
2. To limit the damage while it is still small.
3. To recover what was damaged.
4. To explain what happened, and improve so it does not repeat.

Preparation pays off.

And one habit starts every case.

## Your turn

Now look at your own week.

A short check. Does an incident always mean data was stolen?

No. It means something was put at risk. Which question decides who is called, and how fast?

How bad is it. Something was put at risk. Now, how bad, and how? Next, the order of work.

## Your turn

1. Write down three adverse events from your own week, at work or at home.
2. For each, decide: incident or not? Use the NIST words.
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

## Sources

- NIST SP 800-61 Rev. 3 (April 2025): event, adverse event, incident; abstract
- Rahim's incident response programme, session 1.1
