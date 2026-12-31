# Threats, Email and the Written Report

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 12](../README.md). Goes with lessons [12.1](../12-01-identifying-threats/), [12.2](../12-02-email-as-evidence/) and [12.3](../12-03-writing-the-report/).

The last block of Rahim's programme looked outwards and then back at the desk, at who attacks and how they are described, how an
email is read as evidence, and how the whole investigation is written up. Lessons 12.1 to 12.3 follow it. This reading holds every
point of those sessions and of the forensics lectures on threats that went with them.

## Threat Intelligence

Threat intelligence is knowledge about attackers that helps you decide something, such as what to block, what to watch, what to spend on.
It comes at four levels. Strategic intelligence is for management, on who is likely to attack an organisation like yours and why.
Operational intelligence is about a campaign under way. Tactical intelligence describes how attackers work, their tactics,
techniques and procedures (TTPs). Technical intelligence is the list of concrete signs, addresses, domains and file hashes, that a
machine can act on.

Producing it follows a cycle. You decide what you need to know, collect, process the raw material, analyse it, give the result to the
people who use it, and take their feedback into the next round.

An APT (advanced persistent threat) is an attacker with the skill, money and patience to stay inside a network for months,
usually for espionage or sabotage, and usually well organised. Most attacks are not APTs; they are large-scale campaigns against
anyone who is vulnerable, while a targeted attack picks one organisation. A watering hole attack infects a website the targets
are known to visit, rather than the targets themselves.

## Signs and How Much They Hurt

An indicator of compromise (IOC) is a trace that an attack has happened, such as the hash of a known malware file, an address it
calls, or a file name it creates. An indicator of attack (IOA) points to the attacker's intent while it is happening, such as a
word processor starting a shell. NIST separates precursors, signs that an attack may come (a vulnerability scan of your servers,
a threat in a forum), from indicators, signs that one is happening or has happened.

The pyramid of pain, drawn by David Bianco, ranks indicators by how much it costs the attacker when you block them. At the bottom,
hash values are trivial to change; then addresses, then domain names, then the artifacts a tool leaves on the network and on the
host, then the tools themselves, and at the top the TTPs, which are hard to change because they are the way the attacker works.
Defences built on TTPs last longest.

The cyber kill chain of Lockheed Martin splits an intrusion into seven steps, namely reconnaissance, weaponisation, delivery,
exploitation, installation, command and control, and actions on the objective. Breaking any link stops the attack. MITRE ATT&CK
describes the same ground in far more detail, as a matrix of tactics and the techniques used for each, each with a number such as
T1098.004 for adding an SSH key to keep access (lesson 3.4 met it).

Intelligence is shared in agreed formats, so that one team's findings can be loaded by another's tools. STIX describes threats,
indicators and their relations; TAXII is the protocol that carries STIX between systems. OpenIOC was an earlier XML format for
indicators, and VERIS a vocabulary for describing incidents, used by the Verizon breach reports. MISP is an open-source platform
for storing and sharing indicators within a community, and national CERTs and agencies publish reports with indicators for
current campaigns.

## How Attacks Get In

NIST lists the common ways in, called attack vectors, as removable media, attrition (brute force against a password or a service),
the web, email and its attachments, impersonation (a spoofed sender, a fake site), improper use by an authorised user, and loss
or theft of equipment. The ten incident types most organisations meet, and the first control against each, fit the same list:

- unauthorised attempts to reach systems or data, met with strong authentication and least privilege;
- privilege escalation, met with patching and with narrow `sudo` rules (lesson 8.5);
- insider threats, met with logging, separation of duties and quick removal of access when people leave;
- phishing, met with mail filtering and with users who report;
- malware, met with updates, endpoint protection and allow lists;
- denial of service, met with capacity, rate limits and the provider's filtering;
- man-in-the-middle attacks, met with encryption and with checking keys (lesson 5.5 checks an SSH fingerprint);
- password attacks, met with long passwords, lockouts and keys instead of passwords;
- web application attacks, met with input checking and a patched stack (Module 7);
- advanced persistent threats, met with all of the above and with someone watching the logs.

Risk is the likelihood of an event combined with its impact, often scored as their product. A likely event with a small impact
and a rare event with a large one can carry the same risk.

## Software Weapons

The forensics lectures sorted malicious software by what it does. Viruses infect other files. A file infector attaches to
programs, a boot-sector virus to the first sector of a disk, a macro virus to documents, and a polymorphic virus changes its own
code with each copy to escape signatures. Worms spread on their own, trojans hide in something useful, spyware reports what a user
does, and rootkits hide the rest.

Several old tricks still work. Path traversal asks a web application for `../../etc/passwd` instead of a file in its own folder,
which is why a web server's settings limit the folders it may serve (Module 7). An attack on a dependency replaces a library the program trusts, or puts a malicious library earlier in the search
path. File names can hide, with a space at the end, a leading dash that a command reads as an option (lesson 3.2), or a double
extension. An entry in the hosts file can send a bank's name to the attacker's address (lesson 5.10 shows how
the hosts file is read before DNS). A design flaw is wrong in the
plan, for instance a protocol without authentication, while an implementation flaw is a mistake in otherwise sound code, such as
a missing length check.

In court, a defendant may claim that malware on the machine did what the evidence shows, the "trojan horse defence". The answer is
a careful examination that either finds such malware or shows, from the timeline and the traces, that the actions were a
person's.

## Email as Evidence

Mail moves between servers with SMTP, on port 25 between servers and port 587 (or 465 with TLS from the start) when a mail program
submits a message. Users read it with POP3 (port 110, or 995 with TLS), which usually downloads and removes the mail, or IMAP (143,
or 993 with TLS), which keeps it on the server; webmail does the same through a browser over HTTPS.

Every server that handles a message adds a `Received:` line at the top of the header, so the header is read from the bottom up, and
the lowest `Received:` line is nearest to the sender. Lines below a server you trust can be forged by the sender, lines above it
cannot. The `From:` line is whatever the sender typed; `Return-Path:` holds the address used in the SMTP envelope, where bounces
go. `Message-ID:` should be unique and its domain should fit the sending system. Fields starting with `X-` are added by particular
programs, some webmail services among them recording the address of the sender's computer, and `Authentication-Results:` records
the receiving server's checks of SPF (was the sending server allowed for this domain), DKIM (does the signature match) and DMARC
(what the domain asks receivers to do when they fail).

Attachments travel inside the message as MIME parts, usually encoded in Base64. `base64 -d` turns a copied part back into the file,
and that file is handled as a possible sample (lesson 10.4).

Mail is stored in a few formats. Outlook keeps a PST file for personal folders and an OST file as an offline copy of an Exchange
mailbox. On Linux, mbox keeps a whole folder in one file, each message starting with a line beginning `From `, and Maildir keeps
one file per message in the folders `cur`, `new` and `tmp`. Thunderbird uses mbox by default. Webmail leaves its traces in the
browser instead, in the history database (`places.sqlite` for Firefox, `History` for Chrome, both SQLite) and in the cache, and the
words of a message may still be found in memory or swap with `strings` and `grep`.

Phishing mails and fake offers are read the same way, and the header usually gives them away long before the content does.

## Writing It Up

A report answers the five Ws, who, what, when, where and why, and how. It is written for several audiences at once, which is why
it has layers. The executive summary, on one page, says what happened, what it cost or may cost, what has been done and what
management must decide, without jargon. The technical part gives the timeline, in UTC, in a table of time, source, event and
meaning, then the indicators, the cause and the fixes. Legal readers need the evidence trail, and regulators the facts the law
asks for.

A forensic report, the formal account of an examination, usually has these sections:

- the case details, the request and the questions the examiner was asked to answer;
- the examiner, with the training and experience that matter for this case;
- the list of evidence, each item with its number, description and hashes;
- the tools and their versions, and the procedures followed;
- the findings, each one tied to the evidence it rests on;
- the conclusions, limited to what the findings support;
- appendices with the detailed listings.

The NIJ guide for examining digital evidence splits the examination into extraction and analysis. Physical extraction works on
the whole drive regardless of file systems, for keyword searches, file carving and the partition structure. Logical extraction works
through the file system, to files, deleted files, unallocated space and slack. The analysis then asks four kinds of question. A
timeframe analysis puts events in order. A data hiding analysis looks for what was hidden, such as mismatched extensions,
encrypted containers, hidden partitions and alternate data streams. An application and file analysis looks at what programs and
files say about the user. An ownership and possession analysis asks who created, changed or had access to the files.

Before a report leaves, someone as qualified as you, or more, reads it for gaps, because in court that is exactly what the other
side will do. Notes are part of the record; if you did not write it down, it did not happen.

## Sources

- NIST SP 800-61 Revision 2 (2012), for the attack vectors, precursors and indicators; Revision 3 (2025) for the current guide.
- David J. Bianco, "The Pyramid of Pain," Enterprise Detection and Response blog, 2013.
- Lockheed Martin, The Cyber Kill Chain; MITRE ATT&CK, attack.mitre.org.
- OASIS, STIX 2.1 and TAXII 2.1 specifications; MISP project documentation.
- RFC 5321 (SMTP), RFC 5322 (Internet Message Format), RFC 2045 (MIME), RFC 7208 (SPF), RFC 6376 (DKIM), RFC 7489 (DMARC).
- U.S. National Institute of Justice, Forensic Examination of Digital Evidence: A Guide for Law Enforcement, April 2004.
