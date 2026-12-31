# Decide the Order Before the Fire

*An article to go with lesson 9.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Incidents differ, yet the work follows the same general path. Someone notices a sign, an alert from a tool or a call from outside. The team works out what it means, contains it, brings the systems back to normal and learns from it. Rahim was firm about one thing in his session on this. Never make it up as you go, because a plan made during the incident can destroy the evidence. People without agreed steps guess, and guesses reboot machines and wipe logs. So the order of work is written down before anything happens, and this lesson compares three ways of writing it.

## Four Phases, Then Six

In 2012 NIST's incident guide described four phases (Cichonski et al. 2012) [1]. That edition was withdrawn on 3 April 2025, when Revision 3 replaced it, but its phases are still the words most teams use.

| Phase | What happens |
|---|---|
| preparation | plan, people, tools, before anything happens |
| detection and analysis | notice the signs, decide what they mean |
| containment, eradication and recovery | stop the spread, remove the cause, restore |
| post-incident activity | learn, and feed it back |

The same year, SANS published Patrick Kral's Incident Handler's Handbook, dated 21 February 2012, which limits itself to "the six phases of the incident handling process" (Kral 2012) [2]. Many teams use it, and the names differ more than the work does.

His playbook slide needs one correction here. It listed eradication twice and left out recovery. Removing the cause is not the end of the job. Recovery brings the systems back and then checks that they stay clean, and a playbook without that step closes the case one stage too early.

## Six Functions Instead of a Circle

Revision 3 of April 2025 redrew the picture around the six functions of NIST's Cybersecurity Framework 2.0, which NIST published on 26 February 2024 (Nelson et al. 2025; NIST 2024) [3] [4]. The guide gives each function one line.

| Function | NIST's line, shortened |
|---|---|
| Govern | strategy, expectations and policy are set, communicated and monitored |
| Identify | current risks are understood |
| Protect | safeguards are used |
| Detect | possible attacks and compromises are found and analysed |
| Respond | actions are taken on a detected incident |
| Recover | affected assets and operations are restored |

Not all six are incident response in the strict sense. The guide says the preparation of Govern, Identify and Protect is "not part of the incident response itself," while response proper is "Detect, Respond, and Recover" [3]. Improvement sits in the middle, as a category inside Identify, and lessons from every function feed into it. Its Table 1 then maps the old phases onto the new functions [3].

| Phase, 2012 | Functions, 2025 |
|---|---|
| preparation | Govern, Identify, Protect |
| detection and analysis | Detect, and Improvement in Identify |
| containment, eradication and recovery | Respond, Recover, and Improvement |
| post-incident activity | Improvement in Identify |

Why the change? The guide answers plainly. When the old model was drawn, "incident response and recovery was usually completed within a day or two." Today, "recovering from them often takes weeks or months," and "the lessons learned during incident response should often be shared as soon as they are identified, not delayed until after recovery concludes" [3]. The slide in the film puts it a little loosely, saying that incidents now last weeks. NIST speaks of recovery taking weeks or months, which is the stronger claim.

## Plan, Procedures, Playbook

Three documents carry the order of work.

| Document | What it holds |
|---|---|
| plan | the structure, namely who acts, with what authority, and how to reach them |
| procedures | how each task is done |
| playbook | steps for one kind of incident, to follow under stress |

The 2012 guide lists what a plan should hold, among them the mission, strategies and goals, senior management approval, how the team talks to the rest of the organisation and to others outside it, and metrics, and it asks for a review "at least annually" [1]. Rahim's own list was shorter and easier to remember.

1. Why the team exists, and who backs it.
2. The services it gives.
3. The people, and how to reach them, day and night.
4. How it informs everyone else.
5. Training, and when the plan is reviewed.

Playbooks get their own sentence in Revision 3. "Playbooks provide actionable steps or tasks for people to perform during various scenarios or situations," and the guide points to CISA's federal playbooks for examples [3].

## Who Takes Part

No response team works alone. The 2012 guide names the groups it relies on, from management and information assurance to IT support, the legal department, public affairs, human resources and business continuity planning [1]. Its reason is practical, since their cooperation should be "solicited before it is needed." In a small company the same roles exist, sometimes in one person each.

| Role | Brings |
|---|---|
| coordinator, often the security officer | authority and decisions |
| analysts and security engineers | alerts, tools, first analysis |
| network and server administrators | what normal looks like, and the logs |
| application and desktop support | changes, evidence, cleaning up |
| legal, human resources, communications | the duties that are not technical |
| outside help, such as vendors and the authorities | powers and knowledge the team lacks |

The administrators matter more than people expect. NIST notes that they "usually have the best understanding of the technology they manage on a daily basis," which is exactly what decides whether a machine may be disconnected [1].

## A Guide, Not a Cage

Rahim added one point about playbooks that I have seen proved many times since. A playbook is a guide. The team may go beyond it when the incident needs it, and after each use the playbook is updated with what was missing.

We already wrote one. The final project of lesson 8.6 left a page in /etc/shop for a bad day, and it fits on one page. Write the time, decide fault or incident, copy the logs, contain, restore from a checked backup, report.

```
cat /etc/shop/playbook.md
```

Read it again with the six functions beside it, and the gaps show. Its six lines cover Detect, Respond and Recover, and the last one, writing down the cause and what will change, is Improvement. Govern is the thin part. The page says to tell the owner, yet it names nobody who may decide to take the shop offline.

## Exercises

Allow thirty minutes.

1. Take the playbook of lesson 8.6 and mark each line with its CSF 2.0 function.
2. Find the function it does not cover, and write two lines for it.
3. Add a recovery check, a line that proves the restored service stays clean for a day.
4. Write the contact list your own team would need at 3 in the morning, with a second name for each role.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which CSF 2.0 functions make up incident response itself?
   <details><summary>Answer</summary>Detect, Respond and Recover. Govern, Identify and Protect prepare for it.</details>
2. Which document holds the steps for one kind of incident?
   <details><summary>Answer</summary>The playbook. The plan holds the structure, the procedures say how each task is done.</details>
3. What was wrong with his playbook slide?
   <details><summary>Answer</summary>It listed eradication twice and left out recovery.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Four phases, six phases or six functions, the names change and the order of the work does not. Rahim's warning stands above all three, since a plan written in the middle of the incident costs evidence. In the next lesson we manage one, starting long before it happens.

## References

1. Cichonski et al. 2012, "Computer Security Incident Handling Guide," NIST SP 800-61 Revision 2, withdrawn 3 April 2025, https://doi.org/10.6028/NIST.SP.800-61r2. Accessed 22 December 2026.
2. Kral 2012, "Incident Handler's Handbook," SANS Institute white paper, 21 February 2012, https://www.sans.org/white-papers/33901. Accessed 22 December 2026.
3. Nelson et al. 2025, "Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile," NIST SP 800-61 Revision 3, April 2025, https://doi.org/10.6028/NIST.SP.800-61r3. Accessed 28 December 2026.
4. NIST 2024, "The NIST Cybersecurity Framework (CSF) 2.0," NIST CSWP 29, 26 February 2024, https://doi.org/10.6028/NIST.CSWP.29. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
