# Climbing the Pyramid of Pain

*An article to go with lesson 12.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim set a test for threat intelligence. Information counts as intelligence only when it rests on evidence, fits your own situation and leads to a decision. A list of bad addresses that nobody ever checks against anything is only data. This lesson follows his slides on who attacks, what they leave behind and how defenders share it, and then we run a small indicator sweep of our own on the lab machine, Ubuntu 26.04.1.

## Who Knocks, and Why

| Who | Wants |
|---|---|
| criminals | money, from card data, ransom or accounts to sell |
| activists | attention for a cause, through leaks or sites taken down |
| spies | secrets, gathered over months or years |
| insiders | revenge, money, or nothing at all when it is a mistake |

One kind of attacker earned its own label. An advanced persistent threat is a skilled group that keeps at one target for months, and patience is what sets it apart. It will walk past easy targets to reach the one it wants. This course describes attackers by motive only and names no country or group behind any attack, so the table stops there.

## What They Leave Behind

Rahim sorted the traces into three kinds.

| Kind | Example |
|---|---|
| indicator of compromise (IOC) | a file's hash, or a command-and-control address, which says it happened |
| indicator of attack (IOA) | connection attempts in a firewall log, which say someone tried |
| behaviour (TTP) | how a group works, such as an invoice that starts a hidden program |

NIST's glossary describes indicators of compromise as "technical artifacts or observables that suggest that an attack is imminent or is currently underway or that a compromise may have already occurred" (NIST CSRC glossary) [1]. TTP stands for tactics, techniques and procedures, the habits of an attacker that outlast any single file.

## The Pyramid of Pain

David Bianco drew the cost of each kind of indicator as a pyramid in 2013, and Rahim used it in class (Bianco 2013) [2]. The lower the indicator, the cheaper it is for the attacker to change.

| Indicator | Cost to the attacker of changing it |
|---|---|
| hash values | trivial |
| IP addresses | easy |
| domain names | simple |
| network and host artefacts | annoying |
| tools | challenging |
| TTPs | tough |

Bianco explains the bottom row himself. If two files differ by even a single bit, "the resultant hash values of the two files are entirely different" [2]. Detecting higher up the pyramid takes more effort from you as well, yet it costs the attacker far more to get past you.

## Seven Links in a Chain

Eric Hutchins, Michael Cloppert and Rohan Amin at Lockheed Martin described an intrusion as a chain of seven steps, "reconnaissance, weaponization, delivery, exploitation, installation, command and control (C2), and actions on objectives" (Hutchins et al. 2011) [3]. Their point for defenders is that "just one mitigation breaks the chain and thwarts the adversary" [3]. Most of the chain already has a lesson in this course.

| Step | Where we met it |
|---|---|
| reconnaissance | a port scan, lesson 11.2 |
| weaponisation | a document with a payload |
| delivery | an email, lesson 12.2 |
| exploitation | a flaw, or a tool such as PowerShell |
| installation | autostart, cron or a service, lessons 10.4 and 11.3 |
| command and control | a beacon, lesson 11.2 |
| actions on objectives | data leaving, or files encrypted |

## Sharing What You Find

An indicator found in one company is worth more once others can check for it too. Rahim named three tools for that.

| Name | What it is |
|---|---|
| STIX | "a language and serialization format used to exchange cyber threat intelligence" (OASIS CTI TC) [4] |
| TAXII | "an application layer protocol for the communication of cyber threat information," used to carry STIX over HTTPS [4] |
| MISP | open-source software to store and share indicators (MISP project) [5] |

His slide expanded STIX as "Structured Threat Information Exchange." The OASIS name is Structured Threat Information Expression [4], which is the one to use.

## A Sweep on the Lab Machine

We planted three harmless traces. A shell script named like an invoice in Downloads, an autostart entry that starts it at login, and a cron line calling an address from 203.0.113.0/24, a block reserved for documentation. Then we wrote their hash, address and file name into three indicator files.

```
cd ~/ioc-lab; head hashes.txt addresses.txt names.txt
```

The hash began bed19a341d5bcd45, the address was 203.0.113.50 and the name invoice-helper.desktop. First the hash sweep, over every small file in the home folder and /tmp.

```
find ~ /tmp -xdev -type f -size -1024k -exec sha256sum {} + 2>/dev/null | grep -Ff ~/ioc-lab/hashes.txt
```

It found /home/student/Downloads/invoice.pdf.sh. The address came next.

```
grep -rIl -Ff ~/ioc-lab/addresses.txt ~ /tmp 2>/dev/null | grep -v ioc-lab; crontab -l | grep -Ff ~/ioc-lab/addresses.txt
```

No file under the home folder held it. The crontab did, in the line */30 * * * * curl -s -m 5 http://203.0.113.50/c > /dev/null 2>&1. User crontabs live under /var/spool/cron, outside the folders we searched, so a sweep of files alone would have missed it. Then the name.

```
find ~ /tmp -xdev -name $(cat ~/ioc-lab/names.txt) 2>/dev/null
```

It turned up /home/student/.config/autostart/invoice-helper.desktop. Three indicators, three hits.

## One Line Changes Everything

Now we played the attacker and added a single comment line to the script, then ran the hash sweep again with -c to count matches.

```
echo '# one more line' >> ~/Downloads/invoice.pdf.sh; find ~ /tmp -xdev -type f -size -1024k -exec sha256sum {} + 2>/dev/null | grep -cFf ~/ioc-lab/hashes.txt
```

The count was 0. The file still sat in Downloads and still did its job, and the hash no longer matched anything. So we looked at what it does.

```
grep -H '^Exec' ~/.config/autostart/*.desktop; crontab -l | grep -v '^#'
```

The autostart entry still ran /home/student/Downloads/invoice.pdf.sh at login, and the cron line still called 203.0.113.50 every thirty minutes. Something that starts at login and calls out on a timer is behaviour, and behaviour is much harder for the attacker to change than a byte.

Then we removed the traces. ls could no longer find the lab folder or the script, and a count of the address in the crontab gave 0.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Plant a harmless script, an autostart entry that runs it, and a cron line calling an address from 203.0.113.0/24.
2. Write their hash, address and name into three indicator files.
3. Sweep for each indicator with find, sha256sum and grep, and check the crontab separately.
4. Add one line to the script and run the hash sweep again.
5. Find the script a second time by what starts it, then remove all three traces.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which indicator is cheapest for an attacker to change?
   <details><summary>Answer</summary>A file's hash. One changed bit gives a different hash.</details>
2. A cron line calls out every thirty minutes. Which kind of indicator is that?
   <details><summary>Answer</summary>Behaviour. It describes how the attacker keeps a way back in.</details>
3. Why did the file sweep miss the address?
   <details><summary>Answer</summary>User crontabs are kept under /var/spool/cron, outside the home folder and /tmp, so the crontab had to be read on its own.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's lesson fits in two lines. Hashes catch yesterday's file, and behaviour catches the attacker. In the next lesson we read an email as evidence, the delivery step of the chain.

## References

1. NIST CSRC, "indicator of compromise," Glossary, https://csrc.nist.gov/glossary/term/indicator_of_compromise. Accessed 22 December 2026.
2. Bianco 2013, "The Pyramid of Pain," Enterprise Detection & Response, 1 March 2013, updated 17 January 2014, https://detect-respond.blogspot.com/2013/03/the-pyramid-of-pain.html. Accessed 22 December 2026.
3. Hutchins et al. 2011, "Intelligence-Driven Computer Network Defense Informed by Analysis of Adversary Campaigns and Intrusion Kill Chains," Lockheed Martin Corporation, https://www.lockheedmartin.com/content/dam/lockheed-martin/rms/documents/cyber/LM-White-Paper-Intel-Driven-Defense.pdf. Accessed 22 December 2026.
4. OASIS Cyber Threat Intelligence Technical Committee, "Introduction to STIX" and "Introduction to TAXII," CTI documentation, https://oasis-open.github.io/cti-documentation/. Accessed 22 December 2026.
5. MISP project, "MISP Open Source Threat Intelligence Platform & Open Standards For Threat Intelligence Sharing," https://www.misp-project.org/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
