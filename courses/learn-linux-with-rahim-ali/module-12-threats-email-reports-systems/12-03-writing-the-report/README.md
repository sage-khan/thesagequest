# 12.3 Writing the report

*The work is only as good as what you can show*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 12](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Write it down

This lesson is about writing the report. Rahim compared a response team to a fire brigade.

> **Like a fire brigade, a response team trains before, takes notes during and finds the cause after**  
> Rahim's comparison. The cause found afterwards is what IT uses to close the gap.

And he had one rule above the rest.

> **If you didn't write it down, it didn't happen**  
> Rahim's words. Write as you go, not from memory at the end.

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

> **The executive summary is one page, written last and read first**  
> Where notice to a regulator is required, Rahim had the report say whether it was needed, and how many records were exposed.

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

> **The timeline also shows how long each step took**  
> Nine minutes from alert to isolation. That is a number the next drill can try to beat.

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

> **Save each tool's output to a file, hash it, and quote only the line that matters**  
> The full output goes in an appendix, and the report says where it is.

So do conclusions.

> **A hash that matches known malware is a conclusion. Who ran it is a separate question**  
> Rahim warned against conclusions the evidence does not carry.

And sometimes more than one story fits.

> **When two explanations fit, test both, and report both**  
> NIST SP 800-86 asks for alternative explanations to be considered, and each one proven or ruled out.

Before it goes out, someone else checks it.

> **Another analyst should reach your conclusion from your report alone**  
> Rahim's peer review. In court, someone as qualified as you, or more, will read it looking for gaps.

The report is built from the notes you took along the way. Next, Windows for the investigator.

## Your turn

Do these in your practice machine, not on a computer you depend on.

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

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Threats, email and the written report](../reading/threats-email-and-reports.md) (reading)

## Sources

- NIST SP 800-86, Guide to Integrating Forensic Techniques into Incident Response, section 3.4
- NIST SP 800-61 Rev. 3 (2025), Incident Response Recommendations and Considerations for Cybersecurity Risk Management
- Rahim's incident response programme, session 4.3

---

Previous: [12.2 Email as evidence](../../module-12-threats-email-reports-systems/12-02-email-as-evidence/) · Next: [12.4 Windows for the investigator](../../module-12-threats-email-reports-systems/12-04-windows-for-the-investigator/)
