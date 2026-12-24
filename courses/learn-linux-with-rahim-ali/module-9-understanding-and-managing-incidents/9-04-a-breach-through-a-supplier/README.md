# 9.4 A breach through a supplier

*Target, 2013, step by step*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The case

Rahim liked to teach with real cases.

This one comes from a public report.

What was taken.

**What was taken**

| What | How many | Made public |
|---|---|---|
| credit and debit card data | about 40 million cards | 19 December 2013 |
| names, addresses, phones, emails | up to 70 million customers | 10 January 2014 |

And how Target found out.

## The kill chain

The report reads the attack as a kill chain of seven steps.

**The kill chain: seven steps an attacker must complete**

| Step | In plain words |
|---|---|
| reconnaissance | learn about the target |
| weaponisation | pack malware into a file |
| delivery | send it: email, website, USB |
| exploitation | the file runs and opens a way in |
| installation | a back door stays behind |
| command and control | the attacker steers it from outside |
| actions on objectives | take what they came for |

Here is the point of it.

## Step by step

It started with a supplier.

The report lists the chances to stop it.

**Where it could have been stopped, by the report**

| Step | What happened | A chance missed |
|---|---|---|
| delivery | phishing email to the contractor | trained staff, real-time anti-malware |
| exploitation | the contractor's login used | a second factor for suppliers |
| installation | from billing into card terminals | keep sensitive systems apart |
| detection | alerts at each install, none acted on | follow up every alert |
| the way out | data sent out by FTP for two weeks | allow only known destinations |

The hardest one to read.

Why might that happen?

And the timing was chosen.

One more fact.

## On our machines

You have practised each of these lessons already.

**The same lessons on our Linux machines**

| Lesson of the case | What we did | Lesson |
|---|---|---|
| a supplier login is a door | keys, not passwords, and only where needed | 5.6 |
| keep sensitive systems apart | ufw: deny by default | 8.5 |
| watch what leaves | ss and tcpdump | 6.5 |
| an alert needs an owner | fail2ban, auditd, journal | 8.5 |
| know normal | a written profile | 9.3 |

## Your turn

Now look at your own suppliers.

A short check. In the kill chain, how many steps must the defender stop?

One. What did the intrusion detection system do?

It raised alerts. The alarm rang. A response plan decides who answers it. Next, priorities, notification and metrics.

## Your turn

1. List every outside company that can log in to your systems.
2. For each: what can it reach, does it need a second factor, who reads its logins?
3. Pick one of the five missed chances and write how you would close it on Linux.

## Check yourself

1. In the kill chain, how many steps must the defender stop?

   - all seven
   - one
   - the first three
   - the last one

   <details><summary>Answer</summary>one. Breaking any one step stops the attack.</details>

2. What did the intrusion detection system do?

   - nothing
   - it raised alerts
   - it stopped the attack
   - it was not installed

   <details><summary>Answer</summary>it raised alerts. The alerts came; nobody followed them up.</details>

## Sources

- US Senate Commerce Committee, majority staff report: A 'Kill Chain' Analysis of the 2013 Target Data Breach (26 March 2014)
- Rahim's incident response programme, sessions 1.4 and 1.5
