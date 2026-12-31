# 5.4 Scheduled jobs: cron and timers

*Let the machine do it on time*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## What cron does

Rahim started this part with a question. How do we make a server do a job on its own, at a set time? The answer is cron.

> **cron runs your commands at the times you set, without you**  
> Every user can have a crontab, a table of jobs and their times.

First, look at your own table.

![Our student has no jobs yet.](images/cron-01-none.png)

*Our student has no jobs yet.*

## The schedule

Each line has five time fields, then the command.

**Five fields, then the command**

| Field | Values |
|---|---|
| minute | 0 to 59 |
| hour | 0 to 23 |
| day of month | 1 to 31 |
| month | 1 to 12 |
| day of week | 0 to 7, both 0 and 7 are Sunday |

A star means every value. His notes point to crontab.guru for checking a line.

**Read them left to right**

| Line | Runs |
|---|---|
| * * * * * | every minute |
| */5 * * * * | every five minutes |
| 30 2 * * * | every day at 02:30 |
| 0 9 * * 1 | every Monday at 09:00 |

## A job every minute

Like his assignment, we let cron run a script.

![A one-line script appends the time to a file.](images/cron-04-script.png)

*A one-line script appends the time to a file.*

Now install the table.

![crontab - reads the new table from the pipe. crontab -l shows it.](images/cron-05-install.png)

*crontab - reads the new table from the pipe. crontab -l shows it.*

And check it. After two minutes, the file has grown.

![Two minutes later, two lines, one second past each minute.](images/cron-06-ticks.png)

*Two minutes later, two lines, one second past each minute.*

His notes also show where to see every run.

![cron writes each run to the system log.](images/cron-07-syslog.png)

*cron writes each run to the system log.*

One trap, if you put the command straight into the table.

> **In a crontab line, write % as \%**  
> cron ends the command at a bare % and feeds the rest to it as input. Inside a script, as here, it is safe.

## His assignment

His assignment was a real backup.

**His assignment: a backup every minute**

1. mount a classmate's folder with sshfs
2. zip a file, with the date and time in its name
3. unmount the folder
4. run the script from crontab

The file name carried the date. His format had a small slip.

![The date format of the notes gives Dec, the month again, and seconds since 1970.](images/cron-02-wrong.png)

*The date format of the notes gives Dec, the month again, and seconds since 1970.*

This is the one he meant.

![With %H-%M-%S: hour, minute and second.](images/cron-03-right.png)

*With %H-%M-%S: hour, minute and second.*

## Timers

For its own regular work, Ubuntu uses another tool.

![Ubuntu's own regular jobs are systemd timers.](images/cron-08-timers.png)

*Ubuntu's own regular jobs are systemd timers.*

A timer is a small unit file, like a service.

![Twice a day, at 06:00 and 18:00. Moved by up to twelve hours, so not every machine asks at once. And run after start-up if a time was missed while the machine was off.](images/cron-09-timercat.png)

*Twice a day, at 06:00 and 18:00. Moved by up to twelve hours, so not every machine asks at once. And run after start-up if a time was missed while the machine was off.*

It can wait a random time. And it can catch up on a missed run. At the end, we removed our table.

![crontab -r removed the table again.](images/cron-10-gone.png)

*crontab -r removed the table again.*

## Jobs nobody scheduled

Scheduling is useful to you, and just as useful to someone who wants to come back.

> **A scheduled job brings an intruder back, every minute if they like**  
> Look in every user's crontab with sudo crontab -l -u NAME, in /etc/crontab and /etc/cron.d, and at systemctl list-timers. MITRE ATT&CK T1053.003 and T1053.006.

Write it once, and the machine keeps the time. Next, SSH and fingerprints.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write a one-line script that appends the date to a file.
2. Run it every minute from crontab, and check the file.
3. Find the runs in /var/log/syslog.
4. Change the schedule to every five minutes.
5. Remove it with crontab -r.

## Check yourself

1. Which line runs every day at 02:30?

   - 2 30 * * *
   - 30 2 * * *
   - * * 2 30 *
   - 30 * 2 * *

   <details><summary>Answer</summary>30 2 * * *. Minute first, then hour.</details>

2. What does %M give in a date format?

   - the month
   - the minute
   - the month's name
   - seconds since 1970

   <details><summary>Answer</summary>the minute. %m is the month, %h its name, %s the seconds since 1970.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- Rahim's case study [Cron and file sharing](../../rahim-ali/case-studies.md#cron-and-file-sharing)

## Sources

- crontab(1), crontab(5)
- date(1)
- systemd.timer(5)
- Rahim Ali, class notes: the cron assignment

---

Previous: [5.3 Package sources and their keys](../../module-5-desktops-sources-and-remote-work/5-03-package-sources-and-keys/) · Next: [5.5 SSH and fingerprints](../../module-5-desktops-sources-and-remote-work/5-05-ssh-and-fingerprints/)
