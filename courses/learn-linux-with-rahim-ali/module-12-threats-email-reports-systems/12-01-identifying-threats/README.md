# 12.1 Identifying threats

*Who attacks, how, and what they leave behind*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 12](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Threat intelligence

This lesson is about identifying threats. Start with what intelligence means.

> **Threat intelligence is information you can act on**  
> Rahim's test asks whether it rests on evidence, fits your situation, and leads to a decision. A list of bad addresses nobody uses is only data.

Then who attacks, and why.

**Who attacks, and why**

| Who | Wants |
|---|---|
| criminals | money: card data, ransom, accounts to sell |
| activists | attention for a cause: leaks, sites taken down |
| spies | secrets, over months or years |
| insiders | revenge, money, or a mistake |

One kind of attacker has its own name.

> **Advanced, persistent, a threat, i.e. skilled attackers who keep at one target for months**  
> APT. Patience is what sets them apart; they will skip easy targets to reach the one they want.

What they leave behind comes in three kinds.

**Three kinds of indicator**

| Kind | Example |
|---|---|
| compromise (IOC) | a file's hash, a command-and-control address: it happened |
| attack (IOA) | connection attempts in a firewall log: someone tried |
| behaviour (TTP) | how a group works: an invoice that starts a hidden program |

## Pyramid and chain

Some indicators cost the attacker more than others.

**The Pyramid of Pain**

| Indicator | Cost to the attacker of changing it |
|---|---|
| file hashes | trivial: change one byte |
| addresses | easy |
| domain names | simple |
| traces on network and host | annoying |
| tools | challenging |
| behaviour (TTPs) | tough: they must change how they work |

That is the point of the pyramid.

> **The higher you detect, the more it costs the attacker to get past you**  
> David Bianco's Pyramid of Pain, 2013, which Rahim used.

An attack also moves in steps.

**The kill chain**

| Step | In this course |
|---|---|
| reconnaissance | a port scan, lesson 11.2 |
| weaponisation | a document with a payload |
| delivery | an email, lesson 12.2 |
| exploitation | a flaw, or a tool like PowerShell |
| installation | autostart, cron, a service, lessons 10.4 and 11.3 |
| command and control | a beacon, lesson 11.2 |
| actions on objectives | data leaving, files encrypted |

And every step is a chance.

> **Break any link, and the attack stops there**  
> Hutchins, Cloppert and Amin at Lockheed Martin described these seven steps in 2011.

What you find is worth sharing.

**Sharing what you find**

| Name | What it is |
|---|---|
| STIX | a format for threat information, by OASIS |
| TAXII | a way to exchange STIX over HTTPS |
| MISP | free, open-source software to store and share indicators |

## A sweep of our own

Now a sweep on the lab machine.

> **On the lab machine we plant some harmless traces, then sweep for them as indicators**  
> A script named like an invoice, an entry that starts it at login, and a job calling an address reserved for examples.

Here are the indicators.

![Our indicators are a hash, an address and a file name.](images/ioc-00-iocs.png)

*Our indicators are a hash, an address and a file name.*

Sweep by hash.

![Hash every small file, and look for ours. Found.](images/ioc-01-hash.png)

*Hash every small file, and look for ours. Found.*

By address.

![The address, in the scheduled jobs.](images/ioc-02-addr.png)

*The address, in the scheduled jobs.*

And by name.

![And the file name.](images/ioc-03-name.png)

*And the file name.*

Now we change just one line, and sweep again.

![One line added to the file. The hash no longer matches anything.](images/ioc-04-change.png)

*One line added to the file. The hash no longer matches anything.*

But look at the behaviour.

![But it still starts at login, and the job still calls out. Behaviour is harder to change.](images/ioc-05-behaviour.png)

*But it still starts at login, and the job still calls out. Behaviour is harder to change.*

Then clean up.

![The traces removed.](images/ioc-06-clean.png)

*The traces removed.*

Hashes catch yesterday's file. Behaviour catches the attacker. Next, email as evidence.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Plant a harmless file, an autostart entry and a cron line.
2. Write their hash, address and name into indicator files, and sweep for each.
3. Change one byte, sweep again, then find it by its behaviour.

## Check yourself

1. Which indicator is cheapest for an attacker to change?

   - how they work
   - their tools
   - a file's hash
   - their domain names

   <details><summary>Answer</summary>a file's hash. One byte changes it.</details>

2. A cron line calling out every 30 minutes is which kind of indicator?

   - a hash
   - behaviour
   - a domain
   - none

   <details><summary>Answer</summary>behaviour. How the attacker keeps a way back in.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Threats, email and the written report](../reading/threats-email-and-reports.md) (reading)

## Sources

- Hutchins, Cloppert and Amin, Intelligence-Driven Computer Network Defense, Lockheed Martin, 2011
- David Bianco, The Pyramid of Pain, 2013
- OASIS CTI documentation: STIX and TAXII
- MISP project
- Rahim's incident response programme, session 4.1

---

Previous: [11.5 A small SIEM with rsyslog](../../module-11-networks-and-logs/11-05-a-small-siem-with-rsyslog/) · Next: [12.2 Email as evidence](../../module-12-threats-email-reports-systems/12-02-email-as-evidence/)
