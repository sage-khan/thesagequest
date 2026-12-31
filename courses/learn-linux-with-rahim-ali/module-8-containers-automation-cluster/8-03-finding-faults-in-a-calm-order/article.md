# Read the Whole Error

*An article to go with lesson 8.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

When something breaks, the hardest part is staying calm. Rahim told his class to troubleshoot like a doctor. Ask what the patient feels, make the best guess, test it, and check. A guess you cannot test is not a step forward. He kept coming back to one habit as well, and said it in so many words, that whatever your problem is, it is written right there on the screen. This lesson follows his order on our lab machine, Ubuntu 26.04.1, with a small web service for the print shop that fails for two causes in a row.

## A Calm Order

Put together, his advice gives an order to follow:

1. what exactly fails, and since when?
2. is the service running? Read its status;
3. read its own log lines;
4. check the usual suspects, disk, memory, network, rights and ports;
5. change one thing, then test again;
6. write down each step with the time.

## The Service That Will Not Start

```
systemctl --failed --no-pager
systemctl status printshop-web --no-pager | head -7
```

One unit had failed, printshop-web.service, "Print shop web." Its status gave a reason in a short code. The command was `/usr/bin/python3 -m http.server 8000 --bind 127.0.0.1`, and it had exited with `status=200/CHDIR`. What does 200 mean? systemd keeps a table of its own exit codes, and in it 200 is EXIT_CHDIR, "Changing to the requested working directory failed. See WorkingDirectory= above" (systemd, systemd.exec(5)) [1]. The service's own log lines said the same in full.

```
journalctl -u printshop-web -n 4 --no-pager -o cat
```

"Changing to the requested working directory failed: No such file or directory," then "Failed at step CHDIR spawning /usr/bin/python3." The unit file asked to start in /srv/printshop, and the folder did not exist. Rahim was right. The answer was written on the screen, and only someone who read the whole line would find it.

We created the folder and restarted the service. It failed again.

```
systemctl is-active printshop-web
journalctl -u printshop-web -n 8 --no-pager -o cat | grep -m1 Errno
```

This time the log said `OSError: [Errno 98] Address already in use`. Something else held port 8000. ss can name it, since `-p` makes it "show process using socket" (iproute2, ss(8)) [2].

```
sudo ss -ltnp 'sport = :8000'
ps -o user,pid,etime,cmd -C python3
```

The port belonged to python3 with pid 142768. ps showed whose it was and for how long, a test server that student had started three minutes earlier and forgotten, `python3 -m http.server 8000 --bind 127.0.0.1`. We stopped it, restarted the service, and tested.

```
systemctl is-active printshop-web
wget -qO- http://127.0.0.1:8000
```

Active, and the page answered with the shop's name, Lantern Print House. All along, we kept notes with the time of each step in UTC.

```
2026-12-22T04:00:13Z symptom: the print shop page does not load
2026-12-22T04:01:39Z cause 1: /srv/printshop missing (status 200/CHDIR); made it
2026-12-22T04:06:13Z cause 2: port 8000 held by a leftover test server of student; stopped it
2026-12-22T04:07:45Z checked: service active, page served
```

## A Chain of Causes

There were two causes, one behind the other. Stopping at the first would have left the second waiting, which is why every fix ends with a test. Larger systems fail the same way, through a chain more often than through one broken thing. NIST's current incident guide asks the analyst to "analyze the incident to find the underlying or systemic root causes" (Nelson et al. 2025) [3]. Our underlying cause was a habit, test servers left running on a machine that serves real pages.

## Fault or Incident?

Now a harder question. A forgotten test server is a fault. The same open port, opened by someone who had no business on the machine, is an incident, and our notes would then be evidence. Ask whether someone made it happen on purpose, and keep the notes either way, with times, because you seldom know the answer at the start.

How bad is it? The 2012 edition of NIST's guide, withdrawn in 2025 in favour of the new one, still gives a handy scale of functional impact in four steps (Cichonski et al. 2012) [4].

| Impact | NIST's definition, shortened |
|---|---|
| none | no effect on any service to any user |
| low | all critical services still work, with lost efficiency |
| medium | a critical service is lost for a subset of users |
| high | some critical services are lost for all users |

Our page was down for everyone, so for a print shop that takes orders online it rated high while it lasted.

## Is It Up to Date?

Rahim told his class about a sudo bug from about a year before, and he called it a kernel problem. It was in sudo itself. Qualys found "a heap-based buffer overflow in Sudo" that "is exploitable by any local user ... without authentication," and named it Baron Samedit (Qualys 2021) [5]. NVD published it as CVE-2021-3156 on 26 January 2021 (NVD, CVE-2021-3156) [6]. The sudo project's advisory says "the bug is fixed in sudo 1.8.32 and 1.9.5p2" (Sudo project, CVE-2021-3156 advisory) [7]. The fix was published on the coordinated release date, 26 January 2021, and distributions sent their own updates. Check your distribution's notice for the date your machine could have had it.

So part of every check is a plain question, is the system up to date?

```
apt list --upgradable
```

Lesson 3.1 covers updates. A machine with a long list here has faults waiting that nobody has met yet.

When we were done, we removed the service, its folder and the notes, and locked sudo.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Write a service whose WorkingDirectory does not exist, start it, and find the cause from its status and its log.
2. Make the folder, then take the port with another program, and find who holds it with ss -ltnp.
3. Keep notes with UTC times from the first step to the last.
4. Decide whether your problem was a fault or an incident, and rate its impact.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A service fails. What do you read first?
   <details><summary>Answer</summary>Its status and its own log lines, systemctl status and journalctl -u.</details>
2. Which command names the program holding a port?
   <details><summary>Answer</summary>ss -ltnp. The p shows the process for each socket.</details>
3. You fixed the first cause and the service still fails. What went wrong?
   <details><summary>Answer</summary>Nothing. Causes come in chains, so read the log again and look for the next one.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His doctor's order works on a server as well as on a patient, and his habit of reading the whole error found both causes here. Read the error, change one thing, test, and write it down. In the next lesson we build a small cluster.

## References

1. systemd project, "systemd.exec(5): Execution environment configuration," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/systemd.exec.5.html. Accessed 28 December 2026.
2. iproute2, "ss(8): another utility to investigate sockets," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/ss.8.html. Accessed 22 December 2026.
3. Nelson et al. 2025, "Incident Response Recommendations and Considerations for Cybersecurity Risk Management: A CSF 2.0 Community Profile," NIST SP 800-61 Revision 3, https://doi.org/10.6028/NIST.SP.800-61r3. Accessed 22 December 2026.
4. Cichonski et al. 2012, "Computer Security Incident Handling Guide," NIST SP 800-61 Revision 2, withdrawn 3 April 2025, https://doi.org/10.6028/NIST.SP.800-61r2. Accessed 22 December 2026.
5. Qualys 2021, "Baron Samedit: Heap-based buffer overflow in Sudo (CVE-2021-3156)," Qualys Security Advisory, 26 January 2021, https://www.qualys.com/2021/01/26/cve-2021-3156/baron-samedit-heap-based-overflow-sudo.txt. Accessed 22 December 2026.
6. NIST National Vulnerability Database, "CVE-2021-3156," published 26 January 2021, https://nvd.nist.gov/vuln/detail/CVE-2021-3156. Accessed 22 December 2026.
7. Sudo project, "Buffer overflow in command line unescaping," security advisory for CVE-2021-3156, https://www.sudo.ws/security/advisories/unescape_overflow/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
