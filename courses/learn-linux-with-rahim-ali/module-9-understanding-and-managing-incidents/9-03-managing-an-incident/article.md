# Slow Compared With What?

*An article to go with lesson 9.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Managing an incident starts long before the incident. Rahim put it in one sentence that I have borrowed ever since. You can only see what is abnormal if you know what is normal. A user says the server is slow. Slow compared with what? Without a record of its usual speed, nobody can say, and the first hour of the case goes on arguing about it. His session went from normal, through triage and the trail of the response, to the signs of an attack and what happens after. Half of his slides walked through one vendor's console from a published book, and we leave those out. The same ideas work with the Linux tools of Parts 4, 6 and 8, on our lab machine, Ubuntu 26.04.1.

## Normal First

Four things must be in place before anything happens.

1. A profile of each system, what runs and how busy it usually is.
2. A baseline of the network, who talks to whom, how much and when.
3. A rule for how long logs are kept.
4. Clocks kept in step on every machine.

NIST's 2012 guide, withdrawn in April 2025 and still the most detailed on this, calls the first "profiling," which "is measuring the characteristics of expected activity so that changes to it can be more easily identified" (Cichonski et al. 2012) [1]. A profile can be as plain as what top shows on an ordinary day.

```
top -b -n1 | head -14
```

On our machine it read up 3:16, one user, load average 0.07, 0.24, 0.23, with 237 tasks. Write that down on a quiet day, with the processes that usually sit at the top. NIST's own example adds one more item, "file integrity checking software on hosts to derive checksums for critical files" [1]. Lesson 0.2 checked a download with sha256sum, and the same command, run on the important files while they are known to be good, gives a list to compare later. A sum that no longer matches is a sign worth following.

The guide is honest about the limit too. "In practice, it is difficult to detect incidents accurately using most profiling techniques," so a profile is one method among several [1].

## How Long the Logs Live

```
ls /var/log
ls /etc/logrotate.d/
```

Logins and sudo go to auth.log, and nearly everything else to syslog. logrotate, from lesson 4.8, decides how long each one lives, through the files that packages drop into /etc/logrotate.d. That folder is the retention rule, written down, and on our machine it held 19 files, rsyslog, apt, dpkg and ufw among them.

Why keep logs so long? NIST gives two reasons. Older entries "may show reconnaissance activity or previous instances of similar attacks," and "incidents may not be discovered until days, weeks, or even months later" [1]. A retention rule of one week is a guarantee that the evidence of a two-month-old break-in is gone.

## Clocks in Step

```
timedatectl
```

Ours said "System clock synchronized: yes" and "NTP service: active," with the universal time shown beside the local one. NIST's example of why this matters is worth quoting. It is better "to have three logs that show an attack occurred at 12:07:01 a.m., rather than logs that list the attack as occurring at 12:07:01, 12:10:35, and 11:07:06" [1]. Three logs on one time source tell one story. Three on drifting clocks tell three, and a defence lawyer can pick the one that suits.

## A Slow Laptop Is a Support Case

Now a report comes in. Rahim's advice was to start with plain troubleshooting, as in lesson 8.3, until there is a sign of more. Sending a security responder to every slow machine wastes the team and teaches people to stop reporting. He also asked how often it happens. If the problem is not happening now, set things up to catch it next time, with a longer journal, a capture ready to start, a note of when the user saw it.

From the first step, the response keeps its own audit trail.

1. What step was taken, and when.
2. Who took it.
3. How long it should take.
4. What it was expected to show.

He warned against one habit in particular. More data is not a better investigation. Too much of it buries the cause, so collect what answers the two questions of lesson 9.1, how bad, and how. Whatever is collected must also follow the policy, and be kept so that it can be proven unchanged if it ever goes to court. Hashes, in lesson 10.3, do that.

## Tools and People

His slide expanded IDS as "Incident Detection System." The standard term is intrusion detection system. NIST's glossary, after SP 800-94, defines it as "a security service that monitors and analyzes network or system events for the purpose of finding, and providing real-time or near real-time warning of, attempts to access system resources in an unauthorized manner" (NIST CSRC glossary, intrusion detection system) [2]. The film already shows the corrected name.

Tools are half of detection. The other half, in Rahim's view, is a person who says "this looks wrong." He asked for users trained to notice and to report, and for a team that thanks them when the alarm turns out false, since otherwise the next report never comes.

## Precursors and Indicators

NIST names two kinds of sign. "A precursor is a sign that an incident may occur in the future. An indicator is a sign that an incident may have occurred or may be occurring now" [1]. A port scan is a precursor. A new account nobody made is an indicator. The guide adds, a little bleakly, that "most attacks do not have any identifiable or detectable precursors from the target's perspective," so indicators are what most teams actually work with.

The current glossary calls them indicators of compromise, "technical artifacts or observables that suggest that an attack is imminent or is currently underway or that a compromise may have already occurred" (NIST CSRC glossary, indicators of compromise) [3]. Most of them are old friends from this course.

| Sign | Where on Linux | Lesson |
|---|---|---|
| many failed logins | auth.log, fail2ban | 8.5 |
| an account nobody made | the accounts audit key | 8.5 |
| a connection nobody started | ss | 6.5 |
| a new service or timer | systemctl, list-timers | 4.7, 5.4 |
| a changed file | a checksum that no longer matches | 0.2 |

One sign proves little. Several, lined up in time, prove an attack. NIST calls this event correlation, and its example is exact, since "a firewall log may have the source IP address that was used, whereas an application log may contain a username," while the host's own logs show whether the attack worked [1]. Once one sign is known, look for it on every other machine, the same file name, hash or address. Lesson 8.2 ran one command on many machines at once with Ansible, and here it pays off, since one search then covers the whole fleet.

## After the Incident

When it is over, the team meets and asks questions. NIST's list, shortened, runs as follows [1].

1. Exactly what happened, and at what times?
2. How well did staff and management perform? Were the procedures followed, and were they adequate?
3. What information was needed sooner?
4. Did any step taken slow the recovery?
5. What would we do differently next time?
6. What corrective actions can prevent a repeat, and which precursors or indicators should we watch for?

Rahim added one of his own, who noticed first, a person or a system? The answer says where the money for detection should go. Everything collected is then kept as the retention rule says, unless the case needs it longer, since a legal case can require evidence to be kept beyond the usual time.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Write the normal profile of your lab machine, with uptime, load, top processes and listening ports (ss -ltn).
2. Take sha256sum of five files you care about, and keep the list off the machine.
3. Find how long your system keeps auth.log, and in which file under /etc/logrotate.d that is set.
4. Check that the clock is in step, and write the command you used in your notes.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A user reports a slow laptop, nothing else. What comes first?
   <details><summary>Answer</summary>Plain troubleshooting. Until there is a sign of more, it is a support case.</details>
2. A new account nobody created is a precursor or an indicator?
   <details><summary>Answer</summary>An indicator. It says something may already have happened.</details>
3. Why do clocks need to be in step?
   <details><summary>Answer</summary>So that logs from several machines can be lined up into one story, which is what proves an attack.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's question, slow compared with what, is answered on a quiet day or not at all. Write down normal, keep the logs long enough, keep the clocks in step, then read the signs together. In the next lesson a real breach shows what happens when the signs are there and nobody reads them.

## References

1. Cichonski et al. 2012, "Computer Security Incident Handling Guide," NIST SP 800-61 Revision 2, withdrawn 3 April 2025, sections 3.2.2, 3.2.4 and 3.4.1, https://doi.org/10.6028/NIST.SP.800-61r2. Accessed 22 December 2026.
2. NIST Computer Security Resource Center, "intrusion detection system (IDS)," glossary entry citing NIST SP 800-94, https://csrc.nist.gov/glossary/term/intrusion_detection_system. Accessed 22 December 2026.
3. NIST Computer Security Resource Center, "indicators of compromise," glossary entry citing NIST SP 800-61r3, https://csrc.nist.gov/glossary/term/indicators_of_compromise. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
