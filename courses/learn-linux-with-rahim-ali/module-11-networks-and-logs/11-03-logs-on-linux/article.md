# Finding Our Own Tracks

*An article to go with lesson 11.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Logs answer three questions in every incident, who logged in, what ran and what changed. Rahim's session on log analysis covered both Linux and Windows, and this lesson takes its Linux half. The Windows half, with his collection tool, follows in lesson 11.4. On our lab machine, Ubuntu 26.04.1, we break in a little ourselves and then go looking for our own tracks.

## The Work Starts Before the Incident

Decide what to log, and for how long, before anything happens. Rahim's view was that the incident team should help write the logging policy, because they know which logs answer which questions.

He also listed what makes logs hold up later, when someone questions them.

| Point | Why |
|---|---|
| logging is normal business | written in the policy, not switched on to watch one person |
| written at the time | automatic logs are made as things happen |
| consistent and complete | the same everywhere, not here and there |
| a named custodian | someone who can explain how the logs are made |
| failures written down | a gap with a reason is better than an unexplained gap |

His warning came next. Logs on a machine that was broken into may have been changed. Copy them off early, hash the copies, and keep a chain of custody for each copy, as for any evidence in lesson 10.2. Sending logs to another machine as they are written is better still, and lesson 11.5 builds exactly that.

## Where to Look on Ubuntu

| Question | Where |
|---|---|
| who logged in, who failed | /var/log/auth.log, and last from the package wtmpdb |
| what ran with sudo | auth.log, where each sudo line names the command |
| what services did | journalctl -u name |
| what changed | find, against a marker file or a time |

## Making Tracks

First a marker, so that later we can ask what changed after it.

```
touch /tmp/mark
```

Then the intrusion, in four small steps. We typed a wrong sudo password, made a new user called backupsvc, added a scheduled job, and installed a service that starts at boot. All of it was made up for the lab, and all of it removed afterwards.

## The Failed Password

```
grep -a 'sudo' /var/log/auth.log | grep -a 'authentication failure\|incorrect password' | tail -2 | cut -c1-150
```

The last line read `2026-12-22T13:37:34.692400+05:00 linux-lab sudo: pam_unix(sudo:auth): authentication failure; logname=student uid=1000 euid=0`, and so on. It is logged to the microsecond, with the time zone attached. The line comes from PAM, the login library, and not from sudo itself. Ubuntu 26.04 uses sudo-rs, and its notes say that "logging is always done via syslog" and that its log_denied setting is ignored, because "denied invocations are not logged" (Trifecta Tech Foundation, sudo-rs README) [1]. A command refused by the rules leaves no line of its own, then, while a wrong password does, through PAM.

## Every Command Run with sudo

```
grep -a 'COMMAND=' /var/log/auth.log | tail -5 | cut -c1-150
```

Each line gave the time, the user student, the terminal, the working folder /home/student, the target user root and the full command, from /usr/sbin/useradd -m -c backup service backupsvc to /usr/bin/systemctl enable lab-update.service. sudo-rs "logs both successful and unsuccessful attempts (as well as errors)" to syslog by default (Trifecta Tech Foundation, sudoers(5)) [2], and on Ubuntu those lines land in auth.log.

## The New User

```
grep -a 'useradd' /var/log/auth.log | tail -3 | cut -c1-150; getent passwd backupsvc
```

useradd wrote its own two lines at 13:40:05, "new group: name=backupsvc, GID=1001" and "new user: name=backupsvc, UID=1001, GID=1001, home=/home/backupsvc, shell=/bin/sh." getent showed the account in /etc/passwd with the comment "backup service." A friendly comment is exactly what an intruder would choose.

## The Scheduled Job

```
crontab -l | tail -1; journalctl -u cron --since '-20min' --no-pager -o short-iso | grep -a REPLACE | tail -1
```

The crontab ended with */5 * * * * /bin/true # lab-job, a job every five minutes. The journal gave no REPLACE line for it on our machine. We did not depend on that line, because the changed crontab file shows up in the search for changed files below.

## The New Service

```
systemctl list-unit-files --state=enabled --no-pager | grep lab-
journalctl --since '-20min' --no-pager -o short-iso | grep -a 'lab-update\|Created symlink' | tail -2
```

lab-update.service was listed as enabled. The journal held the two sudo lines that made it, the tee into /etc/systemd/system/lab-update.service at 13:40:05 and the systemctl enable at 13:40:08. -u is the switch to remember for a single service, since it will "show messages for the specified systemd unit" (systemd, journalctl(1)) [3].

## Everything That Changed

```
sudo find /etc /var/spool/cron -newer /tmp/mark -type f 2>/dev/null | sort
```

-newer matches a file whose "last data modification ... is more recent than that of the last data modification of the reference file" (GNU findutils, find(1)) [4]. The list held /etc/group, /etc/gshadow, /etc/passwd, /etc/shadow, /etc/subgid and /etc/subuid for the user, /etc/systemd/system/lab-update.service for the service, and /var/spool/cron/crontabs/student for the job. All three of our tracks, in one list.

Those three are the easy ways back in. A new user, a scheduled job and a service that starts at boot are worth checking on every machine you investigate, as lessons 4.7 and 5.4 showed.

## Who Logged In?

The old tool for that question is last. On this Ubuntu it was not even installed.

```
last -n 4
```

The shell answered "Command 'last' not found, but can be installed with: sudo apt install wtmpdb." wtmpdb replaces the old wtmp file with a database at /var/log/wtmp.db, and its manual says it "is year 2038-safe and uses sqlite3 to store the information" (wtmpdb, last(1)) [5]. Until it is installed, the sign-ins are in auth.log and the journal.

## Copy the Logs Off

```
mkdir -p ~/case && sudo cp /var/log/auth.log ~/case/ && sudo journalctl --since '-30min' -o short-iso --no-pager > ~/case/journal.txt
sudo chown -R student: ~/case; cd ~/case; sha256sum *; date -Is
```

The hash of auth.log began 3a9798a54ea597a5032c and that of journal.txt ad8f29d877e7c6067755, and date gave the time of the copy, 2026-12-22T13:44:46+05:00, for the notes. On a real case the copy goes to your own drive, never into the suspect's home folder. On the lab it stays on the machine only because the lab is ours.

Then we cleaned up. id said "no such user" for backupsvc, systemctl found no lab-update, crontab held no lab-job, the case folder was gone and sudo was locked.

## Exercises

Allow forty minutes, in a virtual machine.

1. Touch a marker file in /tmp.
2. Type one wrong sudo password, then add a user, a cron job and a service that is enabled at boot.
3. Find each one in auth.log, in the journal and with find -newer.
4. Copy auth.log and an export of the journal to a folder, hash them, and note the time.
5. Remove the user, the job and the service, and check that each is gone.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Where does Ubuntu record each command run with sudo?
   <details><summary>Answer</summary>In /var/log/auth.log, one line per command, with the user, the folder and the full command.</details>
2. Why copy logs off a machine that was broken into, and early?
   <details><summary>Answer</summary>The intruder may change or delete them. Copy, hash, and keep the chain of custody.</details>
3. Which three changes give an intruder an easy way back in?
   <details><summary>Answer</summary>A new user, a scheduled job and a service that starts at boot.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's method is short. Mark the time, follow the tracks, and copy the logs off before anyone can touch them. In the next lesson we read Windows event logs, on Linux.

## References

1. Trifecta Tech Foundation, "sudo-rs," README, https://github.com/trifectatechfoundation/sudo-rs. Accessed 22 December 2026.
2. Trifecta Tech Foundation, "sudoers(5)," sudo-rs documentation, https://github.com/trifectatechfoundation/sudo-rs. Accessed 22 December 2026.
3. systemd, "journalctl(1): print log entries from the systemd journal," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/journalctl.1.html. Accessed 21 December 2026.
4. GNU findutils, "find(1): search for files in a directory hierarchy," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/find.1.html. Accessed 21 December 2026.
5. wtmpdb, "last(1)," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/last.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
