# Seven People, One Saturday

*An article to go with lesson 11.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Most of incident handling is talking to people who want different things. Rahim knew it, and he opened day three of his programme with a game, and no terminal in sight. The game comes from ENISA, the EU's cybersecurity agency, then called the European Union Agency for Network and Information Security. Its handbook "Incident Handling in Live Role Playing" was written for teachers in September 2014 (ENISA 2014) [1]. Its notice reads "Reproduction is authorised provided the source is acknowledged," so the scenario and its characters here are ENISA's, retold in my own words. The answers at each stop are ours, tied to the lessons of Parts 9 and 10. The handbook leaves the story open on purpose.

ENISA aimed it at "future members of CERTs" and wrote that "it requires almost no technical knowledge, just a basic understanding of terms such as VPN and how the Internet works" [1]. The point is the people.

## The Cast

The story takes place at Ads-R-Us, a marketing company, and at Munix, the maker of the operating system and VPN it runs. Both are invented.

| Who | What they want |
|---|---|
| Alice, a junior designer | her files back, since her project is due in a few days |
| Charlie, the network engineer on duty | a quiet weekend |
| Ernest, a network administrator who is also the company's CERT officer | to handle it properly |
| Winston, the CEO | his daughter's birthday party this evening |
| Kevin, a student who tests software for flaws | money for a flaw he found |
| Steve, a developer at Munix | no alarm until there is a fix |
| Patrick, the CERT officer on duty at a large internet provider | a clear request |

## Saturday Morning

Alice logs in over the VPN to fetch the files she left on Friday evening. "Hmmm... the folder is empty and so are several others" [1]. She calls the engineer on duty.

### Stop 1, Charlie Takes the Call

What Charlie does first decides much of what follows. Our answer has four steps.

1. Write down what Alice says, and the time.
2. Read the server's logs before changing anything.
3. The logs show that someone logged in as Alice last night and erased the project files of all users.
4. Alice's account is a regular one, "without sufficient privileges to access or modify other user's data" [1]. Something gave it more rights.

A deleted share and a user account with powers it should not have is a security incident. Charlie escalates now, to Ernest, as lesson 9.3's triage asks. His own role card even tells him to seek backup from the CERT colleagues "should any security issues arise" [1].

Then it gets worse. Later that day comes "a threatening phone call from a self-proclaimed hacker" [1]. He says he has the files and wants money for them, and he knows the company has a CERT, because it says so on its website.

### Stop 2, Ernest Decides What Comes First

1. Keep the evidence, the logs, the account and the server as they are, as in lesson 10.2.
2. Lock Alice's account and change her password, from a clean machine.
3. Restore the files from backup into a test place first, as in lesson 10.5.
4. Tell the CEO. Paying, the police and the customers are his decisions.

Winston wants to stay at the party. The decision is still his, so Ernest gives him a short summary of what happened, what is done, what he must decide, and by when. Nobody else gets to answer the caller's demand on his behalf.

### Stop 3, Who Else to Call

| Call | Why |
|---|---|
| the internet provider's CERT | the address the attacker came from, and its logs, which expire |
| the software vendor | a flaw that turns a user into an administrator, so is there a fix or a workaround? |
| the police | a threat with a demand for money is a crime, the CEO decides, and the evidence must be ready |

## What the Vendor Knew

Steve at Munix has a secret. A man had told him of "a serious bug allowing for privilege escalation," said little about it, and asked for "quite large sum of money for the details" [1]. Munix does not pay for bug reports, so Steve offered a credit in the security advisory. The man laughed and hung up. Munix's own checks found that "there indeed may be an issue," and Steve "decided not to raise a red flag and not to inform the customers" until a fix or workaround was found.

The man was Kevin. When Munix refused him, he took the vendor's list of customers, started with Ads-R-Us, and went looking for a password. The handbook asks the game master to raise the hardest question in the story. "Vulnerability disclosure is perhaps the most controversial aspect of the vulnerability handling process," and so far "no agreement has been reached on standards or processes in this area" [1]. Your team does not have to settle that debate. It does have to know whom to call at each vendor before the day.

## The Question Left Open

How did Kevin get Alice's password? Through "a fake job offer" sent to staff listed on the company's website, with "a little key-logging" inside [1]. Alice's own card mentions the tempting offer she received by email the day before. ENISA's evaluation asks, "Did the CERT find out about the Trojan that Alice received?" If the team never finds it, Kevin can simply come back. Lesson 10.4 looked at what such a program does, and lesson 12.2 looks at email.

## What the Story Teaches

1. The first person to take the call shapes everything after it.
2. Evidence first, then repair.
3. Each person decides only what is theirs to decide.
4. Outside teams help when they are asked clearly, and early.

## Playing It

The game needs seven players, each holding only their own role, and a game master who knows the whole story. ENISA gives the game master wide powers. You "may give additional information (even something you make up on your own, if you want) to one or all the players, stop time, reverse or fast-forward it" [1]. The handbook plans "circa 150 minutes," with 10 minutes of preparation, 120 minutes of play with a short break and 20 minutes of discussion. It also suggests running it near the end of a longer course, when students already know each other and the trainer.

The discussion matters as much as the play. ENISA's evaluation asks what could have been done better, whether the team found the technical problems, whether the company CERT worked with the provider's CERT, whether they had similar interests, and how the CERT got on with the rest of the network department.

## Exercises

Allow three hours with your team.

1. Copy the seven roles, so that each player sees only their own.
2. Pick a game master, who reads the scenario and the keys in advance.
3. Play for about two hours, with a break.
4. Spend twenty minutes on how it felt and what went wrong.
5. Write a one-page note of what your real team would do at each of the three stops.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Alice's files are gone. What does Charlie do before changing anything?
   <details><summary>Answer</summary>He reads the server's logs and writes down what he finds, with the times.</details>
2. Who decides whether to pay the caller?
   <details><summary>Answer</summary>The CEO. Ernest prepares the facts, and the decision is Winston's.</details>
3. Why call the internet provider's CERT early?
   <details><summary>Answer</summary>Its logs of the attacker's address expire, and it can act only on a clear request.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. ENISA built the game so that students get "into other people's shoes," and that is the whole lesson. Know your part, keep the evidence, and call the right people early. In the next lesson we return to the terminal and read the network traces of an incident.

## References

1. ENISA 2014, "Incident Handling in Live Role Playing, Handbook, Document for teachers," European Union Agency for Network and Information Security, September 2014, https://www.enisa.europa.eu/topics/trainings-for-cybersecurity-specialists/online-training-material/documents/incident-handling-in-live-role-playing-handbook. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
