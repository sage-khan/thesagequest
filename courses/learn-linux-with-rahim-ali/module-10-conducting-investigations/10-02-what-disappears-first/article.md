# Volatile First, Plug Last

*An article to go with lesson 10.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Some evidence lasts years. Some lasts until the power goes. Rahim opened this session with exactly that, that not all evidence on a machine lasts the same time. Volatile data is gone when the power goes, and non-volatile data stays on the disk. His session then gave a collection procedure, the chain of custody and three kinds of copy. Its second half walked through FTK Imager, a Windows tool, and that part moves to lesson 10.3, where we do the same work with Linux tools.

## The Order of Volatility

The internet's standards body wrote this down in 2002, in RFC 3227, a Best Current Practice by Dominique Brezinski and Tom Killalea (Brezinski and Killalea 2002) [1]. Its rule is short. "When collecting evidence you should proceed from the volatile to the less volatile," and it gives an example order "for a typical system."

1. registers, cache
2. routing table, arp cache, process table, kernel statistics, memory
3. temporary file systems
4. disk
5. remote logging and monitoring data that is relevant to the system in question
6. physical configuration, network topology
7. archival media

We have met one of these already. In lesson 6.2 we read the ARP cache, which is the table of addresses this machine spoke to lately.

```
ip neigh
```

On our lab machine it held three entries, 10.0.2.2 in state DELAY, 10.0.2.3 as STALE, and fe80::2, marked as a router and also STALE. Switch the machine off and the table is gone, together with the evidence of which machines it was talking to.

## His Procedure

Rahim's procedure for a machine on the scene, in his order, runs as follows.

1. Photograph the machine and the scene.
2. If it is on, leave it on. If it is off, leave it off.
3. Capture the memory.
4. Copy the logs.
5. Then pull the plug, without a shutdown.
6. Photograph the model and serial numbers, of the machine and of the disk.
7. Bag the disk against static, and seal it so that any opening shows.
8. Write down every action, with the time and your name.

Step 5 surprises people. Why pull the plug and not shut down? The RFC gives the reason in its list of things to avoid, "Don't shutdown until you've completed evidence collection. Much evidence may be lost and the attacker may have altered the startup/shutdown scripts/services to destroy evidence" [1]. A shutdown runs scripts, and those scripts belong to whoever controls the machine now. The plug is pulled only after the memory has been captured, which lesson 10.9 does with our own capture.

One step of his needs an update. He said to remove the laptop battery too. Many laptops today have one built in that cannot come out without tools. In that case write it down, and keep the machine powered until the memory is taken. The notes matter more than any single step.

## Things to Avoid

The RFC's list is worth knowing by heart [1].

1. Do not shut down before collection is done.
2. "Don't trust the programs on the system." Bring your own, on protected media.
3. "Don't run programs that modify the access time of all files on the system (e.g., 'tar' or 'xcopy')."
4. Careful with the network cable, since disconnecting "may trigger 'deadman switches' that detect when they're off the net and wipe evidence."

The third point catches many people who mean well. A quick tar of the home folder "to be safe" rewrites the access times of every file it touches, and those times may have been the timeline of the case.

## Privacy

What you collect stays with those allowed to see it. The RFC says to "make sure no information collected along with the evidence you are searching for is available to anyone who would not normally have access to this information," including log files, "which may reveal patterns of user behaviour," and personal data files [1]. It goes further and warns against collecting "from areas you do not normally have reason to access (such as personal file stores) unless you have sufficient indication that there is a real incident." Follow the rules of your company and your country, and have the backing of its procedures in writing before you start.

## What Evidence Must Be

The same RFC lists five properties evidence needs before a court will use it [1].

| Property | What the RFC asks, shortened |
|---|---|
| admissible | it must conform to certain legal rules |
| authentic | it must be possible to positively tie it to the incident |
| complete | it must tell the whole story |
| reliable | nothing about its collection and handling casts doubt |
| believable | it must be readily understandable by a court |

The fourth is where most cases are lost, and it is what the next section protects.

## The Chain of Custody

From the moment evidence is found, a record follows it. You "should be able to clearly describe how the evidence was found, how it was handled and everything that happened to it." The RFC lists what to document [1].

1. Where, when, and by whom the evidence was discovered and collected.
2. Where, when and by whom it was handled or examined.
3. Who had custody of it, during what period, and how it was stored.
4. When it changed custody, when and how the transfer happened, including shipping numbers.

Why so strict? A gap in the chain is a doubt about the evidence. If nobody can say who held the disk on Tuesday, nobody can prove it was not changed on Tuesday. A paper form that travels with the bag is enough for a small team, provided every handover is signed on it.

## Three Kinds of Copy

| Kind | What it holds | When |
|---|---|---|
| forensic copy | every bit, onto a wiped drive | rare today |
| forensic image | every bit, in a file, as raw dd, E01 or AFF | the usual choice |
| logical image | only chosen files and folders | a server that cannot stop |

The last one has a price. NIST's forensic guide says a logical backup "does not capture other data that may be present on the media, such as deleted files or residual data stored in slack space," while a bit stream image is "a bit-for-bit copy of the original media, including free space and slack space" (Kent et al. 2006) [2]. Rahim added hidden partitions to the list of what a logical image misses. Take the full image whenever you are allowed to.

## Exercises

Allow thirty minutes.

1. Write the order in which you would collect from a running Linux server, using the RFC's list, with one command for each of the first three items.
2. Draw up a one-page chain of custody form with the four groups of facts above.
3. Fill it in for a USB stick you hand to a colleague, and have them sign the handover.
4. Run `ip neigh` twice, ten minutes apart, and note what changed.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which goes first, the disk, the ARP cache, archive tapes or photos of the network layout?
   <details><summary>Answer</summary>The ARP cache. It lives in memory and vanishes first.</details>
2. After the memory is captured, the machine is shut down from the menu, rebooted, or unplugged?
   <details><summary>Answer</summary>Unplugged. A shutdown can run scripts that destroy evidence.</details>
3. Why is tar a bad first move on a suspect machine?
   <details><summary>Answer</summary>It changes the access time of every file it reads, and those times may be the timeline of the case.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's procedure and the RFC agree on the order, volatile first and the plug last. They agree on the paperwork as well, since every hand the evidence passes through gets written down. In the next lesson we make a forensic copy and prove it with hashes.

## References

1. Brezinski and Killalea 2002, "Guidelines for Evidence Collection and Archiving," RFC 3227, BCP 55, February 2002, sections 2.1 to 2.4 and 4.1, https://www.rfc-editor.org/rfc/rfc3227. Accessed 22 December 2026.
2. Kent et al. 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST SP 800-86, August 2006, section 4.2.1, https://doi.org/10.6028/NIST.SP.800-86. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
