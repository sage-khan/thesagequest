# 8.5 Closing the doors

*Firewall, bans, sudo rules, AppArmor and an audit trail*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Before you touch anything

This lesson changes the files a system trusts most. So first, Rahim's rule.

> **Rahim's advice was to always copy a config file before you change it**  
> If things go south, you go back. Every step in this lesson changes a file the system trusts.

## The firewall and the bans

Start with the firewall. On Ubuntu, it is ufw.

![ufw, the uncomplicated firewall, is off after install.](images/doors-01-ufw.png)

*ufw, the uncomplicated firewall, is off after install.*

Refuse everything coming in, then open only what you need.

![SSH allowed but rate limited, one address blocked, everything else refused.](images/doors-02-rules.png)

*SSH allowed but rate limited, one address blocked, everything else refused.*

Next, fail2ban.

![fail2ban has a jail for SSH. It counts failed logins in the log and bans the address.](images/doors-03-jail.png)

*fail2ban has a jail for SSH. It counts failed logins in the log and bans the address.*

It reads the log and acts on it. The bans it makes show up in this list.

![A ban we added by hand, to show where it appears.](images/doors-04-ban.png)

*A ban we added by hand, to show where it appears.*

And one check is worth making on every server.

> **Installed is not the same as working. Check that the jail is on**  
> In the case study at the end of this course, fail2ban was installed and never switched on for SSH. fail2ban-client status sshd answers in one line.

## Who may use sudo

Now a sudo rule for an automation account. First, a mistake.

![One missing colon. visudo refuses it.](images/doors-05-bad.png)

*One missing colon. visudo refuses it.*

That check matters.

> **A broken sudo rule can lock every admin out. Check it with visudo first**  
> His class made the file with touch and edited it directly. visudo -cf checks a file before it goes in.

Fixed, and checked again.

![Now it parses.](images/doors-06-good.png)

*Now it parses.*

We install it with a name ending in dot conf.

![Installed as deploy.conf, read-only, owned by root. And sudo ignores it.](images/doors-07-dot.png)

*Installed as deploy.conf, read-only, owned by root. And sudo ignores it.*

Does it work? Rename it, and ask again.

![Without the dot, the one command is allowed.](images/doors-08-nodot.png)

*Without the dot, the one command is allowed.*

This is written in the manual.

> **sudo skips files in sudoers.d whose names contain a dot**  
> So editor backups never become rules. It also means a rule named .conf never works, and nothing warns you.

And keep the rule narrow.

> **Give a tool account one command, not all of them**  
> "NOPASSWD: ALL" for an automation user is a root password nobody has to type. MITRE ATT&CK names that rule as a weak setting attackers abuse.

One more correction from his notes.

> **His notes said 755 for everything on deployment. Folders 755, files 644**  
> 755 on a file makes it a program anyone may run. Lesson 7.4 showed the defaults.

## Fences and a trail

AppArmor keeps each program inside a fence of rules.

![AppArmor profiles fence programs in. Some programs we met earlier in the course.](images/doors-09-apparmor.png)

*AppArmor profiles fence programs in. Some programs we met earlier in the course.*

Several of them we have met in this course. A profile runs in one of two modes.

**Two AppArmor modes**

| Mode | What happens |
|---|---|
| enforce | a forbidden action is blocked and logged |
| complain | it is only logged, for testing a profile |

Then the audit trail. One rule watches the account file.

![Watch every write to /etc/passwd, under the key passwd.](images/doors-10-rule.png)

*Watch every write to /etc/passwd, under the key passwd.*

We add a user, and ask the audit log.

![Which program changed it, and the login it came from.](images/doors-11-ausearch.png)

*Which program changed it, and the login it came from.*

One field matters most.

> **auid is the account that logged in. It stays the same through sudo**  
> That is what makes the audit log useful after an incident, because sudo changes uid, not auid.

And keep the system updated.

![Updates waiting, and automatic security updates on.](images/doors-12-updates.png)

*Updates waiting, and automatic security updates on.*

Each door answers something attackers do.

**What each door is for**

| Attackers try | ATT&CK | Door |
|---|---|---|
| guessing passwords | T1110 | ufw limit, fail2ban |
| using a loose sudo rule | T1548.003 | visudo, one command |
| switching the firewall off | T1686 | auditd, alerts |

In our lab, we removed it all again.

![All removed again, sudo locked.](images/doors-13-clean.png)

*All removed again, sudo locked.*

Close what you do not need, check what you closed, and keep a trail. Next, the final project.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Turn on ufw with SSH limited, and read the rules back.
2. Write a sudo rule for one command, check it with visudo -cf, install it with mode 0440.
3. Watch /etc/passwd with auditd, add a user, and find the event with ausearch.

## Check yourself

1. You save a sudo rule as /etc/sudoers.d/web.conf. What happens?

   - it works
   - sudo skips it
   - sudo stops working
   - it is merged into sudoers

   <details><summary>Answer</summary>sudo skips it. Files whose names contain a dot are skipped.</details>

2. In an audit record, which field shows who logged in, even after sudo?

   - uid
   - auid
   - pid
   - exe

   <details><summary>Answer</summary>auid. auid, the audit user id, stays with the login.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- ufw(8), jail.conf(5), fail2ban-client(1), auditctl(8), ausearch(8), aa-status(8), sudoers(5) and visudo(8), Ubuntu 26.04; sudo-rs sudoers(5)
- Ubuntu Server documentation: AppArmor, firewalls
- MITRE ATT&CK T1110, T1548.003, T1686

---

Previous: [8.4 Building a small cluster](../../module-8-containers-automation-cluster/8-04-building-a-small-cluster/) · Next: [8.6 The final project](../../module-8-containers-automation-cluster/8-06-the-final-project/)
