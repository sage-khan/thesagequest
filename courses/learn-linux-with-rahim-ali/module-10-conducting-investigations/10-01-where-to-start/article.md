# Scope Before Patient Zero

*An article to go with lesson 10.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Part 10 is about investigating, a phone, a laptop, a server. Where do you start? Rahim named four questions that every investigation has to answer, and he left a short reminder beside each one. His session had six slides, and one of them listed who might be behind an attack, which this course leaves out. To his four questions we add NIST's description of the forensic process, and its advice on the three kinds of device in the title.

## Four Questions

| Facet | The question |
|---|---|
| scope | how far does it reach? |
| impact | what did it do to confidentiality, integrity, availability? |
| root cause | how did it happen? |
| attribution | who was behind it? |

Scope comes first. Patient zero, the first machine hit, matters, but a team that chases one machine can miss the ten others, and the attacker keeps working on those while the hunt goes on. Find how far it reaches, then go looking for where it began.

Impact decides how many people and how much time the response gets. It is measured against the three parts of security, confidentiality, integrity and availability, and lesson 9.5 gave NIST's scales for it.

The root cause is usually a chain of events and conditions, seldom a single weakness, as in lesson 9.4, where a supplier's login, a missing second factor, a network not kept apart and alerts left unread lined up one after another. Fixing only the last link leaves the other three for the next attacker.

On attribution Rahim was practical. Finding out who was behind it costs much time and returns little for an ordinary company. Document well, and if attribution is required, give full records to those whose work it is. This course stops at the evidence.

## Four Phases of Forensics

NIST's guide to forensics in incident response, SP 800-86 of 2006, divides the work into four phases (Kent et al. 2006) [1].

| Phase | What it means |
|---|---|
| collection | identify, label, record and acquire the data, keeping it intact |
| examination | pull out what matters from a mass of data |
| analysis | answer the questions that started it all |
| reporting | what was done, why, what was found, what to fix |

The first phase cannot wait. NIST explains why, since collection is done quickly "because of the likelihood of losing dynamic data such as current network connections, as well as losing data from battery-powered devices (e.g., cell phones, PDAs)" [1]. Some data simply does not survive switching off.

| Kind | Examples | When off |
|---|---|---|
| volatile | memory, running programs, network connections | lost |
| non-volatile | the file system on the disk | kept |

NIST adds that "in many cases, acquiring volatile data should be given priority over non-volatile data" [1]. Lesson 10.2 turns that into an order.

## A Phone

Cut it off from every radio network first. NIST's mobile forensics guide, SP 800-101 Revision 1 of 2014, gives two reasons (Ayers et al. 2014) [2]. New traffic such as text messages can overwrite existing data, and "the question may arise whether data received on the mobile device after seizure is within the scope of the original authority granted." It names a third danger too, that many phones accept a remote lock or wipe "by simply sending a command." There are three ways to isolate a phone, and the guide is frank that "each method has certain drawbacks."

| Way | The cost |
|---|---|
| airplane mode | you must touch the phone, so film or write what you do; GPS may stay on |
| switch it off | a PIN or handset code may be needed to get back in |
| shielded bag | the battery drains fast, and a poor seal or a cable lets signal through |

Leave the SIM and memory card in, since "media cards, UICCs, and other hardware residing in the mobile device should not be removed." Take the charger, and take the computer it syncs with, because that computer may hold "synchronized data from the hard disk that might not be obtained from the device" [2]. If the phone is on, write down the time on its screen and compare it with a reference clock. Phones keep their own time, and the guide asks for any difference to be noted.

## A Laptop

Decide with the team before pulling a cable. Unplugging the network stops the attacker, while switching off loses the memory. NIST says the choice "should be based on existing policies and procedures regarding incident containment, as well as the team's assessment of the risk posed by the incident" [1]. The decision is a person's to make, so the notes say who made it and when.

## A Server

Switching a server off may stop the business. NIST warns that "taking a critical system offline for several hours to acquire disk images and other data might adversely affect the ability of the organization to perform its necessary operations" [1]. So collect what is live first, then copy the disk, ideally in a window agreed with the owners.

Live copying has a price, and the guide states it. "It is still preferable not to copy files from a live system; changes might be made to files during the backup" [1]. A full image of the disk is preferred, and every live step is written down. Lesson 10.3 makes such an image.

On a running Linux server, the first commands are ones we already know.

1. Start the notes, with the time in UTC.
2. who and last show who is logged in, and who was.
3. ps lists what is running.
4. ss shows who is talking to whom.
5. Then decide, with the owners, what to stop.

```
OUT=/media/student/EVIDENCE/live-$(hostname)-$(date -u +%Y%m%dT%H%M%SZ).txt
{ date -u +%FT%TZ; who; last -n 20; ps -eo user,pid,ppid,lstart,cmd; sudo ss -tunap; } > "$OUT"
sha256sum "$OUT"
```

The output goes to a stick of your own, mounted here as EVIDENCE, and never to the suspect machine's disk, since every file written there may overwrite something deleted. The hash of the output file goes into the notes at once.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Write your first three steps for a phone, a laptop and a server.
2. For each, name who decides whether it may be switched off.
3. On your lab machine, run who, last, ps and ss into one file with the time, as above, and hash the file.
4. Repeat the run five minutes later and compare the two files with diff. What changed without you touching anything?

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A phone is found switched on. What comes first?
   <details><summary>Answer</summary>Cut it off from every radio network, so that new data cannot overwrite the old and a remote wipe cannot reach it.</details>
2. Which forensic phase comes after collection?
   <details><summary>Answer</summary>Examination. The order is collection, examination, analysis, reporting.</details>
3. Why not hunt for patient zero first?
   <details><summary>Answer</summary>Because the scope sets the size of the response. Chasing one machine can leave the others running for the attacker.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's four questions frame every case in this part, with scope first. Live data comes before the plug, and the notes start in the first minute. In the next lesson we put the evidence in the order it disappears, and keep a record of every hand it passes through.

## References

1. Kent et al. 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST SP 800-86, August 2006, sections 3.1, 3.1.3, 4.2 and 5.1, https://doi.org/10.6028/NIST.SP.800-86. Accessed 22 December 2026.
2. Ayers et al. 2014, "Guidelines on Mobile Device Forensics," NIST SP 800-101 Revision 1, May 2014, section 4.3, https://doi.org/10.6028/NIST.SP.800-101r1. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
