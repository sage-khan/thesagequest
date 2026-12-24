# 10.1 Where to start

*Where an investigation starts*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Four questions

Part ten is about investigating. Where do you start?

Rahim named four questions.

**Four questions of every investigation**

| Facet | The question |
|---|---|
| scope | how far does it reach? |
| impact | what did it do to confidentiality, integrity, availability? |
| root cause | how did it happen? |
| attribution | who was behind it? |

And left a reminder for each. Scope first.

Impact sets the size of the response.

The cause is usually a chain.

And on who was behind it, he was practical.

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

Because some data does not survive.

**What survives switching off**

| Kind | Examples | When off |
|---|---|---|
| volatile | memory, running programs, network connections | lost |
| non-volatile | the file system on the disk | kept |

## Phone, laptop, server

We start with the phone.

There are three ways, and each costs something.

**Three ways to isolate a phone, and their cost**

| Way | The cost |
|---|---|
| airplane mode | you must touch the phone; film or write what you do; GPS may stay on |
| switch it off | a PIN may be needed to get back in |
| shielded bag | the battery drains fast; a poor seal or a cable lets signal through |

And take what goes with it.

A laptop is different.

A server even more so.

One caution about live copies.

On a running Linux server, you already know the first commands.

**On a running Linux server, before anything else**

1. Start the notes, with the time in UTC.
2. Who is logged in, and who was: who, last.
3. What is running: ps.
4. Who is talking to whom: ss.
5. Then decide, with the owners, what to stop.

## Your turn

Now plan your first steps.

A short check. A phone is found. What comes first?

After that, cut the phone off from every radio network. Which phase comes after collection?

Examination. Scope first, live data before the plug, and notes from the first minute. Next, what disappears first.

## Your turn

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

## Sources

- NIST SP 800-86 (2006): phases, 3.1.3, 5.1
- NIST SP 800-101 Rev. 1 (2014): 4.3 Isolation
- Rahim's incident response programme, session 2.1
