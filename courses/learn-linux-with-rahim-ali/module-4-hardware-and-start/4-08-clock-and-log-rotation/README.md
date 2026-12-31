# 4.8 The clock and log rotation

*Keep the time right, and keep old logs from filling the disk*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 4](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The clock

In his outline, the clock came with the logs. The two belong together. A wrong clock breaks more than the time on the screen.

> **When clocks disagree, logs from two machines no longer line up**  
> Encrypted connections and file syncing can also fail when a clock is far off.

timedatectl shows the clock.

![The same moment, as local time and as UTC. Our time zone. Kept in step over the network.](images/time-01-tdc.png)

*The same moment, as local time and as UTC. Our time zone. Kept in step over the network.*

Then the zone. And whether it is synchronised. To change the zone, first find its exact name.

![485 time zones to choose from. Pick yours by name.](images/time-02-zones.png)

*485 time zones to choose from. Pick yours by name.*

Then set it with sudo.

> **sudo timedatectl set-timezone Asia/Karachi**  
> The machine keeps UTC underneath. The zone only changes how the time is shown.

date gives both views.

![date shows local time, date -u shows UTC.](images/time-14-date.png)

*date shows local time, date -u shows UTC.*

## Keeping it right

His manual named the program that keeps the clock right. On today's Ubuntu it is a different one.

![chrony is running. timesyncd, from his manual, is not.](images/time-03-svc.png)

*chrony is running. timesyncd, from his manual, is not.*

chrony asks Ubuntu's time servers, and checks their answers.

![Ubuntu's time servers carry nts, which means the answers are authenticated, so nobody on the way can fake the time.](images/time-07-nts.png)

*Ubuntu's time servers carry nts, which means the answers are authenticated, so nobody on the way can fake the time.*

chronyc tracking shows how well it is doing.

![The server we follow now. Stratum 3 is two hops below a stratum 1 server. Off by three ten-thousandths of a second.](images/time-04-track.png)

*The server we follow now. Stratum 3 is two hops below a stratum 1 server. Off by three ten-thousandths of a second.*

How far it is from the source of time. And how far off our clock is. Its settings file is short.

![The servers sit in a folder of their own. Copy the time to the hardware clock. At start, jump if the clock is more than a second off.](images/time-06-conf.png)

*The servers sit in a folder of their own. Copy the time to the hardware clock. At start, jump if the clock is more than a second off.*

One line keeps the hardware clock in step. And one allows a jump at start. The manual also installs a time server called ntp.

![The ntp package from his manual has nothing left to install. ntpsec replaced it.](images/time-08-ntp.png)

*The ntp package from his manual has nothing left to install. ntpsec replaced it.*

A newer version took its place.

## Log rotation

Back to the logs from the last lesson.

![rsyslog writes the text logs, with its rules in rsyslog.d.](images/time-09-rsys.png)

*rsyslog writes the text logs, with its rules in rsyslog.d.*

Left alone, they fill the disk.

> **Logs only grow. logrotate keeps a few old ones and drops the rest**  
> It renames the log, compresses the old copies, and deletes the oldest.

Each program brings its own rule.

![One rule file per program.](images/time-11-lrd.png)

*One rule file per program.*

Here is the rotation rule for the system log.

![The files this rule covers. Every week, keep four old copies. Compress them, but leave the newest old copy plain for a week.](images/time-12-lrsys.png)

*The files this rule covers. Every week, keep four old copies. Compress them, but leave the newest old copy plain for a week.*

How often, and how many to keep. And how to store them. Who runs it?

![A systemd timer runs logrotate once a day.](images/time-13-timer.png)

*A systemd timer runs logrotate once a day.*

We tried it on a small log of our own, without sudo.

![A rule for a log of our own keeps two old copies, compressed.](images/time-23-zcat.png)

*A rule for a log of our own keeps two old copies, compressed.*

Here is the first run.

![The log became shop.log.1.gz. The next run moves it to .2 and adds a new .1. zcat reads a compressed log without unpacking it.](images/time-23-zcat.png)

*The log became shop.log.1.gz. The next run moves it to .2 and adds a new .1. zcat reads a compressed log without unpacking it.*

A new line, and a second run. Reading it back.

## Logs as evidence

Clock and rotation sound like housekeeping. For an investigator they decide whether the logs can be trusted at all.

> **A log is only as good as the clock that stamped it**  
> If the time drifts, events on two machines no longer line up. If rotation deletes logs after a week, a break-in found later has no trail. Set both before you need them.

Right time, small logs. Next, where Linux keeps its settings.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Run timedatectl and check your time zone.
2. Compare date with date -u.
3. Run chronyc tracking and read the stratum.
4. Look at /etc/logrotate.d/rsyslog.
5. Find an old .gz log in /var/log and read it with zcat.

## Check yourself

1. You change the time zone. What happens to the clock underneath?

   - it moves forward
   - it moves back
   - nothing, it stays in UTC
   - it stops

   <details><summary>Answer</summary>nothing, it stays in UTC. The zone only changes how the time is shown.</details>

2. rotate 4 and weekly. How long do old syslog copies stay?

   - four days
   - four weeks
   - four months
   - for ever

   <details><summary>Answer</summary>four weeks. One new copy a week, four kept.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu Server docs: time sync with chrony
- ubuntu-release list: chrony by default for NTS (May 2025)
- man timedatectl, chronyc, logrotate (Ubuntu manpages)
- manuals 4.3 and 7.3

---

Previous: [4.7 Services and logs](../../module-4-hardware-and-start/4-07-services-and-logs/) · Next: [5.1 Desktops and display managers](../../module-5-desktops-sources-and-remote-work/5-01-desktops-and-display-managers/)
