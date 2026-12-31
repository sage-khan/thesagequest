# 9.2 The order of work

*NIST, SANS and CSF 2.0 side by side*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 9](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## One path for every incident

Incidents differ, but the work follows an order. Every incident follows the same general path.

> **Every incident follows the same path. It is noticed, analysed, contained, brought back to normal, and learned from**  
> It starts the first time someone sees a sign, such as an alert from a tool or a call from outside.

And Rahim warned against making it up as you go.

> **Rahim's lesson was that a plan made during the incident can destroy the evidence**  
> Without agreed steps, people guess, and guesses reboot machines and wipe logs. The plan is written before.

## Three ways to name the steps

In 2012, NIST described four phases.

**NIST, 2012: four phases**

| Phase | What happens |
|---|---|
| preparation | plan, people, tools, before anything happens |
| detection and analysis | notice the signs, decide what they mean |
| containment, eradication and recovery | stop the spread, remove the cause, restore |
| post-incident activity | learn, and feed it back |

In the same year, a handbook by SANS used six steps.

> **SANS divides the same work into six phases**  
> Patrick Kral's Incident Handler's Handbook, 2012. Many teams use it. The names differ, the work does not.

A small correction to his slides.

> **His playbook slide listed eradication twice and left out recovery**  
> Removing the cause is not the end. Recovery brings systems back, and then checks that they stay clean.

In 2025, NIST redrew the picture with the six functions of its Cybersecurity Framework.

**NIST, 2025: the six functions of CSF 2.0**

| Function | In one line |
|---|---|
| Govern | strategy, expectations and policy |
| Identify | know your risks, and improve |
| Protect | safeguards in use |
| Detect | find and analyse attacks |
| Respond | act on an incident |
| Recover | restore what was affected |

NIST also shows how the old phases fit the new functions.

**Old phases, new functions**

| Phase, 2012 | Functions, 2025 |
|---|---|
| preparation | Govern, Identify, Protect |
| detection and analysis | Detect, and improvement |
| containment, eradication and recovery | Respond, Recover, and improvement |
| post-incident activity | improvement, within Identify |

Why the change?

> **NIST redrew the picture because recovery now takes weeks or months, not a day or two**  
> So response is part of everyday risk management, and a lesson is shared as soon as it is learned, not after the end.

## Plan, people and playbook

Three documents carry the order of work.

**Plan, procedures, playbook**

| Document | What it holds |
|---|---|
| plan | the structure: who, what authority, how to reach them |
| procedures | how each task is done |
| playbook | steps for one kind of incident, to follow under stress |

The plan holds these parts.

**What goes in the plan**

1. Why the team exists, and who backs it.
2. The services it gives.
3. The people, and how to reach them, day and night.
4. How it informs everyone else.
5. Training, and when the plan is reviewed.

And these people take part.

**Who takes part**

| Role | Brings |
|---|---|
| coordinator, often the security officer | authority and decisions |
| analysts and security engineers | alerts, tools, first analysis |
| network and server administrators | what normal looks like, and the logs |
| application and desktop support | changes, evidence, cleaning up |
| legal, human resources, communications | the duties that are not technical |
| outside: police, vendors | powers and knowledge the team lacks |

One more thing about playbooks.

> **A playbook is a guide, not a cage**  
> Rahim's point was that the team may go beyond it when the incident needs it, and the playbook is updated after each use.

You have already written one.

> **The print shop's playbook from lesson 8.6 fits on one page**  
> Write the time, decide fault or incident, copy the logs, contain, restore from a checked backup, report.

The order of work is decided before the incident, not during it. Next comes managing an incident.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Take the playbook of lesson 8.6 and mark each line with its CSF 2.0 function.
2. Find the one function it does not cover, and write two lines for it.
3. Write the contact list your own team would need at 3 in the morning.

## Check yourself

1. Which CSF 2.0 functions make up incident response itself?

   - Govern, Identify, Protect
   - Detect, Respond, Recover
   - Protect and Recover
   - all six equally

   <details><summary>Answer</summary>Detect, Respond, Recover. The other three prepare for it.</details>

2. Which document holds the steps for one kind of incident?

   - the plan
   - the policy
   - the playbook
   - the contract

   <details><summary>Answer</summary>the playbook. A playbook, for one scenario.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Incident response, from the plan to the lessons learned](../reading/from-plan-to-lessons-learned.md) (reading)

## Sources

- NIST SP 800-61 Rev. 2 (2012) and Rev. 3 (April 2025), Table 1
- NIST Cybersecurity Framework 2.0, CSWP 29 (26 February 2024)
- SANS Incident Handler's Handbook, P. Kral (2012)

---

Previous: [9.1 What an incident is](../../module-9-understanding-and-managing-incidents/9-01-what-an-incident-is/) · Next: [9.3 Managing an incident](../../module-9-understanding-and-managing-incidents/9-03-managing-an-incident/)
