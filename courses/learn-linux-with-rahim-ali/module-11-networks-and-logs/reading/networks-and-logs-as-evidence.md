# Networks and Logs as Evidence

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 11](../README.md). Goes with lessons [11.2](../11-02-network-traces/), [11.3](../11-03-logs-on-linux/), [11.4](../11-04-windows-event-logs/) and [11.5](../11-05-a-small-siem-with-rsyslog/).

Rahim's third block turned from single machines to what connects them, namely the network and the logs every system writes about
itself. Lessons 11.2 to 11.5 do the work on our own machines. This reading gathers every point of his two sessions and their
handouts, including the Windows details that a Linux course only names, so that you can read a Windows case when one lands on
your desk.

## Where Network Evidence Lives

A network leaves evidence in more places than a packet capture:

- firewalls, which log allowed and blocked connections, and often how many bytes each moved;
- web proxies, with every address and page a user asked for;
- DHCP servers, which say which machine had which address at which time, so that an address in a log can be turned into a
  computer;
- DNS servers and resolvers, with every name a machine looked up, often the first sign of malware calling home;
- routers and switches that export flow records;
- the capture itself, every packet with its content, which is the richest and the largest.

A current network diagram is a tool, not a decoration. Without it you cannot say where a capture should be taken, which traffic
crosses which firewall, or what a strange address belongs to.

## Flows and Captures

A flow record summarises a conversation without its content. It keeps the source and destination address and port, protocol, start and end,
packets and bytes. NetFlow, from Cisco, and its open relative IPFIX are the common formats. Flows are small enough to keep for
months, so they answer the question that comes up in every case, whether this machine ever talked to that address before.

Traffic between the inside and the outside is called north-south, and traffic between machines inside the network east-west.
Most monitoring watches the first, while attackers who are already in move east-west, from machine to machine, which is lateral
movement. A capture point has to be chosen for the traffic you need, on the uplink of a server, on a mirror port of a switch, or
on a network tap. A network card normally passes up only the frames addressed to it; in promiscuous mode it passes up every frame
it sees, which is what a capture on a mirror port needs.

## Reading a Capture in Wireshark

A few settings make Wireshark safer and clearer for an investigation. Turn off name resolution for addresses, since the lookups
leave your machine and can warn the attacker, and turn it on only for a moment when you need a name. Set the time display to
UTC date and time of day, so that the capture lines up with the logs. Then work with these:

- display filters, such as `ip.addr == 203.0.113.50`, `tcp.port == 4444`, `dns.qry.name contains "update"` or
  `http.request.method == "POST"`, to cut the capture down to what matters;
- Statistics, Conversations, to see who talked to whom and how much, sorted by bytes;
- Statistics, Protocol Hierarchy, to spot a protocol that should not be there;
- Follow TCP Stream, to read one conversation as text;
- File, Export Objects, to save the files that crossed the network in HTTP, SMB and other protocols, which may be malware and
  are handled as such.

Infection traffic often looks dull, for instance a machine that connects to the same outside address every sixty seconds, at any hour, on an
unusual port, with small packets each time. That regular beat is a beacon, and lesson 11.2 shows one.

## What Logs Are For

Logs answer who did what, when and from where, but only if someone decided beforehand what to log, where to keep it and for how
long. A log policy says which systems log which events, at what level of detail, where the logs are sent, who may read them, and
how long they are kept, often a year or more, since many intrusions are found months after they started. Every system's clock is
set from the same time source (lesson 4.8), or the timeline falls apart.

Logs have legal weight of their own. They carry more weight when they were kept as part of normal business, in the same way every
day, than when they were gathered after the trouble started, and more again when their integrity can be shown, by sending copies
to a separate collector and by hashing what is handed over. Logs hold personal data, such as names, addresses and what people
did, so the data protection law applies to them, and users should be told, in the policy and in a login banner, that their use of
the system is logged.

## Collecting from a Live Machine

Tools such as CyLR on Windows collect a fixed set of logs and system files from a running machine in one go, for analysis
elsewhere. On Linux the same can be done by hand or with a short script, copying `/var/log`, the journal, the login records and
the shell histories to your own drive with a hash list, which is how lesson 11.3 takes the logs off its machine. Sending the output to another machine instead of a local drive is
covered in lesson 5.7.

## Linux Logins in the Logs

On Linux, logins and changes leave lines like these in `/var/log/auth.log` or the journal:

- `Accepted password for` or `Accepted publickey for`, a successful SSH login, with the method and the address;
- `Failed password for`, and `Failed password for invalid user`, a failed one, the second for a name that does not exist;
- `session opened for user` and `session closed for user`, from PAM;
- `authentication failure`, `password changed for`, `new user: name=`, `new group: name=`;
- `sudo:` with `COMMAND=`, every command run through sudo, and `FAILED SU` for a failed `su`.

The method in the SSH line and the terminal tell the kind of login. A local console uses a `tty`, a remote shell a `pts`.
`last` reads the successful logins from `/var/log/wtmp`, `lastb` the failed ones from `/var/log/btmp`, and `lastlog` the last login
of every account.

## Windows Logins in the Event Log

The Windows Security log records each event with a number. The ones an investigator checks first:

| Event | Meaning |
|---|---|
| 4624 | an account logged on |
| 4625 | a logon failed |
| 4634, 4647 | logoff, and a logoff the user started |
| 4648 | a logon with credentials named explicitly, as `runas` or a spraying tool does |
| 4672 | special privileges given to a new logon, an administrator logging in |
| 4688 | a new process was created |
| 4697 | a service was installed (Security log); 7045 is the same in the System log |
| 4720, 4722, 4724, 4726 | an account was created, enabled, had its password reset, was deleted |
| 4728, 4732 | a member was added to a global or a local security group |
| 4740 | an account was locked out |
| 5140 | a network share was accessed |
| 1102 | the Security log was cleared, which an intruder does to cover tracks |
| 4768, 4769, 4771 | Kerberos: a ticket-granting ticket requested, a service ticket requested, pre-authentication failed |

Events 4624 and 4625 carry a logon type, which says how the logon happened, with 2 for the keyboard, 3 over the network (a shared
folder), 4 a scheduled task, 5 a service, 7 unlocking the screen, 8 over the network with the password in clear text, 10 Remote
Desktop, 11 with cached credentials when the domain controller could not be reached. A failed logon also carries a status code,
for instance `0xC000006A` for a wrong password, `0xC0000064` for a user name that does not exist and `0xC0000234` for a locked
account. Many wrong passwords for one account suggest guessing; one password tried against many accounts suggests spraying.

Other logs fill in the rest. Remote Desktop sessions appear in the TerminalServices logs, with event 21 for a session logon and
25 for a reconnection. The Task Scheduler log records a task registered (106), updated (140), deleted (141), started (200) and
finished (201). PowerShell writes the start of an engine (400 and 800 in the Windows PowerShell log) and, if module and script
block logging are on, the commands and scripts themselves (4103 and 4104). Windows XP and Server 2003 used older numbers; add
4096 to an old event, 528 for a logon, to get its modern number, 4624.

DeepBlueCLI, a PowerShell script, reads these logs and points out the patterns of common attacks. Lesson 11.4 reads Windows logs on
Linux with python-evtx, and on Linux's own logs the same work is done with `grep`, `awk` and `journalctl` (lesson 11.3).

## A Way Through the Logs

A checklist by Anton Chuvakin and Lenny Zeltser sets out a sound order of work, in eight steps, which we put in our own words:

1. Find out which log sources and tools you have.
2. Bring copies of the logs to one place.
3. Remove the routine noise, once you have checked that it is harmless.
4. Check whether the time stamps can be trusted, and in which time zone each log writes.
5. Look first at changes, failures, errors, status changes and administrator actions, and at whatever is unusual for this
   network.
6. Work backwards from now, to rebuild what happened after the incident and before it.
7. Put the activities of different logs side by side.
8. Form a theory of what happened, and use the logs to prove or disprove it.

Choosing in advance to look only at certain addresses, accounts or hours is a filtered review. It is quick, and its risk is that
you miss what you did not think to filter for, so widen the filter once you have a theory.

On a web server, the signs worth a second look are bursts of requests for files that do not exist (404), pieces of SQL or HTML
inside a requested address, requests for file types the site does not use, many 401 and 403 answers, odd 400 and 500 errors, a
200 answer for a file that is not yours, and the service starting and stopping when nobody planned it. Look at every server
behind a load balancer, not only one. On a firewall, look at both directions, at large transfers, and at changes to its own
accounts and rules.

## Collect in One Place

A SIEM (security information and event management system) gathers logs from many machines, keeps them for a set time, makes them
searchable, puts related events together and raises an alert when a rule matches. It does not repair an attacked machine on its
own; responding is the work of people, or of a separate automation tool someone set up for it. Well-known stacks include the
Elastic Stack (Elasticsearch to store and search, Logstash or Beats to collect, Kibana to show), Splunk, and open-source systems
such as Wazuh. Lesson 11.5 builds the core of one with nothing but rsyslog, so that you see what the big products do underneath.

## Sources

- Anton Chuvakin and Lenny Zeltser, Critical Log Review Checklist for Security Incidents, version 3, licensed CC BY 3.0.
- Microsoft Learn, Audit logon events and Event 4624, 4625, for the event numbers, logon types and status codes.
- Wireshark User's Guide, display filters, statistics and export objects.
- RFC 7011, IPFIX protocol specification.
- NIST SP 800-92, Guide to Computer Security Log Management, September 2006.
