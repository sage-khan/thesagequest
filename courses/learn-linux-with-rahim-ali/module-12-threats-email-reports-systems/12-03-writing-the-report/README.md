# 12.3 Writing the report

*The work is only as good as what you can show*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Write it down

This lesson is about writing the report.

Rahim compared a response team to a fire brigade.

And he had one rule above the rest.

Every note answers the same questions.

**What every note records**

| Ask | Example |
|---|---|
| who | the analyst on call |
| when | started 09:40, ended 09:52, UTC; and say which zone |
| where | the server room, rack 3 |
| what | captured the memory of mail01 |
| why | the attacker's process might still be running |
| how | the steps of our playbook, and any step we skipped |

Notes live in different places.

**Where the notes live**

| Place | Good for |
|---|---|
| a ticketing system | small incidents: start, end, who reported it, what was done |
| a response platform | larger ones: evidence files attached, the whole team writing in one place |
| a bound notebook | the scene itself, when no computer should be touched |

And they come from different sources.

**What goes into a report**

| Source | Example |
|---|---|
| people | a user who opened an attachment |
| applications | their own logs |
| network and host devices | firewall and server logs, lesson 11.3 |
| forensic tools | hashes, listings, exported reports |

## Readers and reports

Think about who will read it.

**Who reads it**

| Reader | Wants |
|---|---|
| executives | what happened, what it costs, what to decide |
| IT staff | the cause and the fixes |
| legal | gaps, and whether the steps were followed |
| communications | what to tell customers |
| regulators | whether records were exposed, and how many |
| law enforcement | every detail, and copies of the evidence |

That is why there are three reports.

**Three reports**

| Report | Holds |
|---|---|
| executive summary | what happened, the root cause, recommendations |
| incident report | background, impact, and a timeline of every action |
| forensic report | the evidence, the analysis and the tools, in full detail |

The executive summary comes first.

The incident report carries a timeline.

**A timeline, from lesson 11.5**

| Time, UTC | Action | By |
|---|---|---|
| 09:12 | alert: one address failed to log in on three machines | analyst |
| 09:15 | found its successful login on mail01 | analyst |
| 09:21 | mail01's switch port shut down | network |
| 09:40 | memory of mail01 captured; hash recorded | analyst |
| 10:05 | disk image taken; hash recorded | analyst |

It does more than record.

## The forensic report

The forensic report is the most detailed.

**The forensic report**

| Part | Holds |
|---|---|
| the examiner | training, experience, court experience |
| tools | name and version of each program; make and serial of each device |
| evidence | each item, its hash, when, where and by whom; custody forms |
| analysis | each step, with date and time |
| conclusions | only what the evidence supports |
| definitions and exhibits | terms explained; long outputs as appendices |

The output of every tool needs care.

So do conclusions.

And sometimes more than one story fits.

Before it goes out, someone else checks it.

## Your turn

Now write one yourself.

A short check. Which time belongs in a timeline?

UTC, stated as UTC. Who should be able to reach your conclusion from the report?

Another analyst. The report is built from the notes you took along the way. Next, Windows for the investigator.

## Your turn

1. Take your notes from the lesson 11.5 exercise.
2. Write a one-page executive summary and a timeline in UTC.
3. List each piece of evidence with its hash, and give it to a classmate to check.

## Check yourself

1. Which time belongs in a timeline?

   - the analyst's local time
   - the server's clock, unstated
   - UTC, stated as UTC
   - any, if consistent

   <details><summary>Answer</summary>UTC, stated as UTC. One stated zone, so every source lines up.</details>

2. Who should be able to reach your conclusion from the report?

   - only you
   - another analyst
   - the executives
   - nobody

   <details><summary>Answer</summary>another analyst. That is the point of peer review.</details>

## Sources

- NIST SP 800-86, Guide to Integrating Forensic Techniques into Incident Response, section 3.4
- NIST SP 800-61 Rev. 3 (2025), Incident Response Recommendations and Considerations for Cybersecurity Risk Management
- Rahim's incident response programme, session 4.3
