# 10.2 What disappears first

*Volatility, the order of collection, the chain of custody*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Volatility

Some evidence lasts years. Some lasts until the power goes.

That is where Rahim started.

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

You have seen one of these already.

![ip neigh shows the ARP cache: which addresses this machine spoke to lately. Switch off, and it is gone.](images/addr-07-neigh.png)

*ip neigh shows the ARP cache: which addresses this machine spoke to lately. Switch off, and it is gone.*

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

And one needs an update.

The same RFC lists what not to do.

**RFC 3227: things to avoid**

1. Do not shut down before collection is done.
2. Do not trust the programs on the machine. Bring your own, on protected media.
3. Do not run tools that touch every file, such as tar: they change access times.
4. Careful with the network cable: a disconnect can trigger a wipe.

And reminds us of privacy.

## The chain of custody

From the moment evidence is found, a record follows it.

**The chain of custody: write down**

1. Where, when and by whom it was found and collected.
2. Where, when and by whom it was handled or examined.
3. Who held it, for how long, and how it was stored.
4. Every handover: when, how, and the shipping number.

Why so strict?

## Kinds of copy

Then the disk is copied, in one of three ways.

**Three kinds of copy**

| Kind | What it holds | When |
|---|---|---|
| forensic copy | every bit, onto a wiped drive | rare today |
| forensic image | every bit, in a file: raw dd, E01, AFF | the usual choice |
| logical image | only chosen files and folders | a server that cannot stop |

The last one has a price.

## Your turn

Now plan a collection.

Here is a short check. Which goes first?

First the ARP cache, the table of nearby addresses. After the memory is captured, the machine is what?

Unplugged. Volatile first, plug last, and every hand written down. Next, a forensic copy with hashes.

## Your turn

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

## Sources

- RFC 3227 (BCP 55), Guidelines for Evidence Collection and Archiving (February 2002)
- NIST SP 800-86 (2006), 5.1
- Rahim's incident response programme, session 2.2
