# 12.4 Windows for the investigator

*Where Windows keeps its records, read from Linux*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 12](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The Windows disk

This lesson is about Windows, for the investigator. Linux is a good place to read it from.

> **Many of the computers you are handed will run Windows. Linux reads their evidence well**  
> Work on a copy of the disk, mounted read-only, as in lessons 10.3 and 10.7.

Start with where things are kept.

**Where to look on a Windows disk**

| Folder or file | Holds |
|---|---|
| Users\<name> | each user's files, and their own registry file |
| Windows\System32\config | the system's registry files |
| Windows\System32\winevt\Logs | the event logs, lesson 11.4 |
| Windows\inf\setupapi.dev.log | every device installed, with times |
| hiberfil.sys, pagefile.sys | memory written to disk, lesson 10.9 |

## The registry

Then the registry.

> **The registry is Windows' settings database, kept in a few files called hives**  
> Rahim's assessment asked about them. Settings, accounts, programs and devices all leave entries there.

It is a handful of files.

**The hives**

| Hive | File | Look for |
|---|---|---|
| SAM | config\SAM | local accounts |
| SECURITY | config\SECURITY | security policy |
| SOFTWARE | config\SOFTWARE | installed programs |
| SYSTEM | config\SYSTEM | services, hardware, USB devices |
| the user's | Users\<name>\NTUSER.DAT | what that person opened and ran |

And each has a companion.

> **Copy each hive together with its .log files**  
> Microsoft describes the .log file as a record of changes to the hive's keys and values, so take it along.

Linux has tools to read them.

**Reading hives on Linux**

| Tool | Does |
|---|---|
| hivexsh | opens a hive like a folder tree: cd into keys, ls, lsval |
| RegRipper | runs ready-made plugins over a hive and writes a report |

## USB history

One question comes up again and again. Which USB sticks were used?

> **Windows notes when each new device is installed, in setupapi.dev.log**  
> The SYSTEM hive keeps the devices themselves. Together they give the first time a stick was plugged in.

A device names itself in parts.

**How a USB device names itself**

| Part | Meaning |
|---|---|
| VID | vendor number, assigned to the maker |
| PID | product number, chosen by the maker |
| REV | revision |
| serial | often unique to the one stick; it ties a device to a computer |

Now on the lab machine.

> **On the lab machine, we plug in a virtual stick with serial number STICK7731, then pull it out**  
> Linux keeps the same story in its kernel log.

Before the stick goes in.

![Before, there is only the machine's own disk.](images/usb-00-before.png)

*Before, there is only the machine's own disk.*

Plug it in, and read the kernel log.

![The kernel sees a new USB device, with its vendor and product numbers. Its maker, its product name, and the serial number. And the disk it becomes.](images/usb-01-kernel.png)

*The kernel sees a new USB device, with its vendor and product numbers. Its maker, its product name, and the serial number. And the disk it becomes.*

The disk list agrees.

![A second disk, on USB, serial STICK7731.](images/usb-02-lsblk.png)

*A second disk, on USB, serial STICK7731.*

The udev messages say the same thing.

![udev keeps the same details for the running system.](images/usb-03-udev.png)

*udev keeps the same details for the running system.*

Now we pull the stick out of the machine.

![Once pulled out, the disk is gone. The log records the moment it left.](images/usb-04-gone.png)

*Once pulled out, the disk is gone. The log records the moment it left.*

The record stays while the journal keeps it.

![Every serial number seen since this boot; add -b all for older ones.](images/usb-05-history.png)

*Every serial number seen since this boot; add -b all for older ones.*

Then clean up.

![sudo locked again.](images/usb-06-clean.png)

*sudo locked again.*

Side by side, the two systems answer the same questions.

**The same questions, two systems**

| Question | Windows | Linux |
|---|---|---|
| which devices? | setupapi.dev.log, SYSTEM hive | kernel log, journal |
| what happened? | event logs | journal, auth.log |
| what did the user do? | NTUSER.DAT | shell history, recent files |
| how is it set up? | the registry | text files in /etc |

Windows and Linux record the same events, in different places. Next, Linux for the investigator.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Attach a USB stick, or a virtual one, to a Linux machine.
2. Find its vendor, product and serial number in the kernel log.
3. Remove it, and find both moments in the journal afterwards.

## Check yourself

1. Which hive is kept once for each user?

   - SAM
   - SYSTEM
   - NTUSER.DAT
   - SOFTWARE

   <details><summary>Answer</summary>NTUSER.DAT. It sits in the user's own folder.</details>

2. Where does Linux record that the USB stick was plugged in?

   - the kernel log
   - /etc/fstab
   - the bash history
   - nowhere

   <details><summary>Answer</summary>the kernel log. With vendor, product and serial.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Microsoft Learn: Registry hives
- Microsoft Learn: SetupAPI text logs; Standard USB identifiers
- hivexsh manual (libhivex); RegRipper 3.0
- Rahim's incident response programme, pre-training assessment

---

Previous: [12.3 Writing the report](../../module-12-threats-email-reports-systems/12-03-writing-the-report/) · Next: [12.5 Linux for the investigator](../../module-12-threats-email-reports-systems/12-05-linux-for-the-investigator/)
