# Threatened Is Enough

*An article to go with lesson 9.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim built his whole Linux course for this part. The logs, the processes, the sockets and the keys of Parts 1 to 8 were meant to come back here as the tools of an investigation, and he said as much in class. No film exists of his incident response sessions, only his slides and notes, so this lesson follows his order. He opened with one idea that I still repeat to anyone who asks. An incident does not mean data was lost. It means something was threatened, and a team that waits until the damage is certain has waited too long.

## Three Words

NIST's current incident guide, SP 800-61 Revision 3 of April 2025, keeps three words apart (Nelson et al. 2025) [1]. An event is "any observable occurrence that involves computing assets," a login attempt, a software update, an application answering a request. An adverse event is any event "associated with a negative consequence regardless of cause, including natural disasters, power failures, or cybersecurity attacks." The incident is the narrowest of the three. The guide takes its wording from the US federal law of 2014 (FISMA), "an occurrence that actually or imminently jeopardizes, without lawful authority, the integrity, confidentiality, or availability of information or an information system," or one that breaks the law, a security policy, a security procedure or the rules of acceptable use [1].

| Word | Meaning | Example |
|---|---|---|
| event | anything that can be observed | a login attempt, an update |
| adverse event | an event with a bad result, whatever the cause | a power cut, an attack |
| incident | security put at risk, or a rule broken | a flood of connections from a botnet |

"Imminently" is Rahim's "threatened" in legal dress. NIST's glossary still carries the older wording of FIPS 200, which went further and said "actually or potentially jeopardizes" (NIST CSRC glossary, incident) [2]. Either way, a door left open on a server counts before anyone walks through it.

The guide adds a sentence that looks small and carries a lot. "Additional analysis is often needed to determine whether adverse cybersecurity events indicate that a cybersecurity incident has occurred" [1]. Most adverse events are not incidents. A power cut takes the print shop's server down, and nobody attacked it. Deciding which events cross the line takes analysis, which is what the rest of this part teaches.

## Seven Kinds

His class listed seven kinds of incident. Each one leaves traces that earlier lessons taught us to read on Linux.

| Kind | A trace on Linux | Lesson |
|---|---|---|
| phishing | a mail and what its link fetched | 12.2 |
| ransomware | many files changed in minutes | 3.9 |
| denial of service | a flood of connections | 6.5 |
| misconfiguration | a door left open | 8.5 |
| SQL injection | odd requests in the web log | 7.4 |
| remote access tool | a connection nobody started | 6.5 |
| backdoor | a new service, job or key | 4.7, 5.4, 5.6 |

Two of NIST's own examples sit on his list. One is a botnet sending "high volumes of connection requests to an internet-facing service, making it unavailable to legitimate service users." The other is phishing used to take over accounts and commit fraud [1]. The guide also names ransomware that copies files out before it locks them, so one incident can be both a loss of service and a breach of data.

## Two Questions

In every incident Rahim asked two questions before anything else. How bad is it, and how did it happen?

The first decides who is called and how fast. A lost test file on a lab machine and a customer database on the open internet do not get the same night. Lesson 9.5 gives the scales for it. The second question decides where you look, at the computer, at the network or at the devices around them, and the answer often changes as the evidence comes in. He wanted both written down early, even as a guess, because a guess on paper can be checked later and a guess in someone's head cannot.

## Why Manage Incidents at All

He gave four reasons.

1. An incident is chaos, and chaos makes mistakes.
2. A managed response limits the damage while it is still small.
3. It recovers what was damaged.
4. It explains what happened, so the same thing does not happen twice.

NIST states the aim of its guide in almost the same terms. It is meant to help organisations "prepare for incident responses, reduce the number and impact of incidents that occur, and improve the efficiency and effectiveness of their incident detection, response, and recovery activities" [1]. Fewer incidents, smaller ones, faster recovery. A team that prepared gets all three, while a team that improvises usually gets none.

## Start the Notes

One habit begins every case, in his class and in this course. Start your notes, with the time in UTC. Lessons 1.1 and 2.9 showed how.

```
date -u +%FT%TZ
printf '%s %s\n' "$(date -u +%FT%TZ)" 'reported: the print shop page is slow' | tee -a ~/case-notes.txt
```

Each line gets the time first, then what was seen or done. UTC matters because a case soon spans machines in different time zones, and a note in local time invites confusion the first time two logs are compared. Anyone who has kept a watch log knows the rule already. A note written at the time is worth more than a memory written up the next morning.

## Exercises

Allow twenty minutes. No virtual machine is needed for the first two.

1. Write down three adverse events from your own week, at work or at home.
2. For each, decide whether it is an incident, using NIST's words "actually or imminently."
3. For one that is, answer his two questions in two lines each.
4. On your lab machine, start a notes file with one line in UTC, as above.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Does an incident always mean data was stolen?
   <details><summary>Answer</summary>No. Actual or imminent risk to confidentiality, integrity or availability is enough, and so is a broken rule.</details>
2. A storm cuts the power and the server goes down. Event, adverse event or incident?
   <details><summary>Answer</summary>An adverse event. It had a bad result, but nothing put security at risk without lawful authority.</details>
3. Which of his two questions decides who is called, and how fast?
   <details><summary>Answer</summary>How bad is it. The size of the incident sets the response.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's first idea holds up against the law NIST quotes, since a threat is enough to start the work. How bad, and how did it happen, then the notes, in UTC. In the next lesson we put the work in order.

## References

1. Nelson et al. 2025, "Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile," NIST SP 800-61 Revision 3, April 2025, https://doi.org/10.6028/NIST.SP.800-61r3. Accessed 28 December 2026.
2. NIST Computer Security Resource Center, "incident," glossary entry citing FIPS 200, https://csrc.nist.gov/glossary/term/incident. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
