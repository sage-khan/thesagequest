# 4.7 Services and logs

*Start, stop and read what the system is doing*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 4](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Units

When Rahim showed how Linux starts, he went on to the program that runs the rest. In his notes, systemd sits on top of init. In fact it takes init's place.

> **systemd is process 1, and it starts the services**  
> It reads small text files called units. systemctl is how we talk to it.

And a unit is more than a service.

![Units on the lab machine, by type. Services are only one kind.](images/svc-03-types.png)

*Units on the lab machine, by type. Services are only one kind.*

His example was a service anyway, so we take cron, which runs on every Ubuntu machine.

![The Loaded line says where its unit file is, and that it is enabled, so it starts at boot. Active says it is running now, and since when. The process behind the service.](images/svc-01-status.png)

*The Loaded line says where its unit file is, and that it is enabled, so it starts at boot. Active says it is running now, and since when. The process behind the service.*

Read the second line. And a process number, as in the last lesson. At the bottom, the latest messages.

![And its last lines of log.](images/svc-01-status.png)

*And its last lines of log.*

For a short answer, ask one question at a time.

![Running now and starting at boot are two separate questions.](images/svc-02-isen.png)

*Running now and starting at boot are two separate questions.*

The cron program is a daemon.

> **A service that waits in the background is called a daemon**  
> Many daemon names end in d, like sshd. Not all of them, since cron's does not.

## What runs, what starts

List what is running.

![Services running right now. cron is one of them.](images/svc-04-running.png)

*Services running right now. cron is one of them.*

And what is set to start at boot. He filtered the list with grep; systemctl can filter it itself.

![Unit files set to start at boot.](images/svc-05-files.png)

*Unit files set to start at boot.*

Count them.

![56 services on this machine.](images/svc-05b-count.png)

*56 services on this machine.*

In class he checked the SSH server this way.

![No SSH server on a fresh desktop. It comes in part 5.](images/svc-07-ssh.png)

*No SSH server on a fresh desktop. It comes in part 5.*

## Stop, start, enable

Changing a service needs sudo.

**What systemctl can do**

| You type | What happens |
|---|---|
| sudo systemctl stop cron | stops it now |
| sudo systemctl start cron | starts it now |
| sudo systemctl restart cron | stop, then start |
| sudo systemctl enable cron | start it at every boot |
| sudo systemctl disable cron | no longer at boot |

Restart, enable and disable work the same way. We stopped cron on the lab machine.

![Stopped, and inactive. Started again.](images/svc-09-start.png)

*Stopped, and inactive. Started again.*

And started it again. systemctl cat shows the unit file behind it.

![ExecStart names the program the service runs. Restart it if it fails. enable hooks it into this target, the normal start of the system.](images/svc-06-cat.png)

*ExecStart names the program the service runs. Restart it if it fails. enable hooks it into this target, the normal start of the system.*

If it crashes, systemd brings it back. And the last part is what enable uses.

## Logs

systemd keeps a journal, and journalctl reads it. Our user is in the adm group, so it may read all of it.

![journalctl -u shows the log of one unit. Our stop and start are there.](images/svc-10-junit.png)

*journalctl -u shows the log of one unit. Our stop and start are there.*

Filter for errors.

![-b this boot, -p err errors only.](images/svc-11-jerr.png)

*-b this boot, -p err errors only.*

On this system, text files go to slash var slash log as well.

![auth.log keeps logins and sudo. kern.log holds the kernel's messages. syslog takes nearly everything.](images/svc-12-varlog.png)

*auth.log keeps logins and sudo. kern.log holds the kernel's messages. syslog takes nearly everything.*

The kernel has its own. And one file takes nearly everything. tail shows its end. Add dash f to follow it as it grows.

![The same start of cron, now as plain text.](images/svc-13-syslog.png)

*The same start of cron, now as plain text.*

His notes also name a messages file.

![No messages file on Ubuntu. Red Hat systems keep that one.](images/svc-14-messages.png)

*No messages file on Ubuntu. Red Hat systems keep that one.*

## Services that should not be there

Services are how a machine starts its work, and how an intruder makes sure to return.

> **A service someone added starts again at every boot**  
> Intruders use that to come back. systemctl list-unit-files --state=enabled lists what starts, and a unit file newer than the install deserves a look. MITRE ATT&CK T1543.002.

Status first, then the log. Next, the clock and log rotation.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Read systemctl status cron and find its main PID.
2. Ask is-active and is-enabled for three services.
3. Stop cron with sudo, check it, then start it again.
4. Show the last ten lines of its log with journalctl -u cron.
5. Follow /var/log/syslog with tail -f and leave with Ctrl+C.

## Check yourself

1. You started a service with systemctl start. Will it run after the next restart?

   - always
   - only if it is enabled
   - never
   - only if it is active

   <details><summary>Answer</summary>only if it is enabled. start is for now. enable is for every boot.</details>

2. Where would you look for sudo attempts on Ubuntu?

   - /var/log/messages
   - /var/log/auth.log
   - /var/log/kern.log
   - /boot

   <details><summary>Answer</summary>/var/log/auth.log. auth.log, or the journal. Ubuntu has no messages file.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Watching the disks, and logs in a window](../reading/watching-the-machine.md) (reading)

## Sources

- man systemd, systemctl, journalctl, systemd.unit (Ubuntu manpages)
- Basics lectures 12 and 13
- lab machine, Ubuntu 26.04.1

---

Previous: [4.6 Processes](../../module-4-hardware-and-start/4-06-processes/) · Next: [4.8 The clock and log rotation](../../module-4-hardware-and-start/4-08-clock-and-log-rotation/)
