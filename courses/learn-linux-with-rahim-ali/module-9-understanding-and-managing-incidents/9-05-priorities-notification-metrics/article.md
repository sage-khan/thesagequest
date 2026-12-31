# Rank, Tell, Count

*An article to go with lesson 9.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Some incidents arrive together, and the team is small. Rahim was clear about what follows. Not all incidents are equal, and a team that treats them all alike burns out. NIST's 2012 guide says the same in its own words, that incidents "should not be handled on a first-come, first-served basis as a result of resource limitations" (Cichonski et al. 2012) [1]. That edition was withdrawn on 3 April 2025, when Revision 3 replaced it, yet its rating scales are still the clearest I know, and this lesson uses them as scales and nothing more. Then come two questions every plan must answer before the day, who has to be told, and what is worth counting.

## Three Things Set the Priority

NIST rates three factors [1].

| Factor | The question |
|---|---|
| functional impact | what can people no longer do, now and if it spreads? |
| information impact | was data seen, taken, changed or deleted? |
| recoverability | how much time and help will recovery need? |

The first looks forward as well as at the present. Handlers "should consider not only the current functional impact of the incident, but also the likely future functional impact of the incident if it is not immediately contained" [1]. Each factor has its own small table.

| Functional impact | Meaning |
|---|---|
| none | every service still works for everyone |
| low | all critical services work, but with lost efficiency |
| medium | a critical service is lost for some users |
| high | some critical services are lost for everyone |

| Information impact | Meaning |
|---|---|
| none | nothing seen, taken, changed or deleted |
| privacy breach | personal data was accessed or taken |
| proprietary breach | the organisation's own secrets were accessed or taken |
| integrity loss | important data was changed or deleted |

| Recoverability | Meaning |
|---|---|
| regular | time to recovery is predictable with the people we have |
| supplemented | predictable, with extra people |
| extended | unpredictable, and outside help is needed |
| not recoverable | for example, data already published, so investigate |

The last row deserves a second look. Once stolen data is posted in public, no amount of work brings the secret back, and NIST says it "would not make sense to spend limited resources on an elongated incident handling cycle" unless the effort goes into stopping a repeat [1].

## His Three Classes

Rahim used three simpler classes with examples his students could picture.

| Class | Examples from his class |
|---|---|
| high | an intrusion into the network; malware on more than a quarter of the machines; a lost unencrypted laptop with confidential data; phishing in the company's own name |
| moderate | a denial of service; misuse of a valid login; malware kept to one area; suspicious changes |
| low | a policy breach found in a log review; a lost laptop that was encrypted; software installed without permission; malware on one PC |

His moderate list repeated "loss of unencrypted media" from the high list. It appears once here, as high, where it belongs.

Look at the laptop. The same lost machine is high or low, and encryption decides which. The law agrees with him. Under the GDPR, a controller does not have to tell the people affected when it applied measures "that render the personal data unintelligible to any person who is not authorised to access it, such as encryption" (European Parliament and Council 2016, Article 34) [2]. Lesson 0.9 offered an encrypted disk at install time, and this is what it buys.

## When Nobody Answers

Phones fail and people get ill, so the plan says what happens then. NIST's example is simple. Call again and wait a short while, perhaps 15 minutes, and then "the caller should escalate the incident to a higher level, such as the incident response team manager," and keep going up until someone answers [1].

From the first call, the incident is tracked. Every incident gets its own number, and every action goes under it, who did what and when, from the first minute. The trail of lesson 9.3 hangs on that number. On a small team a plain text file per incident works, as long as the number is in its name.

```
ID=IR-$(date -u +%Y%m%d)-01
printf '%s %s %s\n' "$(date -u +%FT%TZ)" "$ID" 'opened: print shop page down, reported by the owner' | tee -a ~/"$ID".txt
```

## Who Must Be Told

1. The people named in the plan, such as management, legal and communications.
2. Anyone whose data was affected.
3. The regulator, where the law says so.
4. Partners whose data was in your hands.

In the European Union the law sets a clock. Article 33 of the GDPR says the controller "shall without undue delay and, where feasible, not later than 72 hours after having become aware of it, notify the personal data breach to the supervisory authority," unless the breach "is unlikely to result in a risk to the rights and freedoms of natural persons" [2]. A late notice "shall be accompanied by reasons for the delay." The film's slide shortens this to "within 72 hours." The full rule starts earlier, since "without undue delay" comes first and 72 hours is the outer limit where it is feasible.

The people themselves must hear it when the risk to them is high. Article 34 asks for the notice "in clear and plain language," and a supplier that processes the data "shall notify the controller without undue delay" [2]. Every country has its own rules and deadlines. Find yours before an incident, and put them in the plan with the address and the form to use.

## What to Count

| Measure | What it tells |
|---|---|
| incidents, by kind | the work done, not its quality |
| time to discover | how good detection is |
| time to respond and contain | how good the team is |
| hours and cost | what to ask for in the budget |
| the lessons acted on | whether anything changed |

Read the counts with care. "Handling more incidents is not necessarily better," NIST says, because the number "may decrease because of better network and host security controls, not because of negligence by the incident response team" [1]. Fewer incidents can mean better defences.

Collect only what you will act on. NIST's own example is a chart showing that "port scans increased by eight percent," which "is not very helpful and may be quite time-consuming." What matters is how the numbers "represent threats to the business processes of the organization" [1]. A number nobody would change a decision over is not worth the hours.

## Exercises

Allow thirty minutes.

1. Rate the print shop incident of lesson 8.6 on NIST's three scales.
2. Put it in one of Rahim's three classes, and say why in two lines.
3. Find the breach notification rule of your own country, its deadline, and the authority it goes to.
4. Open a tracked incident with a number, as above, and add three actions under it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A laptop with encrypted confidential data is lost. Which of his classes?
   <details><summary>Answer</summary>Low. Encryption keeps the data unreadable, so the class drops.</details>
2. Under the GDPR, when must the regulator be told?
   <details><summary>Answer</summary>Without undue delay and, where feasible, within 72 hours of becoming aware, with reasons if later.</details>
3. The count of incidents fell by half this year. Is the team slacking?
   <details><summary>Answer</summary>Not necessarily. Better controls lower the count too, so read it with the other measures.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rank the work, tell the right people in time, and count only what you will use. That ends Part 9. Part 10 opens with investigating a phone, a laptop and a server.

## References

1. Cichonski et al. 2012, "Computer Security Incident Handling Guide," NIST SP 800-61 Revision 2, withdrawn 3 April 2025, sections 3.2.6 and 3.4.2, https://doi.org/10.6028/NIST.SP.800-61r2. Accessed 22 December 2026.
2. European Parliament and Council 2016, "Regulation (EU) 2016/679 (General Data Protection Regulation)," Articles 33 and 34, EUR-Lex, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016R0679. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
