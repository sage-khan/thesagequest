# The Alarm Nobody Answered

*An article to go with lesson 9.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim liked to teach incidents with real cases. In his programme two sessions were case videos from a vendor, which are not ours to show, so this lesson takes the same idea from a public primary source. The case is the Target breach of 2013, as told by the majority staff of the US Senate Committee on Commerce, Science and Transportation in a report of 26 March 2014 (US Senate Commerce Committee 2014) [1]. The report is careful about its own limits. It was built on press reports and expert analyses while the full forensic story was not yet public, and its sentences say "reportedly" and "may have" where the evidence was thin. This article keeps those hedges.

## What Was Taken

| What | How many | Made public |
|---|---|---|
| credit and debit card data | some 40 million cards | 19 December 2013 |
| names, addresses, phone numbers, emails | up to 70 million customers | 10 January 2014 |

The cards were those used in Target's US stores "between November 27 and December 18, 2013." The way Target learned of it is the part I would put on every response team's wall. Its officials testified that "they were not aware of the breach until contacted by the Department of Justice on December 12" [1]. The first sign came from outside, which lesson 9.2 named as one of the two ways an incident starts.

## Seven Steps the Attacker Must Finish

The report reads the attack through the intrusion kill chain of a 2011 Lockheed Martin paper by Eric Hutchins, Michael Cloppert and Rohan Amin (Hutchins et al. 2011) [2]. It has seven steps.

| Step | In plain words |
|---|---|
| reconnaissance | learn about the target |
| weaponisation | pack malware into a file |
| delivery | send it, by email, website or USB |
| exploitation | the file runs and opens a way in |
| installation | a back door stays behind |
| command and control | the attacker steers it from outside |
| actions on objectives | take what they came for |

The point of the model sits in one line of the paper. "In a kill chain model, just one mitigation breaks the chain and thwarts the adversary" [2]. The attacker must complete all seven steps, while the defender has seven chances and needs only one. The Senate staff used it to look for the chances Target missed.

## The Way In

By the report, the attackers "reportedly first gained access to Target's system by stealing credentials from an HVAC and refrigeration company," a small contractor that "had remote access to Target's network for electronic billing, contract submission, and project management purposes" [1]. Reports said that "at least two months before the Target data breach began," phishing emails had stolen the contractor's login. How the attackers then moved from the billing system to the card terminals was not clear, and the report says so. It suggests that "the outside portal was not fully isolated from the rest of Target's network."

The report then walks the chain and names, step by step, what could have stopped it. The film's table compresses this, and in doing so it puts the second factor under exploitation and adds a row called detection, which is not one of the seven steps. Here is the same table with the report's own step names.

| Step in the report | What happened | A chance missed |
|---|---|---|
| delivery | phishing email to the contractor; its stolen login used | trained staff, real-time anti-malware, a second factor for suppliers |
| exploitation | alerts at each install of the exfiltration malware, none acted on | let the tool delete it, or follow up every alert |
| installation | from the billing system into deeper systems | remove unneeded default accounts, allow only approved programs, keep sensitive systems apart |
| command and control | access to the inside network for over a month | strong firewalls and a proxy between inside and outside |
| actions on objectives | data sent out by FTP over two weeks | allow uploads only to known servers |

On the second factor, the report quotes a former vendor manager who said Target "rarely required two-factor authentication from its low-level contractors" [1].

## The Alarms

This is the hardest part of the case to read. The attackers reportedly installed three variants of the exfiltration malware on 30 November and updated it twice more, just before midnight on 2 December and just after midnight on 3 December. The intrusion detection system "triggered urgent alerts with each installation." The security team "neither reacted to the alarms," and the tool's own option to delete the malware automatically was not used. The antivirus had "detected malicious behavior around November 28, implicating the same server" [1].

Why would trained people ignore it? The report offers one reason and offers it as a possibility. The alert carried the generic name "malware.binary," and "it is possible that Target staff could have viewed this alert as a false positive if the system was frequently alarming" [1]. A system that alarms all day teaches its readers to stop reading. Tuning alerts so that each one means something is part of the work, which NIST's current guide asks for in plain words, to "tune the continuous monitoring technologies to reduce false positives and false negatives to acceptable levels" (Nelson et al. 2025) [3].

The timing was chosen too. Analysis cited by the report found the data left "between 10:00 a.m. and 6:00 p.m. Central Standard Time, presumably to obscure their work during Target's busier shopping hours" [1]. Lesson 6.5 watched traffic, and knowing what normal traffic looks like at noon on a Saturday is how an upload in the middle of it gets noticed.

## Certified in September

One more fact belongs in every audit discussion. By the testimony the report cites, Target "had been certified in September 2013 as compliant with the Payment Card Industry Data Security Standards" [1]. About two months later the attackers were inside. Passing an assessment shows that controls existed on the day, and it says nothing about whether anyone answered the alarm in November. An honest auditor says so out loud.

## On Our Machines

Each lesson of the case has already been practised in this course.

| Lesson of the case | What we did | Lesson |
|---|---|---|
| a supplier login is a door | keys, not passwords, and only where needed | 5.6 |
| keep sensitive systems apart | ufw, deny by default | 8.5 |
| watch what leaves | ss and tcpdump | 6.5 |
| an alert needs an owner | fail2ban, auditd, the journal | 8.5 |
| know normal | a written profile | 9.3 |

The fourth line is the one to take home. A tool that writes to a log nobody reads is decoration, so every alert source on a Linux server should have a name beside it, a person who reads it and a time by which they do.

## Exercises

Allow thirty minutes.

1. List every outside company that can log in to your systems.
2. For each, write what it can reach, whether it needs a second factor, and who reads its logins.
3. Pick one of the five missed chances in the table and write how you would close it on Linux, with the commands.
4. Count the alerts your own system raised last week, and how many of them anyone read.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. In the kill chain, how many steps must the defender stop?
   <details><summary>Answer</summary>One. Breaking any one step stops the attack.</details>
2. What did the intrusion detection system do?
   <details><summary>Answer</summary>It raised alerts at each installation. Nobody followed them up, and its automatic delete was not used.</details>
3. How did Target first learn of the breach?
   <details><summary>Answer</summary>From outside, when the Department of Justice contacted it on 12 December 2013.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The alarm rang several times in this case, and the tools did their part. What was missing was a plan that said who answers it, and by when. In the next lesson we rank incidents, decide who must be told, and choose what to count.

## References

1. US Senate Committee on Commerce, Science and Transportation 2014, "A 'Kill Chain' Analysis of the 2013 Target Data Breach," majority staff report, 26 March 2014, https://www.commerce.senate.gov/services/files/24d3c229-4f2f-405d-b8db-a3a67f183883 (archived copy at web.archive.org, snapshot of 28 March 2026). Accessed 22 December 2026.
2. Hutchins et al. 2011, "Intelligence-Driven Computer Network Defense Informed by Analysis of Adversary Campaigns and Intrusion Kill Chains," Lockheed Martin, https://www.lockheedmartin.com/content/dam/lockheed-martin/rms/documents/cyber/LM-White-Paper-Intel-Driven-Defense.pdf. Accessed 22 December 2026.
3. Nelson et al. 2025, "Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile," NIST SP 800-61 Revision 3, April 2025, https://doi.org/10.6028/NIST.SP.800-61r3. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
