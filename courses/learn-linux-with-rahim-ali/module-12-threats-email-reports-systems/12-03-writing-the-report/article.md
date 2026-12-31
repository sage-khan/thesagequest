# If You Didn't Write It Down

*An article to go with lesson 12.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim compared an incident response team to a fire brigade. It trains before the fire, takes notes during it and finds the cause afterwards, and that cause is what IT uses to close the gap. His session on incident reports had one rule above all the others. If you didn't write it down, it didn't happen. This lesson has no lab pictures. It is about the notes you took in the earlier labs, and what becomes of them.

## Six Questions for Every Note

Write as you go, never from memory at the end. Every note answers the same six questions.

| Ask | Example |
|---|---|
| who | the analyst on call |
| when | started 09:40, ended 09:52, UTC, and say which zone |
| where | the server room, rack 3 |
| what | captured the memory of mail01 |
| why | the attacker's process might still be running |
| how | the steps of our playbook, and any step we skipped |

The last row is the one people leave out. A step you skipped, with the reason, protects the report later. A step that silently went missing invites the question of what else went missing.

## Where the Notes Live, and Where They Come From

| Place | Good for |
|---|---|
| a ticketing system | small incidents, with start, end, who reported it and what was done |
| a response platform | larger ones, with evidence files attached and the whole team writing in one place |
| a bound notebook | the scene itself, when no computer there should be touched |

The material comes from people (the user who opened the attachment), from applications and their own logs, from network and host devices such as the firewall and server logs of lesson 11.3, and from forensic tools, as hashes, listings and exported reports.

## Who Reads It

| Reader | Wants |
|---|---|
| executives | what happened, what it costs, what to decide |
| IT staff | the cause and the fixes |
| legal | gaps, and whether the steps were followed |
| communications | what to tell customers |
| regulators | whether records were exposed, and how many |
| law enforcement | every detail, and copies of the evidence |

NIST SP 800-86 makes the same point. A case with police involved "requires highly detailed reports of all information gathered," while senior management "might simply want a high-level overview of what happened" (Kent et al. 2006) [1]. No single document serves all six readers, and so Rahim taught three.

## Three Reports

| Report | Holds |
|---|---|
| executive summary | what happened, the root cause, recommendations |
| incident report | background, impact, and a timeline of every action |
| forensic report | the evidence, the analysis and the tools, in full detail |

The executive summary is one page, written last and read first. Where notice to a regulator is required, Rahim's advice was to say plainly whether it was needed, and how many records were exposed.

NIST's incident response guide was revised in April 2025. Rev. 3 "supersedes NIST SP 800-61r2 (August 2012)" and is built around the functions of the Cybersecurity Framework 2.0 (Nelson et al. 2025) [2]. Rahim's material and the lesson's source list still name Rev. 2. The report itself survives the change. Rev. 3 asks responders to "determine the sequence of events that have occurred during the incident" and to "prepare an after-action report that documents the incident itself, the response and recovery actions taken, and lessons learned" [2]. That is the incident report, by another name.

## A Timeline in One Zone

Here is the timeline from the made-up exercise of lesson 11.5, written the way it belongs in the incident report.

| Time, UTC | Action | By |
|---|---|---|
| 09:12 | alert, one address failed to log in on three machines | analyst |
| 09:15 | found its successful login on mail01 | analyst |
| 09:21 | mail01's switch port shut down | network |
| 09:40 | memory of mail01 captured, hash recorded | analyst |
| 10:05 | disk image taken, hash recorded | analyst |

Every row carries UTC, and the heading says so. The logs of lesson 11.3 were stamped +05:00, a pcap file counts seconds in UTC, and a FAT disk keeps no zone at all. Convert each one before it goes into the table, and say in the notes which zone each source used.

A timeline also measures. Nine minutes passed from alert to isolation, a number the next drill can try to beat.

## The Forensic Report

| Part | Holds |
|---|---|
| the examiner | training, experience, court experience |
| tools | name and version of each program, make and serial of each device |
| evidence | each item, its hash, when, where and by whom, and the custody forms |
| analysis | each step, with date and time |
| conclusions | only what the evidence supports |
| definitions and exhibits | terms explained, long outputs as appendices |

Save each tool's output to a file, hash it, and quote only the line that matters. The full output goes in an appendix, and the report says where. Lesson 11.3 did exactly that with auth.log and the journal.

## Conclusions the Evidence Can Carry

Rahim warned against conclusions the evidence does not carry. A hash that matches known malware supports one conclusion, that this file is that malware. Who ran it, and when, is a separate question with its own evidence.

NIST SP 800-86 goes a step further. "When an event has two or more plausible explanations, each should be given due consideration in the reporting process," and analysts "should use a methodical approach to attempt to prove or disprove each possible explanation that is proposed" [1]. Two explanations that both fit are both reported, each with what was done to test it.

## Peer Review

Before the report goes out, another analyst should be able to reach your conclusion from the report alone. Rahim's reason was blunt. In court, someone as qualified as you, or more, will read it looking for the gaps. Better that a colleague finds them first.

## Exercises

Allow an hour.

1. Take your notes from the lesson 11.5 exercise.
2. Write a one-page executive summary, with the root cause and three recommendations.
3. Write the timeline in UTC, converting every source that used another zone.
4. List each piece of evidence with its hash, where it is kept and who holds it.
5. Give the report to a classmate, and ask them to reach a conclusion from it without asking you anything.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which time belongs in a timeline?
   <details><summary>Answer</summary>UTC, stated as UTC, so that every source lines up.</details>
2. Who should be able to reach your conclusion from the report?
   <details><summary>Answer</summary>Another analyst. That is the point of peer review.</details>
3. Two explanations fit the evidence. What goes in the report?
   <details><summary>Answer</summary>Both, each with the steps taken to prove or disprove it.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. A report can be no better than the notes it was built from. Write them as you go, in one stated zone, and keep every output with its hash. In the next lesson we look at Windows, from Linux.

## References

1. Kent et al. 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST SP 800-86, August 2006, section 3.4, https://doi.org/10.6028/NIST.SP.800-86. Accessed 22 December 2026.
2. Nelson et al. 2025, "Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile," NIST SP 800-61r3, April 2025, https://doi.org/10.6028/NIST.SP.800-61r3. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
