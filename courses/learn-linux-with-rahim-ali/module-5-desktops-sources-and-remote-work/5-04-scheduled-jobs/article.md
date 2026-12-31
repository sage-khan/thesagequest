# Let the Machine Keep the Time

*An article to go with lesson 5.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim gave cron only a few minutes in class, then turned it into homework. His question was a practical one. How do we make a server do a job on its own, at a set time, while nobody is logged in? On a modern Ubuntu the answer comes in two parts, cron for your own jobs and systemd timers for the jobs the system runs itself.

## A Table of Jobs

cron runs your commands at the times you set. Every user can have a crontab, a table of jobs and their times.

```
crontab -l
```

Our student on the lab machine had none yet, and cron said so. Each line of the table holds five time fields and then the command.

| Field | Values |
|---|---|
| minute | 0 to 59 |
| hour | 0 to 23 |
| day of month | 1 to 31 |
| month | 1 to 12 |
| day of week | 0 to 7, both 0 and 7 are Sunday |

The manual gives the same table, with "day of week 0-7 (0 or 7 is Sunday, or use names)," and adds that a field may hold an asterisk, "which always stands for "first-last"" (cron, crontab(5)) [1]. So read a line from left to right.

| Line | Runs |
|---|---|
| `* * * * *` | every minute |
| `*/5 * * * *` | every five minutes |
| `30 2 * * *` | every day at 02:30 |
| `0 9 * * 1` | every Monday at 09:00 |

His notes point to crontab.guru for checking a line before you trust it, which is a good habit. Minute comes first, and that is the field people get wrong most.

## A Job Every Minute

Like his assignment, we let cron run a script, a one-line one that appends the time to a file.

```
mkdir -p ~/bin
printf '#!/bin/bash\ndate >> ~/ticks.txt\n' > ~/bin/tick.sh
chmod +x ~/bin/tick.sh
echo "* * * * * $HOME/bin/tick.sh" | crontab -
crontab -l
```

`crontab -` reads the new table from the pipe, and it replaces whatever table was there, so on a machine where you already have jobs use `crontab -e` instead. Two minutes later the file had two lines, at 20:42:01 and 20:43:01, one second past each minute. cron also writes each run to the system log.

```
grep CRON /var/log/syslog | tail -3
```

## The Percent Trap

One trap waits for anyone who puts a command straight into the table. The manual says that the command runs "up to a newline or a "%" character," and that a "%" in the command, "unless escaped with a backslash (\), will be changed into newline characters, and all data after the first % will be sent to the command as standard input" [1]. A `date +%F` written straight into a crontab line therefore breaks in a confusing way. Write `\%` there, or do what Rahim did and keep the date inside a script, where a % is just a %.

## His Assignment

His assignment was a real backup.

1. Mount a classmate's folder with sshfs.
2. Zip a file, with the date and time in its name.
3. Unmount the folder.
4. Run the script from crontab.

The file name carried the date, and his format had a small slip. He wrote `%Y-%m-%d-%h-%m-%s`. In date's manual, `%h` is "same as %b," the month's name, `%m` is the month, `%M` the minute, `%s` the seconds since 1970 and `%S` the second (GNU coreutils, date(1)) [2]. His line printed Dec, then the month again, then a ten-digit number.

```
date +%Y-%m-%d-%h-%m-%s
date +%Y-%m-%d-%H-%M-%S
```

The second line is the one he meant. Hour, minute and second are all capital letters. Lesson 5.7 builds the whole backup script once SSH keys are in place.

## Ubuntu's Own Clock

For its own regular work, Ubuntu uses another tool.

```
systemctl list-timers
systemctl cat apt-daily.timer
```

A timer is a small unit file, like a service, that starts another unit at set times. On our lab machine apt-daily.timer had `OnCalendar=*-*-* 6,18:00`, so twice a day at 06:00 and 18:00. `RandomizedDelaySec=12h` moves each run by up to twelve hours. The manual explains why, "to prevent them from firing all at the same time, possibly resulting in resource congestion" [3]. Ubuntu machines everywhere ask the same few archives for their lists. `Persistent=true` catches up on a missed run. The manual says that with it, "the time when the service unit was last triggered is stored on disk," and that the service is triggered at once if a run fell in the time the timer was off (systemd, systemd.timer(5)) [3]. A laptop that was shut at 06:00 still updates its lists when you open it.

At the end we removed our own table again.

```
crontab -r
crontab -l
```

## Jobs Nobody Scheduled

Scheduling is useful to you, and just as useful to someone who broke in and wants to come back. MITRE ATT&CK describes it as technique T1053.003. "Adversaries may abuse the cron utility to perform task scheduling for initial or recurring execution of malicious code" (MITRE ATT&CK, T1053.003, last modified 24 October 2025) [4]. Systemd timers have their own entry in the same family, T1053.006 [4].

```
for u in $(cut -d: -f1 /etc/passwd); do sudo crontab -l -u "$u" 2>/dev/null | sed "s/^/$u: /"; done
cat /etc/crontab
ls -l /etc/cron.d /etc/cron.hourly /etc/cron.daily
systemctl list-timers --all
```

The first line prints every user's table, each line tagged with its owner. The others show the system's own tables, the folders run by the hour and the day, and every timer. A job that runs a script from `/tmp` or from a hidden folder in a home directory is where an investigation starts.

## Exercises

Allow twenty minutes.

1. Write a one-line script that appends the date to a file.
2. Run it every minute from crontab, and check the file after three minutes.
3. Find the runs in `/var/log/syslog`.
4. Change the schedule to every five minutes.
5. Read `apt-daily.timer` and say when it runs.
6. Remove your table with `crontab -r`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which line runs every day at 02:30?
   <details><summary>Answer</summary>30 2 * * *. Minute first, then hour.</details>
2. What does %M give in a date format?
   <details><summary>Answer</summary>The minute. %m is the month, %h its name, %s the seconds since 1970.</details>
3. Your laptop was off at the time of a timer with Persistent=true. What happens?
   <details><summary>Answer</summary>The job runs soon after the next start.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Write it once, and the machine keeps the time. In the next lesson we connect to other machines with SSH, and learn to trust them by their fingerprint.

## References

1. cron, "crontab(5): tables for driving cron," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/crontab.5.html. Accessed 21 December 2026.
2. GNU coreutils, "date(1): print or set the system date and time," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/date.1.html. Accessed 21 December 2026.
3. systemd, "systemd.timer(5): Timer unit configuration," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/systemd.timer.5.html. Accessed 21 December 2026.
4. MITRE ATT&CK, "Scheduled Task/Job: Cron, T1053.003," version 1.3, https://attack.mitre.org/techniques/T1053/003/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
