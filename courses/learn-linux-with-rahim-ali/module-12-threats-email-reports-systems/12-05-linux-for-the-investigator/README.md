# 12.5 Linux for the investigator

*Where Linux keeps its evidence, and where you learned it*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 12](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## One page

This lesson is about Linux, for the investigator. None of it is new.

> **You have already met every place Linux keeps its evidence. Here they are on one page**  
> Each row names the lesson to go back to.

First, the order of work.

> **Collect what disappears first, such as memory, connections and processes. Then the disk**  
> Rahim's order, lesson 10.2. A reboot loses the first three.

Who was on the machine.

**Who**

| Look at | Shows | Lesson |
|---|---|---|
| /etc/passwd, /etc/shadow | accounts, and when passwords changed | 2.5 |
| groups, sudo | who can act as root | 2.7 |
| last, from wtmpdb | logins, from where | 5.5, 11.3 |
| /var/log/auth.log | logins, failures, sudo | 11.3 |

What ran.

**What ran**

| Look at | Shows | Lesson |
|---|---|---|
| ~/.bash_history | commands typed, if kept | 3.8 |
| journalctl -u | one service's story | 4.7, 11.3 |
| ps, /proc | what runs now | 4.6 |
| /var/log/dpkg.log | packages added and removed | 3.1 |

How someone might come back.

**Ways back in**

| Look at | Shows | Lesson |
|---|---|---|
| new users | an account nobody asked for | 11.3 |
| crontab, timers | jobs that run by themselves | 5.4 |
| systemd services | programs started at boot | 4.7, 11.3 |
| ~/.ssh/authorized_keys | a key that logs in without a password | 5.6 |
| ~/.config/autostart | programs started at login | 12.1 |

What crossed the network.

**The network**

| Look at | Shows | Lesson |
|---|---|---|
| ss | connections and listening ports | 6.3 |
| tcpdump, tshark | the traffic itself | 6.5, 11.2 |
| /etc/resolv.conf | who answers name lookups | 6.3 |
| firewall and its log | what was let in or stopped | 8.5 |

And the files themselves.

**Files and copies**

| Look at | Shows | Lesson |
|---|---|---|
| find -newer | what changed since a moment | 3.9, 11.3 |
| file times | and how easily they are changed | 10.8 |
| auditd | who touched a watched file | 8.5 |
| an image with hashes | a copy that can be proven | 10.3 |
| a memory capture | what was never on disk | 10.9 |
| the kernel log | USB devices, by serial | 12.4 |

Whatever you run, keep the output.

> **Run every command on a copy where you can, and save each output with its hash**  
> In lesson 12.3, the report is built from those files.

Every lesson so far was also a lesson in where to look. Next, imaging a disk on Linux.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write a script that runs the commands from this lesson.
2. It saves each output to its own file in a case folder, with the time in UTC.
3. It ends by hashing every file. Run it, and check the hashes on another machine.

## Check yourself

1. Where would you look for a key that lets an attacker log in without a password?

   - /etc/resolv.conf
   - ~/.ssh/authorized_keys
   - /var/log/dpkg.log
   - /proc

   <details><summary>Answer</summary>~/.ssh/authorized_keys. Lesson 5.6.</details>

2. What do you collect first?

   - the disk image
   - memory
   - the printed report
   - the bash history

   <details><summary>Answer</summary>memory. It disappears first.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- The lessons of this course, Modules 1 to 12
- Rahim's incident response programme

---

Previous: [12.4 Windows for the investigator](../../module-12-threats-email-reports-systems/12-04-windows-for-the-investigator/) · Next: [13.1 Imaging a disk on Linux](../../module-13-forensics-and-the-final-case/13-01-imaging-a-disk-on-linux/)
