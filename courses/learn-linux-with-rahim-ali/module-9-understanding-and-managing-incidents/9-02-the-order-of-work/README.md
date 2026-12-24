# 9.2 The order of work

*NIST, SANS and CSF 2.0 side by side*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## One path for every incident

Incidents differ, but the work follows an order.

Every incident follows the same general path.

And Rahim warned against making it up as you go.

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

A small correction to his slides.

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

You have already written one.

## Your turn

Now map your playbook to the framework.

A short check. Which functions make up incident response itself?

Detect, Respond and Recover. Which document holds the steps for one kind of incident?

The playbook. The order of work is decided before the incident, not during it. Next comes managing an incident.

## Your turn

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

## Sources

- NIST SP 800-61 Rev. 2 (2012) and Rev. 3 (April 2025), Table 1
- NIST Cybersecurity Framework 2.0, CSWP 29 (26 February 2024)
- SANS Incident Handler's Handbook, P. Kral (2012)
