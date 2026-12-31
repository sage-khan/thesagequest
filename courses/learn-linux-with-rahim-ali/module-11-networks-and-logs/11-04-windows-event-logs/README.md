# 11.4 Windows event logs, read on Linux

*The event numbers that tell the story*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 11](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Windows logs

This lesson is about Windows logs, read on Linux. Rahim explained why.

> **Most office computers run Windows, so most incidents leave Windows logs**  
> Rahim's point. An investigator on Linux still has to read them.

Here is where they live.

> **Windows keeps its logs as .evtx files, one file per log**  
> In C:\Windows\System32\winevt\Logs. Event Viewer shows them; Security, Application and System are the three to start with.

Copy them before anyone shuts the machine down.

> **Copy them before the machine is shut down, with a collection tool run from your own drive**  
> Rahim used CyLR, free and open source, which gathers the logs, the registry and the file table onto the USB drive or to another machine.

## Event numbers

These are the numbers worth knowing.

**Event numbers worth knowing**

| Event | Means | Log |
|---|---|---|
| 4624, 4634 | a logon, a logoff | Security |
| 4625 | a failed logon; many of them is guessing | Security |
| 4648 | a logon with credentials named explicitly | Security |
| 4672 | a logon given admin-level rights | Security |
| 4688 | a program started, if that auditing is on | Security |
| 4720 | a user account created | Security |
| 4697, 7045 | a service installed | Security, System |
| 5140 | a network share opened | Security |
| 4769 | a Kerberos service ticket requested (domain controllers) | Security |
| 1102 | the Security log was cleared | Security |

A logon event also says how someone logged on.

**4624: how someone logged on**

| Type | Means |
|---|---|
| 2 | at the keyboard |
| 3 | from the network, for example a shared folder |
| 5 | a service started by Windows |
| 10 | remote desktop |

Put together, they show movement.

> **A type 3 logon with admin rights, from another office machine, is how attackers move sideways**  
> 4624 type 3, then 4672, then a new service make a pattern worth searching for.

And one attack has its own trace.

> **Kerberoasting means asking for service tickets, then cracking them offline**  
> It shows as many 4769 requests from one account. Rahim's slide described it differently; this follows MITRE ATT&CK, T1558.003.

## Reading real attacks

Now we read a few of these logs on Linux.

> **On Linux, python-evtx reads the files; DeepBlueCLI's sample logs give us real attacks to read**  
> DeepBlueCLI is Eric Conrad's tool at SANS, which Rahim showed for large logs. Its samples are shared under the GPL.

First, count.

![Count the event numbers first. One stands out.](images/win-00-ids.png)

*Count the event numbers first. One stands out.*

Here is a password spray.

![Event 4648 from one address, against 41 accounts with a few tries each, is a password spray.](images/win-01-spray.png)

*Event 4648 from one address, against 41 accounts with a few tries each, is a password spray.*

A new account.

![Event 4720 records a new account, IEUser, and the account that made it.](images/win-02-user.png)

*Event 4720 records a new account, IEUser, and the account that made it.*

A new service.

![Event 7045 shows a service with a random name, running a random program.](images/win-03-service.png)

*Event 7045 shows a service with a random name, running a random program.*

And failed logons from the network.

![Event 4625, type 3, counts 3,560 wrong passwords for Administrator, from one address.](images/win-04-logon.png)

*Event 4625, type 3, counts 3,560 wrong passwords for Administrator, from one address.*

One caution.

> **A log only holds what it was told to record**  
> Some events, such as 4688, appear only when that auditing is switched on. Check the policy before you trust a silence.

Collect the logs first, then read them by event number. Next, a small SIEM with rsyslog.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Read a sample .evtx file with python-evtx.
2. Count its event numbers, and find the one that stands out.
3. Find the failed logons of type 3, and note the address they came from.

## Check yourself

1. Hundreds of 4625 events, one or two for each of many accounts. What is it?

   - a power cut
   - a password spray
   - a backup
   - a new printer

   <details><summary>Answer</summary>a password spray. Few tries per account, many accounts.</details>

2. Which events record a new service?

   - 4624 and 4634
   - 4697 and 7045
   - 4720
   - 5140

   <details><summary>Answer</summary>4697 and 7045. 4697 in Security, 7045 in System.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Networks and logs as evidence](../reading/networks-and-logs-as-evidence.md) (reading)

## Sources

- Microsoft Learn: events 4624, 4625, 4672, 4688, 4697, 4720, 4769, 5140; event log location
- MITRE ATT&CK T1558.003
- DeepBlueCLI by Eric Conrad, SANS, GPL-3.0, and its sample logs
- CyLR by Alan Orlikoski and Jason Yegge, GPL-3.0
- Rahim's incident response programme, session 3.4

---

Previous: [11.3 Logs on Linux](../../module-11-networks-and-logs/11-03-logs-on-linux/) · Next: [11.5 A small SIEM with rsyslog](../../module-11-networks-and-logs/11-05-a-small-siem-with-rsyslog/)
