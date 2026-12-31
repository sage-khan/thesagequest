# Reading Windows by the Number

*An article to go with lesson 11.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Most office computers run Windows, so most incidents leave Windows logs. Rahim made that point in the second half of his session on log analysis, and an investigator who works on Linux still has to read those logs. Windows writes events with numbers, and a handful of numbers tell most of the story. On our lab machine, Ubuntu 26.04.1, we read four public sample logs of real attacks with python-evtx, and count.

## Where Windows Keeps Them

Windows keeps its logs as .evtx files, one file per log, in %SystemRoot%\System32\winevt\Logs, the folder Microsoft names as "the default folder ... that stores the Event Viewer logs" (Microsoft, event log location) [1]. Event Viewer shows them. Security, Application and System are the three to start with.

Copy them before anyone shuts the machine down, with a collection tool run from your own drive. Rahim used CyLR, "Live Response Collection tool by Alan Orlikoski and Jason Yegge," free and open source under the GPL (Orlikoski and Yegge, CyLR README) [2]. Its default list takes the whole winevt\Logs folder, the registry hives under System32\config such as SAM, SOFTWARE and SECURITY, and the file table %SYSTEMDRIVE%\$MFT. It packs them into a zip file, and it can send the archive to an SFTP destination, which keeps the suspect disk out of the copy.

## The Numbers Worth Knowing

| Event | Means | Log |
|---|---|---|
| 4624, 4634 | an account logged on, a logon session ended | Security |
| 4625 | an account failed to log on, and many of them is guessing | Security |
| 4648 | a logon was attempted using explicit credentials | Security |
| 4672 | special privileges were assigned to a new logon | Security |
| 4688 | a new process started, if that auditing is on | Security |
| 4720 | a user account was created | Security |
| 4697, 7045 | a service was installed | Security, System |
| 5140 | a network share was accessed | Security |
| 4769 | a Kerberos service ticket was requested, on domain controllers | Security |
| 1102 | the Security log was cleared | Security |

Two rows need a word. 4648 is generated "when a process attempts an account logon by explicitly specifying that account's credentials," which happens "most commonly ... in batch-type configurations such as scheduled tasks, or when using the 'RUNAS' command" (Microsoft, event 4648) [3]. The credentials are named explicitly, typed or not. And 4769 "generates only on domain controllers" (Microsoft, event 4769) [4], so you look for it on the domain controller, not on the workstation.

A logon event also says how someone logged on. Microsoft's table for 4624 gives the types (Microsoft, event 4624) [5].

| Type | Name | Meaning |
|---|---|---|
| 2 | Interactive | "A user logged on to this computer." |
| 3 | Network | "A user or computer logged on to this computer from the network." |
| 5 | Service | "The Service Control Manager started a service." |
| 10 | RemoteInteractive | logged on remotely "using Terminal Services or Remote Desktop" |

Put together, they show movement. A type 3 logon from another office machine, then a 4672 with special privileges, then a new service, is a pattern worth searching for, because it is how attackers move sideways.

## Kerberoasting, Corrected

Rahim's slide described Kerberoasting as using the ticket-granting ticket for elevated privileges. MITRE describes something else. An attacker with a valid ticket-granting ticket "may request one or more Kerberos ticket-granting service (TGS) service tickets for any SPN from a domain controller," and parts of those tickets may be encrypted so that they are "vulnerable to offline Brute Force attacks that may expose plaintext credentials" (MITRE ATT&CK, T1558.003) [6]. The attack is a request for service tickets followed by cracking at home, and it shows as many 4769 events from one account on a domain controller.

## The Tools

python-evtx is "a pure Python parser for recent Windows Event Log files (those with the file extension '.evtx')," and it lets you "review the event logs of Windows 7 systems from a Mac or Linux workstation" (Ballenthin, python-evtx README) [7]. Its script evtx_dump.py "transforms the binary XML into a human readable ASCII XML format." It is licensed under Apache 2.0.

The logs come from DeepBlueCLI, Eric Conrad's tool for large logs that Rahim showed, published by the SANS Blue Team under the GPL. Its README notes that the sample EVTX files "contain command-line logs of malicious attacks, among other artifacts" and that "EVTX files are not harmful" (Conrad, DeepBlueCLI README) [8]. We took four of them, checked each hash against GitHub, and turned each into XML.

```
evtx_dump.py password-spray.evtx > spray.xml
```

## Count First

```
for f in *.xml; do echo "== $f"; grep -o '<EventID[^<]*' $f | cut -d'>' -f2 | sort | uniq -c; done
```

| Sample | Events |
|---|---|
| guessing.xml | 3,561 of 4625 |
| newuser.xml | one 4720, one 4728, two 4732 |
| psexec.xml | one 104, one 7009, three 7036, two 7045 |
| spray.xml | one 1102, 294 of 4648 |

Counting the numbers first is the fastest way into a log. In each sample, one number stands out.

## A Password Spray

```
grep -o 'TargetUserName">[^<]*' spray.xml | sort -u | wc -l; grep -o 'IpAddress">[^<]*' spray.xml | sort | uniq -c
```

The 294 events of type 4648 named 41 different target accounts, one of them 14 times and most of the others 7, and all 294 came from one address, 172.16.144.128. A few tries against many accounts, from one place, is a password spray. It stays under the lockout limit of each account, which is the whole idea. DeepBlueCLI lists "password spraying via explicit credentials" among its detections [8]. The single 1102 in the same file is the one Microsoft says "generates every time Windows Security audit log was cleared" (Microsoft, event 1102) [11], and a cleared log is a finding in itself.

## A New Account, a New Service

The 4720 in the new-user sample named the account IEUser and the account that made it, at 2013-10-23 16:22:39 on a computer called IE8Win7. The 4728 and 4732 beside it record the account being added to groups, a global one and a local one.

The psexec sample's System log held two 7045 events, written at 2016-09-21 03:41:02 and 03:41:13. The first installed a service with a random name of sixteen letters, running a program with a random name from %SYSTEMROOT%, as LocalSystem. The second ran cmd.exe to echo a word into a named pipe. Random names and a service that runs as LocalSystem are what DeepBlueCLI calls "suspicious service creation" [8]. Event 4697, "when new service was installed in the system" (Microsoft, event 4697) [9], records the same thing in the Security log when that auditing is on.

## Guessing from the Network

```
grep -o 'LogonType">[^<]*\|IpAddress">[^<]*\|TargetUserName">[^<]*' guessing.xml | sort | uniq -c | sort -rn
```

All 3,561 failures were type 3, from the network, and all from one address, 192.168.198.149. 3,560 of them were for Administrator. The first came at 2016-09-19 16:50:06 and the last at 16:52:49, 163 seconds later, about 22 guesses a second. No person types that fast. The samples hold no 4624, so they do not say whether the guessing ever worked, and that question goes to the next log you collect.

## A Silence Is Not Proof

A log only holds what it was told to record. Event 4688 belongs to the subcategory Audit Process Creation, and its command line appears only when the policy "Include command line in process creation events" is enabled (Microsoft, event 4688) [10]. Check the audit policy before you trust a silence.

## Exercises

Allow forty minutes, on Linux.

1. Install python-evtx, and convert one of DeepBlueCLI's sample logs with evtx_dump.py.
2. Count its event numbers, and find the one that stands out.
3. Find the failed logons of type 3, and note the address and the time of the first and last one.
4. Work out how many guesses a second that is.
5. Write down which events would tell you whether the guessing succeeded.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Hundreds of failed logons, one or two for each of many accounts. What is it?
   <details><summary>Answer</summary>A password spray, few tries per account across many accounts.</details>
2. Which events record a new service?
   <details><summary>Answer</summary>4697 in the Security log and 7045 in the System log.</details>
3. Where do you look for Kerberoasting?
   <details><summary>Answer</summary>Many 4769 events from one account, on a domain controller.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's order for Windows is the same as for Linux. Collect the logs first, with a tool from your own drive, then read them by event number, and check the audit policy before you read anything into what is missing. In the next lesson we build a small SIEM with rsyslog, so that the logs of many machines land in one place.

## References

1. Microsoft, "How to move Event Viewer log files to another location," Microsoft Learn, https://learn.microsoft.com/en-us/troubleshoot/windows-server/application-management/move-event-viewer-log-files. Accessed 22 December 2026.
2. Orlikoski and Yegge, "CyLR," README, https://github.com/orlikoski/CyLR. Accessed 22 December 2026.
3. Microsoft, "4648(S): A logon was attempted using explicit credentials," Microsoft Learn, https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4648. Accessed 28 December 2026.
4. Microsoft, "4769(S, F): A Kerberos service ticket was requested," Microsoft Learn, https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4769. Accessed 22 December 2026.
5. Microsoft, "4624(S): An account was successfully logged on," Microsoft Learn, https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4624. Accessed 22 December 2026.
6. MITRE ATT&CK, "Steal or Forge Kerberos Tickets: Kerberoasting, T1558.003," https://attack.mitre.org/techniques/T1558/003/. Accessed 22 December 2026.
7. Ballenthin, W., "python-evtx," README, https://github.com/williballenthin/python-evtx. Accessed 28 December 2026.
8. Conrad, E., "DeepBlueCLI," README, SANS Blue Team, https://github.com/sans-blue-team/DeepBlueCLI. Accessed 22 December 2026.
9. Microsoft, "4697(S): A service was installed in the system," Microsoft Learn, https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4697. Accessed 22 December 2026.
10. Microsoft, "4688(S): A new process has been created," Microsoft Learn, https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-4688. Accessed 22 December 2026.
11. Microsoft, "1102(S): The audit log was cleared," Microsoft Learn, https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/auditing/event-1102. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
