# 10.2 What disappears first

*Volatility, the order of collection, the chain of custody*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Volatility

Some evidence lasts years. Some lasts until the power goes. That is where Rahim started.

> **Not all evidence on a machine lasts the same time**  
> Rahim's opening. Volatile data is gone when the power goes. Non-volatile data stays on the disk.

An internet best practice gives the order.

**RFC 3227: an example order of volatility**

| First | What |
|---|---|
| 1 | processor registers and cache |
| 2 | routing table, ARP cache, process table, kernel statistics, memory |
| 3 | temporary file systems |
| 4 | the disk |
| 5 | remote logs and monitoring |
| 6 | physical setup and network layout |
| 7 | archive media |

So the rule is simple.

> **Collect from the most volatile to the least**  
> RFC 3227, a best practice of the internet's standards body since 2002.

You have seen one of these already.

![ip neigh shows the ARP cache, the addresses this machine spoke to lately. Switch off, and it is gone.](images/addr-07-neigh.png)

*ip neigh shows the ARP cache, the addresses this machine spoke to lately. Switch off, and it is gone.*

## Collection, step by step

He gave a procedure.

**His collection procedure, in order**

1. Photograph the machine and the scene.
2. If it is on, leave it on. If it is off, leave it off.
3. Capture the memory.
4. Copy the logs.
5. Then pull the plug, not a shutdown.
6. Photograph the model and serial numbers, of the machine and the disk.
7. Bag the disk against static, and seal it so opening shows.
8. Write down every action, with the time and your name.

One step surprises people.

> **Why pull the plug and not shut down? A shutdown runs scripts, and an attacker may have changed them**  
> RFC 3227 warns that they can be set to destroy evidence. But the plug is pulled only after the memory is captured.

And one needs an update.

> **His step said to remove the laptop battery too. Many laptops today have one built in**  
> If it cannot come out, write that down. The notes matter more than any single step.

The same RFC lists what not to do.

**RFC 3227: things to avoid**

1. Do not shut down before collection is done.
2. Do not trust the programs on the machine. Bring your own, on protected media.
3. Do not run tools that touch every file, such as tar, because they change access times.
4. Be careful with the network cable, as a disconnect can trigger a wipe.

And reminds us of privacy.

> **What you collect stays with those allowed to see it**  
> RFC 3227 reminds us that logs show how people behave, and disks hold personal files. Follow the rules of your company and your country.

## The chain of custody

From the moment evidence is found, a record follows it.

**The chain of custody: write down**

1. Where, when and by whom it was found and collected.
2. Where, when and by whom it was handled or examined.
3. Who held it, for how long, and how it was stored.
4. Every handover is recorded with when, how, and the shipping number.

Why so strict?

> **A gap in the chain is a doubt about the evidence**  
> If nobody can say who held the disk on Tuesday, nobody can prove it was not changed on Tuesday.

## Kinds of copy

Then the disk is copied, in one of three ways.

**Three kinds of copy**

| Kind | What it holds | When |
|---|---|---|
| forensic copy | every bit, onto a wiped drive | rare today |
| forensic image | every bit, in a file: raw dd, E01, AFF | the usual choice |
| logical image | only chosen files and folders | a server that cannot stop |

The last one has a price.

> **A logical image misses deleted files, free space and hidden partitions**  
> Rahim's point. Take the full image whenever you are allowed to.

Volatile first, plug last, and every hand written down. Next, a forensic copy with hashes.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write the order in which you would collect from a running Linux server, using the RFC list.
2. Draw up a one-page chain of custody form.
3. Fill it in for a USB stick you hand to a colleague.

## Check yourself

1. Which goes first?

   - the disk
   - the ARP cache
   - archive tapes
   - photos of the network layout

   <details><summary>Answer</summary>the ARP cache. It lives in memory and vanishes first.</details>

2. After the memory is captured, the machine is...

   - shut down from the menu
   - rebooted
   - unplugged
   - left for a week

   <details><summary>Answer</summary>unplugged. A shutdown can run scripts that destroy evidence.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Evidence, from the first look to a clean machine](../reading/evidence-from-scene-to-clean-machine.md) (reading)

## Sources

- RFC 3227 (BCP 55), Guidelines for Evidence Collection and Archiving (February 2002)
- NIST SP 800-86 (2006), 5.1
- Rahim's incident response programme, session 2.2

---

Previous: [10.1 Where to start](../../module-10-conducting-investigations/10-01-where-to-start/) · Next: [10.3 A forensic copy](../../module-10-conducting-investigations/10-03-a-forensic-copy/)
