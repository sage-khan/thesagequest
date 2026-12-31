# The Sender Writes From

*An article to go with lesson 12.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Many attacks begin with an email. It is the delivery step of the kill chain from lesson 12.1, and Rahim taught his class to read a message the way an investigator would, header by header. His example message came from a made-up company's scenario, which we leave in his deck. Ours are two messages we sent to ourselves on the lab machine, Ubuntu 26.04.1, with a mail server that delivers only on that machine.

## How Mail Moves

| Protocol | Does | Ports |
|---|---|---|
| SMTP | carries mail from server to server, and from a client to its server | 25 between servers; 587, or 465 with TLS from the start, from a client |
| POP3 | downloads mail to one device | 110, and 995 with TLS |
| IMAP | reads mail where it sits on the server | 143, and 993 with TLS |
| webmail | mail in a browser, kept by the provider | 443 |

SMTP is RFC 5321 (Klensin 2008) [1], and the format of the message itself is RFC 5322 (Resnick 2008) [2]. Rahim's slide gave RFC 5322 for SMTP, which mixes the two up. The TLS ports come from RFC 8314, which says that on 995, 993 and 465 "a TLS handshake begins immediately" (Moore and Newman 2018) [3].

Rahim's warning about POP3 is the one to remember. RFC 1939 says that with POP3 "normally, mail is downloaded and then deleted" (Myers and Rose 1996) [4]. On a laptop that used POP3, the copy on its disk may be the only copy left anywhere, so image the disk before anyone opens the mail program.

## Two Messages in the Lab

```
mail -H
```

GNU Mailutils' -H prints a "header summary to stdout and exit" (GNU Mailutils manual) [5]. The mailbox held two new messages. Number 1 came from Student with the subject Quarterly figures, 30 lines and 1,016 bytes. Number 2 claimed to come from Chief Executive, subject Urgent payment, 12 lines and 413 bytes. Every address in this lab sits on our own machine or in example.com and example.net, domains reserved for examples.

## Reading Down, Reading Up

The mailbox is one mbox file, /var/mail/student, so we printed the first message's headers, everything up to the first empty line.

```
awk '/^$/{exit} {print}' /var/mail/student | cut -c1-130
```

The output has three layers, and who wrote each one matters.

- The first line, From student@linux-lab Tue Dec 22 14:13:08 2026, is the mbox separator. The mail server writes it when it files the message, with the envelope sender and the time.
- Return-Path, X-Original-To, Delivered-To and Received were added by the server, Postfix, on delivery.
- MIME-Version down to From is what the sending program wrote, apart from Message-Id, which carries Postfix's own queue number AF830108D and so came from the server too.

RFC 5321 puts Return-Path there. At final delivery the server "inserts a return-path line at the beginning of the mail data," and that line "preserves the information in the <reverse-path> from the MAIL command" [1], the envelope sender. Received lines stack up the same way. Every server "MUST prepend Received lines to messages; they MUST NOT change the order of existing lines" [1]. The newest is on top, so you read Received lines from the bottom up, and the lowest one is the closest you will get to where the message started. Our message never left the machine, which is why it carries a single Received line, "by linux-lab (Postfix, from userid 1000)," stamped Tue, 22 Dec 2026 14:13:07 +0500 (PKT).

The last two lines, X-IMAPbase and X-UID, came from none of them. Our own mail program wrote them into the mailbox when mail -H listed it. The first number of X-IMAPbase, 1797930806, is a Unix time, and it converts to 09:13:26 UTC, 14:13:26 on the lab's clock, twenty seconds after delivery. Simply reading the mailbox changed it. Work on a copy, always.

## The Attachment

```
grep -n -i '^MIME-Version\|^Content-Type\|^Content-Transfer-Encoding\|^Content-Disposition\|boundary=' /var/mail/student | head -12 | cut -c1-120
```

MIME split the message into parts at the boundary string named on line 8. The text part was text/plain in UTF-8, sent as 8bit. The attachment, figures.csv, was application/octet-stream with Content-Transfer-Encoding base64, one of the encodings RFC 2045 defines (Freed and Borenstein 1996) [6]. So the attachment travels as plain text, and we can decode it straight out of the mailbox with Python's mailbox module.

```
cd ~/mail-lab/out; python3 -c "import mailbox;m=list(mailbox.mbox('/var/mail/student'))[0];[open(p.get_filename(),'wb').write(p.get_payload(decode=True)) for p in m.walk() if p.get_filename()]"; ls -l; sha256sum figures.csv ../figures.csv | cut -c1-20,65-
```

The decoded figures.csv was 29 bytes, and its SHA-256 began 79737677f42a1af4fa7a, the same as the file we had sent. The attachment in evidence is the one that left the sender.

## The Forged One

Then the second message's headers.

```
awk 'BEGIN{n=0} /^From /{n++} n==2 && /^$/{exit} n==2{print}' /var/mail/student | cut -c1-130
```

From said Chief Executive <ceo@example.com>. Everything the servers wrote disagreed. The separator line and Return-Path both gave billing@example.net, the envelope sender we had typed on the command line. The only Received line read "by linux-lab (Postfix, from userid 1000)," so Postfix took the message from local user 1000 on this very machine. No chief executive's server ever touched it. Its Message-Id and Date, with (PKT) in Postfix's style, were added by Postfix as well, since our forged message carried neither.

None of this surprises the people who wrote the standard. RFC 5321 says it "is feasible for even fairly casual users" to create messages "that will trick a naive recipient into believing that they came from somewhere else" [1]. RFC 5322 defines From as "the author(s) of the message" [2], which is a claim and nothing more.

## What the Receiving Server Adds

Real mail providers check the sender's domain on arrival and record the result. Our local server ran no checks, so these lines are missing from our lab, and the lesson only mentions them in passing. They are worth knowing by name.

| Check | What it tests |
|---|---|
| SPF | whether the sending host may use the domain in the envelope sender (Kitterman 2014) [7] |
| DKIM | a signature by which "the signing domain" claims "some responsibility for a message" (Crocker et al. 2011) [8] |
| DMARC | whether the domain in From matches a domain that passed SPF or DKIM, and what its owner asks receivers to do when it does not (Herr and Levine 2026) [9] |
| Authentication-Results | the header in which the receiver writes those results down (Kucherawy 2019) [10] |

DMARC calls the domain in From the Author Domain, "the domain name of the apparent author as extracted from the RFC5322.From header field" [9]. Our forgery shows why that check exists. The envelope said example.net and From said example.com, two domains with nothing in common, so DMARC would find no alignment. DMARC itself was revised in May 2026, and RFC 9989 now obsoletes RFC 7489 [9]. Bear in mind too that each of these lines was written by a server on the way, so an Authentication-Results line deserves trust only when your own provider's server wrote it.

## Where Mail Is Kept

| Where | What |
|---|---|
| Outlook on Windows | a .pst file, by default in `Users\<name>\Documents\Outlook Files`; Exchange and Microsoft 365 accounts keep an .ost cache instead |
| Linux mail servers | mbox, one file per mailbox, or Maildir, one file per message |
| webmail | with the provider; the laptop holds only traces in the browser's history and cache |

Microsoft gives that folder for Windows 10 and 11, and notes that accounts "not accessed by POP or IMAP" have no .pst and "may have an Offline Folders (.ost) file" instead (Microsoft Support) [11]. On Linux, readpst will "convert PST (MS Outlook Personal Folders) files to mbox and other formats" (libpst, readpst(1)) [12]. For webmail, Rahim's advice was to ask the provider for the messages through the proper legal process. The laptop can show only that the account was used.

We cleaned up at the end. The lab folder and /var/mail/student were gone, Postfix was removed and sudo locked.

## Exercises

Allow forty minutes, in a virtual machine.

1. Install a mail server that delivers only on the machine, and send yourself a message with a small attachment.
2. Copy the mailbox, then read the copy's headers and say who wrote each line.
3. Decode the attachment and compare its hash with the file you sent.
4. Send a second message with a made-up From in example.com and an envelope sender in example.net.
5. List every line that gives the forgery away.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which header did a server write, not the sender?
   <details><summary>Answer</summary>Received. Each server adds one on top of the others.</details>
2. A suspect read mail with POP3. Where may the only copy be?
   <details><summary>Answer</summary>On the suspect's computer, since POP3 normally deletes the server's copy after download.</details>
3. Why did the mailbox change after we only listed it?
   <details><summary>Answer</summary>The mail program wrote X-IMAPbase and X-UID into it. That is why the work is done on a copy.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's rule is short. Trust what the servers wrote, and check what the sender wrote. In the next lesson we write the report.

## References

1. Klensin 2008, "Simple Mail Transfer Protocol," RFC 5321, IETF, October 2008, https://www.rfc-editor.org/rfc/rfc5321.txt. Accessed 22 December 2026.
2. Resnick 2008, "Internet Message Format," RFC 5322, IETF, October 2008, https://www.rfc-editor.org/rfc/rfc5322.txt. Accessed 22 December 2026.
3. Moore and Newman 2018, "Cleartext Considered Obsolete: Use of Transport Layer Security (TLS) for Email Submission and Access," RFC 8314, IETF, January 2018, https://www.rfc-editor.org/rfc/rfc8314.txt. Accessed 22 December 2026.
4. Myers and Rose 1996, "Post Office Protocol - Version 3," RFC 1939, IETF, May 1996, https://www.rfc-editor.org/rfc/rfc1939.txt. Accessed 22 December 2026.
5. GNU Mailutils, "mail," GNU Mailutils manual, https://mailutils.org/manual/. Accessed 22 December 2026.
6. Freed and Borenstein 1996, "Multipurpose Internet Mail Extensions (MIME) Part One: Format of Internet Message Bodies," RFC 2045, IETF, November 1996, https://www.rfc-editor.org/rfc/rfc2045.txt. Accessed 22 December 2026.
7. Kitterman 2014, "Sender Policy Framework (SPF) for Authorizing Use of Domains in Email, Version 1," RFC 7208, IETF, April 2014, https://www.rfc-editor.org/rfc/rfc7208.txt. Accessed 28 December 2026.
8. Crocker et al. 2011, "DomainKeys Identified Mail (DKIM) Signatures," RFC 6376, IETF, September 2011, https://www.rfc-editor.org/rfc/rfc6376.txt. Accessed 28 December 2026.
9. Herr and Levine 2026, "Domain-Based Message Authentication, Reporting, and Conformance (DMARC)," RFC 9989, IETF, May 2026, https://www.rfc-editor.org/rfc/rfc9989.txt. Accessed 28 December 2026.
10. Kucherawy 2019, "Message Header Field for Indicating Message Authentication Status," RFC 8601, IETF, May 2019, https://www.rfc-editor.org/rfc/rfc8601.txt. Accessed 28 December 2026.
11. Microsoft Support, "Find and transfer Outlook data files from one computer to another," https://support.microsoft.com/en-us/outlook/find-and-transfer-outlook-data-files-from-one-computer-to-another. Accessed 22 December 2026.
12. libpst, "readpst(1)," Debian manual page, bookworm, https://manpages.debian.org/bookworm/pst-utils/readpst.1.en.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
