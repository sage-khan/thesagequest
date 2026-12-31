# Every Lesson Was a Map

*An article to go with lesson 12.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

You have already met every place Linux keeps its evidence. Some came up in lessons about users and permissions, long before the word forensics appeared in this course. This lesson puts them on one page, each row with the lesson to go back to. It is a short lesson and a short article, and the exercise at the end turns the page into a script.

## Rahim's Order Still Holds

Collect what disappears first. Memory, the open connections and the running processes go when the machine is switched off or rebooted, so they come before the disk, as lesson 10.2 laid out from RFC 3227 (Brezinski and Killalea 2002) [1]. Every command you run on a live machine also changes it a little, which is why each one belongs in your notes.

## Who Was on the Machine

| Look at | Shows | Lesson |
|---|---|---|
| /etc/passwd, /etc/shadow | accounts, and when passwords changed | 2.5 |
| groups, sudo | who can act as root | 2.7 |
| last, from wtmpdb | logins, and from where | 5.5, 11.3 |
| /var/log/auth.log | logins, failures, sudo | 11.3 |

## What Ran

| Look at | Shows | Lesson |
|---|---|---|
| ~/.bash_history | commands typed, if the history was kept | 3.8 |
| journalctl -u | one service's story | 4.7, 11.3 |
| ps, /proc | what runs now | 4.6 |
| /var/log/dpkg.log | packages added and removed | 3.1 |

## Ways Back In

| Look at | Shows | Lesson |
|---|---|---|
| new users | an account nobody asked for | 11.3 |
| crontab, timers | jobs that run by themselves | 5.4 |
| systemd services | programs started at boot | 4.7, 11.3 |
| ~/.ssh/authorized_keys | a key that logs in without a password | 5.6 |
| ~/.config/autostart | programs started at login | 12.1 |

## What Crossed the Network

| Look at | Shows | Lesson |
|---|---|---|
| ss | connections and listening ports | 6.3 |
| tcpdump, tshark | the traffic itself | 6.5, 11.2 |
| /etc/resolv.conf | who answers name lookups | 6.3 |
| the firewall and its log | what was let in or stopped | 8.5 |

## Files, Copies and Devices

| Look at | Shows | Lesson |
|---|---|---|
| find -newer | what changed since a moment | 3.9, 11.3 |
| file times | and how easily some are changed | 10.8 |
| auditd | who touched a watched file | 8.5 |
| an image with hashes | a copy that can be proven | 10.3 |
| a memory capture | what was never on disk | 10.9 |
| the kernel log | USB devices, by serial | 12.4 |

## Keep Every Output

Run each command on a copy where you can. Where you cannot, on a machine that must stay up, save each output to its own file with the time in UTC, and hash the files at the end. Lesson 12.3 builds the report from exactly those files, and the hashes let anyone check later that none of them was touched.

Here is a small start for the exercise. It is ours, written for a practice machine, and a real case calls for tools run from your own drive, as lesson 10.1 said.

```
#!/bin/bash
# collect.sh CASE_DIR: save each command's output to its own file, then hash them all
set -u
case_dir=${1:?give a case folder on your own drive}
mkdir -p "$case_dir"
run() { name=$1; shift; { echo "# $(date -u +%Y-%m-%dT%H:%M:%SZ) $*"; "$@"; } > "$case_dir/$name.txt" 2>&1; }
run 01-ss ss -tunap
run 02-ps ps auxww
run 03-passwd cat /etc/passwd
run 04-uid0 awk -F: '$3==0' /etc/passwd
run 05-sudo getent group sudo
run 06-auth tail -n 500 /var/log/auth.log
run 07-services systemctl list-unit-files --state=enabled --no-pager
run 08-timers systemctl list-timers --all --no-pager
run 09-crontabs ls -la /var/spool/cron/crontabs
run 10-keys ls -la /root/.ssh/authorized_keys /home/*/.ssh/authorized_keys
run 11-autostart ls -la /home/*/.config/autostart
run 12-dpkg tail -n 200 /var/log/dpkg.log
run 13-usb journalctl -k -b all --no-pager -o short-iso --grep SerialNumber
cd "$case_dir" && sha256sum ./*.txt > SHA256SUMS
```

The connections and processes come first because they change fastest. The last line asks the journal for every boot it still holds, since -k alone means the current boot, and --grep keeps only entries whose message matches (systemd, journalctl(1)) [2]. Each file opens with a line giving the UTC time and the command, so the notes write themselves. Run it with sudo, since several of these files are readable only by root. Then copy the case folder off, run sha256sum -c SHA256SUMS on another machine, and every line should say OK.

## Exercises

Allow forty minutes, in a virtual machine.

1. Copy the script above, and add three commands of your own from the tables.
2. Run it with sudo, giving it a case folder on a second disk or a stick.
3. Copy the folder to another machine and check it with sha256sum -c.
4. Change one byte in one output file, check again, and read which line fails.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Where would you look for a key that lets an attacker log in without a password?
   <details><summary>Answer</summary>In ~/.ssh/authorized_keys of each user, lesson 5.6.</details>
2. What do you collect first?
   <details><summary>Answer</summary>Memory, then connections and processes. They disappear first.</details>
3. Why does each output file carry its own time?
   <details><summary>Answer</summary>So the report's timeline can say when each command ran, in UTC, without relying on memory.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Every lesson so far was also a lesson in where to look. In the next lesson, the start of the last part, we image a disk on Linux the way FTK Imager does it on Windows.

## References

1. Brezinski and Killalea 2002, "Guidelines for Evidence Collection and Archiving," RFC 3227, BCP 55, February 2002, section 2.1, https://www.rfc-editor.org/rfc/rfc3227. Accessed 22 December 2026.
2. systemd, "journalctl(1): print log entries from the systemd journal," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/journalctl.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
