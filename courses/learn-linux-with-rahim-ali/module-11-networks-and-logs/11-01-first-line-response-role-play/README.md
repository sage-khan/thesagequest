# 11.1 First-line response, as a role play

*A Saturday morning, seven people, one incident*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Why a role play

Day three of Rahim's programme began with a game.

Here is why.

The story comes from ENISA.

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

The first stop is Charlie's.

**Stop 1: Charlie takes the call**

1. Write down what Alice says, and the time.
2. Check the server's logs before changing anything.
3. Last night, someone logged in as Alice and deleted every user's project files.
4. Alice's account cannot touch other users' files. So something gave it more rights.

So he escalates.

Then it gets worse.

Now Ernest decides what comes first.

**Stop 2: Ernest decides what comes first**

1. Keep the evidence: the logs, the account, the server as it is. Lesson 10.2.
2. Lock Alice's account and change her password, from a clean machine.
3. Restore the files from backup, into a test place first. Lesson 10.5.
4. Tell the CEO. Paying, police and customers are his decisions.

And the CEO is at home.

## Outside help

Ernest needs people outside the company.

**Stop 3: who else to call**

| Call | Why |
|---|---|
| the internet provider's CERT | the address the attacker came from, and its logs, which expire |
| the software vendor | a flaw that gives a user admin rights: is there a fix, or a workaround? |
| the police | a threat and a demand for money is a crime; the CEO decides, the evidence must be ready |

The vendor has a secret.

And one question is left.

Here is what the story teaches.

**What the story teaches**

1. The first person to take the call shapes everything after it.
2. Evidence first, then repair.
3. Each person decides only what is theirs to decide.
4. Outside teams help when asked clearly, and early.

## Your turn

Now play it with your team.

A short check. What does Charlie do before changing anything?

He reads the server's logs and writes down the times. Who decides whether to pay the caller?

The CEO. Know your part, keep the evidence, and call the right people early. Next, network traces.

## Your turn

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

## Sources

- ENISA, Incident Handling in Live Role Playing, handbook for teachers, September 2014. Reproduction is authorised provided the source is acknowledged
- Rahim's incident response programme, sessions 3.1 and 3.2
