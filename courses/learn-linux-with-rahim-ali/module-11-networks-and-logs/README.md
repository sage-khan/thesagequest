# Module 11. Day three: networks and logs

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions |
|---|---|---|---|
| [11.1](11-01-first-line-response-role-play/) | First-line response, as a role play | 3 | 2 |
| [11.2](11-02-network-traces/) | Network traces of an incident | 3 | 2 |
| [11.3](11-03-logs-on-linux/) | Logs on Linux: who logged in, what ran, what changed | 3 | 2 |
| [11.4](11-04-windows-event-logs/) | Windows event logs read on Linux: logon types, 4624, 4672, 4697, 7045 | 3 | 2 |
| [11.5](11-05-a-small-siem-with-rsyslog/) | A small SIEM with rsyslog | 3 | 2 |

## What you practise

**[11.1](11-01-first-line-response-role-play/) First-line response, as a role play**

1. Seven people; each reads only their own role. One more is the game master.
2. The game master knows the whole story, gives out facts when it is time, and can stop the clock.
3. About two hours of play, then twenty minutes on how it felt and what went wrong.

**[11.2](11-02-network-traces/) Network traces of an incident**

1. Capture your loopback while you fetch a file and run a loop that calls out every few seconds.
2. Find the file's request and its time, and the loop's interval.
3. Export the file from the capture and compare its hash.

**[11.3](11-03-logs-on-linux/) Logs on Linux: who logged in, what ran, what changed**

1. Touch a marker file, then add a user, a cron job and a service.
2. Find each one in auth.log, the journal, and with find -newer.
3. Copy the logs to a folder, hash them, and note the time.

**[11.4](11-04-windows-event-logs/) Windows event logs read on Linux: logon types, 4624, 4672, 4697, 7045**

1. Read a sample .evtx file with python-evtx.
2. Count its event numbers, and find the one that stands out.
3. Find the failed logons of type 3, and note the address they came from.

**[11.5](11-05-a-small-siem-with-rsyslog/) A small SIEM with rsyslog**

1. Make rsyslog listen on a local port, with one file per machine.
2. Send lines from three made-up machines, one address failing on all of them.
3. Write a rule that copies those lines to an alerts file.

Its files are in [11-05-a-small-siem-with-rsyslog/files](11-05-a-small-siem-with-rsyslog/files/).

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [Networks and logs as evidence](reading/networks-and-logs-as-evidence.md), lessons 11.2 and 11.3 and 11.4 and 11.5

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
