# A Log Is Only as Good as Its Clock

*An article to go with lesson 4.8 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

In Rahim's course outline the clock came in the same week as the logs, and the pairing was deliberate. Both sound like housekeeping. For anyone who has to piece together what happened on a machine, they decide whether the logs can be trusted at all. A wrong clock makes the times lie, and a careless rotation throws the evidence away before anyone asks for it.

## When Clocks Disagree

A wrong clock breaks more than the time in the corner of the screen. When two machines disagree, their logs no longer line up, and an event that came first on one seems to come second on the other. Encrypted connections can fail as well. Every certificate carries a start date and an end date, and the standard for checking one requires that "the certificate validity period includes the current time" (Cooper et al. 2008, RFC 5280) [1]. A clock far enough off makes a good certificate look expired, or not yet valid.

```
timedatectl
date
date -u
```

`timedatectl` shows the same moment as local time and as UTC, the time zone, and whether the clock is kept in step over the network. On our lab machine the zone was Asia/Karachi and the clock was synchronised. `date` and `date -u` give the two views on their own.

## Time Zones Are Only a View

To change the zone, first find its exact name, then set it with sudo.

```
timedatectl list-timezones | wc -l
timedatectl list-timezones | grep Karachi
sudo timedatectl set-timezone Asia/Karachi
```

The lab machine offered 485 zones. The manual says set-timezone "will alter the /etc/localtime symlink" (systemd, timedatectl(1)) [2]. The system clock underneath keeps counting in UTC. The zone only changes how the time is shown to you, which is why logs from machines in different countries can still be compared.

## Who Keeps the Clock Right

His manual was written for Ubuntu 20.04, where systemd-timesyncd kept the clock. On today's Ubuntu it is a different program.

```
systemctl is-active chrony systemd-timesyncd
```

On our lab machine chrony was active and timesyncd was not. Ubuntu's server documentation says chrony "is installed by default as of Ubuntu 25.10" (Ubuntu Server documentation, Synchronize time using chrony) [3]. The change was announced on the release list in May 2025, "installing chrony by default in all Ubuntu 25.10+ images, replacing systemd-timesyncd" (Märdian, ubuntu-release list, 22 May 2025) [4].

The reason was security. The documentation goes on to say that chrony supports "Network Time Security" (NTS) "and enables it by default using the Ubuntu NTS pools" [3]. The film calls the answers signed. The announcement's word is authenticated, since NTS uses a key exchange on port 4460/TCP "to allow for authenticated time synchronization" over the normal NTP port [4]. The effect is the same for us, because nobody on the way can feed the machine a false time without it noticing. The same page carries a warning worth knowing on a locked-down network. If the Ubuntu NTS servers and their ports cannot be reached, "chrony will not be able to adjust the system's clock" [3].

## How Well It Is Doing

```
chronyc tracking
```

On the lab machine the reference was one of Canonical's NTS servers, at stratum 3, with the system time 0.0003 seconds fast, three ten-thousandths of a second. The chronyc manual defines the stratum. It "indicates how many hops away from a computer with an attached reference clock we are", and such a computer is stratum 1 (chrony project, chronyc(1)) [5]. So stratum 3 means two hops from a machine with its own reference clock. The film counts it as three steps from the reference clock, which is the same chain counted from the clock itself.

```
grep -v -E '^#|^$' /etc/chrony/chrony.conf
```

The settings file is short. The servers sit in a folder of their own, `/etc/chrony/sources.d`. Two lines are worth reading. `rtcsync` "enables a mode where the system time is periodically copied to the RTC", the hardware clock, which on Linux the kernel does "every 11 minutes" (chrony project, chrony.conf(5)) [6]. `makestep 1 3` lets chrony jump the clock if it is more than one second off, though only during its first three updates after starting [6]. After that it corrects gently. The manual says that normally chrony will "gradually correct any time offset by slowing down or speeding up the clock as required" [6].

His manual also installs a time server called ntp. On the lab machine `apt` found no candidate for that package any more, and ntpsec, version 1.2.3, has taken its place. For a desktop or an ordinary server, chrony is already there and needs nothing installed.

## Logs Only Grow

Back to the logs from the last lesson. rsyslog writes the text files in `/var/log`, with its rules in `/etc/rsyslog.d`. Left alone, those files fill the disk. logrotate keeps a few old copies and drops the rest. Its manual says it "allows automatic rotation, compression, removal, and mailing of log files" (logrotate, logrotate(8)) [7].

```
ls /etc/logrotate.d/
cat /etc/logrotate.d/rsyslog
systemctl list-timers logrotate.timer
```

Each program brings its own rule file. The rule for the system log lists the files it covers, then `weekly` and `rotate 4`. The manual explains that "log files are rotated count times before being removed" [7], so four old copies stay and the fifth goes. `compress` packs them with gzip, and `delaycompress` will "postpone compression of the previous log file to the next rotation cycle" [7], so the newest old copy stays plain for a week, easy to read.

Who runs it? On our lab machine a systemd timer starts logrotate once a day. The manual still says that "normally, logrotate is run as a daily cron job", and elsewhere mentions "logrotate.timer when using systemd" [7]. Ubuntu uses the timer.

## A Rotation of Our Own

We tried it on a small log of our own, without sudo, by giving logrotate its own state file.

```
cat logs/shop.conf
logrotate -f -s logs/state logs/shop.conf; ls logs
echo 'day 4: shop opened' >> logs/shop.log
logrotate -f -s logs/state logs/shop.conf; ls logs
zcat logs/shop.log.1.gz
```

The rule asked for `rotate 2`, `compress` and `missingok`. `-f` forces a rotation, and `-s` names "an alternate state file" [7], so the system's own record is left alone. After the first run the log had become `shop.log.1.gz`. A new line and a second run moved it to `.2` and made a fresh `.1`. `zcat` reads a compressed log without unpacking it, and there was our line.

## Logs as Evidence

A log is only as good as the clock that stamped it. If the time drifts, events on two machines no longer line up. If rotation deletes logs after four weeks, a break-in found in the fifth week has no trail left on the machine. Set both before you need them, and if a case may need months of history, send the logs to a second machine as well.

## Exercises

Allow twenty minutes.

1. Run `timedatectl` and check your time zone.
2. Compare `date` with `date -u`.
3. Run `chronyc tracking` and read the stratum and the offset.
4. Read `/etc/logrotate.d/rsyslog` and say how long old copies stay.
5. Find an old `.gz` log in `/var/log` and read it with `zcat`.
6. Build the shop rule above in your home folder and rotate it twice.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You change the time zone. What happens to the clock underneath?
   <details><summary>Answer</summary>Nothing. It keeps UTC, and the zone only changes how the time is shown.</details>
2. A rule says `rotate 4` and `weekly`. How long do old copies stay?
   <details><summary>Answer</summary>About four weeks. One new copy a week, four kept.</details>
3. Why does chrony only step the clock in its first few updates?
   <details><summary>Answer</summary>A big jump is only allowed at the start. After that it slows or speeds the clock, so the time changes smoothly.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Right time, small logs. In the next lesson we look at where Linux keeps its settings.

## References

1. Cooper et al. 2008, "Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile," RFC 5280, IETF, https://www.rfc-editor.org/rfc/rfc5280. Accessed 28 December 2026.
2. systemd, "timedatectl(1): Control the system time and date," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/timedatectl.1.html. Accessed 21 December 2026.
3. Ubuntu, "Synchronize time using chrony," Ubuntu Server documentation, https://ubuntu.com/server/docs/how-to/networking/chrony-client/. Accessed 21 December 2026.
4. Märdian, L., 22 May 2025, "PSA: Installing chrony by default, to enable Network Time Security (NTS)," ubuntu-release mailing list, https://lists.ubuntu.com/archives/ubuntu-release/2025-May/006423.html. Accessed 21 December 2026.
5. chrony project, "chronyc(1)," chrony 4.8 documentation, https://chrony-project.org/doc/4.8/chronyc.html. Accessed 21 December 2026.
6. chrony project, "chrony.conf(5)," chrony 4.8 documentation, https://chrony-project.org/doc/4.8/chrony.conf.html. Accessed 28 December 2026.
7. logrotate, "logrotate(8): rotates, compresses, and mails system logs," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/logrotate.8.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
