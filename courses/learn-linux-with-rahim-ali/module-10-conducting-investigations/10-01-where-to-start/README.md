# 10.1 Where to start

*Where an investigation starts*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Four questions

Part ten is about investigating. Where do you start? Rahim named four questions.

**Four questions of every investigation**

| Facet | The question |
|---|---|
| scope | how far does it reach? |
| impact | what did it do to confidentiality, integrity, availability? |
| root cause | how did it happen? |
| attribution | who was behind it? |

And left a reminder for each. Scope first.

> **Find how far it reaches before you hunt for the first machine**  
> Rahim's reminder. Patient zero matters, but a team that chases one machine can miss the ten others.

Impact sets the size of the response.

> **The impact decides how many people and how much time the response gets**  
> It is measured against the three parts of security, i.e. confidentiality, integrity and availability. Lesson 9.5 gave the scales.

The cause is usually a chain.

> **The root cause is rarely one weakness. It is a chain of events and conditions**  
> As in lesson 9.4, the causes were a supplier's login, no second factor, flat networks and alerts left unread.

And on who was behind it, he was practical.

> **Who was behind it costs much time and returns little. Document well, and hand it on**  
> Rahim advised that if attribution is required, you give full records to those whose work it is. This course stops at the evidence.

## The forensic process

NIST describes the forensic work in four phases.

**NIST: the four phases of forensics**

| Phase | What it means |
|---|---|
| collection | find, label, record and copy the data, keeping it intact |
| examination | pull out what matters from a mass of data |
| analysis | answer the questions that started it all |
| reporting | what was done, why, what was found, what to fix |

The first one is urgent.

> **Collection cannot wait, because connections close and batteries run down**  
> NIST SP 800-86 names both network connections and battery-powered devices such as phones.

Because some data does not survive.

**What survives switching off**

| Kind | Examples | When off |
|---|---|---|
| volatile | memory, running programs, network connections | lost |
| non-volatile | the file system on the disk | kept |

## Phone, laptop, server

We start with the phone.

> **Cut a phone off from every radio network first**  
> New messages can overwrite old evidence, and new data may fall outside what you are allowed to take. NIST SP 800-101.

There are three ways, and each costs something.

**Three ways to isolate a phone, and their cost**

| Way | The cost |
|---|---|
| airplane mode | you must touch the phone; film or write what you do; GPS may stay on |
| switch it off | a PIN may be needed to get back in |
| shielded bag | the battery drains fast; a poor seal or a cable lets signal through |

And take what goes with it.

> **Leave the SIM and memory card in. Take the charger, and the computer it syncs with**  
> The computer may hold copies the phone no longer has.

A laptop is different.

> **With a laptop, decide with the team before pulling a cable**  
> Unplugging the network stops the attacker, while switching off loses memory. For NIST the choice follows the policy and the risk.

A server even more so.

> **Switching a server off may stop the business. Collect what is live, then copy the disk**  
> NIST warns that taking a critical system offline for hours to copy it can hurt the organisation more than the attack.

One caution about live copies.

> **Copying files from a running system changes them while you copy**  
> So a full image of the disk is preferred, and every live step is written down. Lesson 10.3 makes such an image.

On a running Linux server, you already know the first commands.

**On a running Linux server, before anything else**

1. Start the notes, with the time in UTC.
2. who and last show who is logged in, and who was.
3. ps lists what is running.
4. ss shows who is talking to whom.
5. Then decide, with the owners, what to stop.

Scope first, live data before the plug, and notes from the first minute. Next, what disappears first.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write your first three steps for a phone, a laptop and a server.
2. For each, name who decides whether it may be switched off.
3. On your lab machine, run who, last, ps and ss, and save the output with the time.

## Check yourself

1. A phone is found. What comes first?

   - take out the SIM
   - isolate it from radio networks
   - charge it
   - reset it

   <details><summary>Answer</summary>isolate it from radio networks. Stop new data from overwriting the old.</details>

2. Which phase comes after collection?

   - reporting
   - analysis
   - examination
   - attribution

   <details><summary>Answer</summary>examination. Collection, examination, analysis, reporting.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Evidence, from the first look to a clean machine](../reading/evidence-from-scene-to-clean-machine.md) (reading)

## Sources

- NIST SP 800-86 (2006): phases, 3.1.3, 5.1
- NIST SP 800-101 Rev. 1 (2014): 4.3 Isolation
- Rahim's incident response programme, session 2.1

---

Previous: [9.5 Priorities, notification and metrics](../../module-9-understanding-and-managing-incidents/9-05-priorities-notification-metrics/) · Next: [10.2 What disappears first](../../module-10-conducting-investigations/10-02-what-disappears-first/)
