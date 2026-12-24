# 8.5 Closing the doors

*Firewall, bans, sudo rules, AppArmor and an audit trail*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Before you touch anything

This lesson changes the files a system trusts most.

So first, Rahim's rule.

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

## Who may use sudo

Now a sudo rule for an automation account. First, a mistake.

![One missing colon. visudo refuses it.](images/doors-05-bad.png)

*One missing colon. visudo refuses it.*

That check matters.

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

And keep the rule narrow.

One more correction from his notes.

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

## Your turn

Now close the doors on a machine of your own.

A short check. You save a sudo rule as web dot conf. What happens?

sudo skips that file, because the name has a dot. Which field shows who logged in, even after sudo?

It is the auid field, which keeps the login user. Close what you do not need, check what you closed, and keep a trail. Next, the final project.

## Your turn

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

## Sources

- ufw(8), jail.conf(5), fail2ban-client(1), auditctl(8), ausearch(8), aa-status(8), sudoers(5) and visudo(8), Ubuntu 26.04; sudo-rs sudoers(5)
- Ubuntu Server documentation: AppArmor, firewalls
- MITRE ATT&CK T1110, T1548.003, T1686
