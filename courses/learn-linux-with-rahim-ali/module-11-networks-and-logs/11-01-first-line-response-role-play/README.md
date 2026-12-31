# 11.1 First-line response, as a role play

*A Saturday morning, seven people, one incident*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 11](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why a role play

Day three of Rahim's programme began with a game. Here is why.

> **Most of incident handling is talking to people who want different things**  
> Rahim opened day three with this exercise from ENISA, the EU's cybersecurity agency. It needs almost no technical knowledge.

The story comes from ENISA.

> **The scenario and its characters are ENISA's**  
> Incident Handling in Live Role Playing, handbook for teachers, September 2014. Retold here in our own words; the answers at each stop are ours.

Seven people, and each wants something different.

**The cast**

| Who | What they want |
|---|---|
| Alice, a designer | her files back; her project is due in days |
| Charlie, network engineer on duty | a quiet weekend |
| Ernest, the company's CERT officer | to handle it properly |
| Winston, the CEO | his daughter's birthday party tonight |
| Kevin, a student | money for a flaw he found |
| Steve, at the software vendor | no alarm until there is a fix |
| Patrick, CERT at the internet provider | a clear request |

## Saturday morning

It starts on a Saturday.

> **Saturday morning. Alice logs in over the VPN. Her project folder is empty, and so are others**  
> She calls the engineer on duty, Charlie.

The first stop is Charlie's.

**Stop 1: Charlie takes the call**

1. Write down what Alice says, and the time.
2. Check the server's logs before changing anything.
3. Last night, someone logged in as Alice and deleted every user's project files.
4. Alice's account cannot touch other users' files. So something gave it more rights.

So he escalates.

> **Escalate now. A deleted share and a user account with powers it should not have is a security incident**  
> Charlie calls Ernest, the company's CERT officer. This is the triage of lesson 9.3.

Then it gets worse.

> **Then the phone rings. A caller says he has the files, and wants money for them**  
> He even knows the company has a CERT.

Now Ernest decides what comes first.

**Stop 2: Ernest decides what comes first**

1. Keep the evidence, i.e. the logs, the account and the server as it is. Lesson 10.2.
2. Lock Alice's account and change her password, from a clean machine.
3. Restore the files from backup, into a test place first. Lesson 10.5.
4. Tell the CEO. Paying, police and customers are his decisions.

And the CEO is at home.

> **The CEO wants to stay at the party. The decision still has to be his**  
> Give him a short, clear summary of what happened, what is done, and what he must decide by when.

## Outside help

Ernest needs people outside the company.

**Stop 3: who else to call**

| Call | Why |
|---|---|
| the internet provider's CERT | the address the attacker came from, and its logs, which expire |
| the software vendor | a flaw that gives a user admin rights: is there a fix, or a workaround? |
| the police | a threat and a demand for money is a crime; the CEO decides, the evidence must be ready |

The vendor has a secret.

> **The vendor already knew. A student found the flaw and wanted pay before giving details. They refused, and told no customers**  
> How and when to disclose a flaw is still argued over. ENISA's handbook says so too.

And one question is left.

> **How did he get Alice's password? A job offer by email, with a keylogger inside**  
> Did the team find it? If not, he can come back. Lesson 10.4, and email in 12.2.

Here is what the story teaches.

**What the story teaches**

1. The first person to take the call shapes everything after it.
2. Evidence first, then repair.
3. Each person decides only what is theirs to decide.
4. Outside teams help when asked clearly, and early.

Know your part, keep the evidence, and call the right people early. Next, network traces.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Seven people; each reads only their own role. One more is the game master.
2. The game master knows the whole story, gives out facts when it is time, and can stop the clock.
3. About two hours of play, then twenty minutes on how it felt and what went wrong.

## Check yourself

1. Alice's files are gone. What does Charlie do before changing anything?

   - reset her password
   - read the server's logs and write down the times
   - restore from backup
   - call the vendor

   <details><summary>Answer</summary>read the server's logs and write down the times. Evidence first.</details>

2. Who decides whether to pay the caller?

   - Charlie
   - Ernest
   - the CEO
   - the vendor

   <details><summary>Answer</summary>the CEO. Ernest prepares the facts; the decision is the CEO's.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- ENISA, Incident Handling in Live Role Playing, handbook for teachers, September 2014. Reproduction is authorised provided the source is acknowledged
- Rahim's incident response programme, sessions 3.1 and 3.2

---

Previous: [10.9 Memory](../../module-10-conducting-investigations/10-09-memory/) · Next: [11.2 Network traces of an incident](../../module-11-networks-and-logs/11-02-network-traces/)
