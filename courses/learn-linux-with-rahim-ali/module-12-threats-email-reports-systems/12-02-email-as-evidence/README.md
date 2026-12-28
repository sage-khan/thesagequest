# 12.2 Email as evidence

*What the headers say, and what they cannot hide*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## How mail moves

This lesson is about email as evidence.

It is where many attacks begin.

Here is how mail moves.

**How mail moves**

| Protocol | Does | Ports |
|---|---|---|
| SMTP | sends mail, server to server | 25; 587 or 465 from a client |
| POP3 | downloads mail; often deletes it from the server | 110, 995 with TLS |
| IMAP | reads mail on the server; it stays there | 143, 993 with TLS |
| webmail | mail in a browser; it stays with the provider | 443 |

And one warning from Rahim.

## Reading the headers

Now two messages on the lab machine.

Here is the mailbox.

![Two messages in the mailbox. The second says it is from the chief executive.](images/mail-00-list.png)

*Two messages in the mailbox. The second says it is from the chief executive.*

Now open the headers of the first message.

![Read from the bottom up. The server adds Return-Path, the envelope sender, when it delivers. Each server adds a Received line on top: who passed it on, to whom, and when. Below them, the sender's fields: From, To, Subject, Date. Postfix added Message-Id. No server wrote these two. Our own mail program added them when it listed the mailbox. Work on a copy.](images/mail-01-headers.png)

*Read from the bottom up. The server adds Return-Path, the envelope sender, when it delivers. Each server adds a Received line on top: who passed it on, to whom, and when. Below them, the sender's fields: From, To, Subject, Date. Postfix added Message-Id. No server wrote these two. Our own mail program added them when it listed the mailbox. Work on a copy.*

Now look at the last two lines. No server wrote them. Our own mail program added them, just by listing the mailbox. So work on a copy, never on the original. Remember who wrote what.

Now the attachment.

![MIME splits the message into parts; the attachment is Base64 text.](images/mail-02-mime.png)

*MIME splits the message into parts; the attachment is Base64 text.*

Decode it, and check it.

![The attachment decoded out of the mailbox. Same hash as the file that was sent.](images/mail-03-decode.png)

*The attachment decoded out of the mailbox. Same hash as the file that was sent.*

Now the forged one.

![Return-Path: the envelope sender, not the chief executive. Received: written by Postfix here, taking it from local user 1000. From: whatever the sender typed.](images/mail-04-spoof.png)

*Return-Path: the envelope sender, not the chief executive. Received: written by Postfix here, taking it from local user 1000. From: whatever the sender typed.*

That is the lesson.

## Where mail is kept

Mail is kept in different places.

**Where mail is kept**

| Where | What |
|---|---|
| Outlook on Windows | a .pst in Documents\Outlook Files, or an .ost for Exchange and 365; readpst converts it on Linux |
| Linux mail servers | mbox, one file per mailbox; or Maildir, one file per message |
| webmail | with the provider; on the laptop only traces in the browser's history and cache |

Webmail needs a different route.

Then we clean up.

![Mail server and mailbox removed, and sudo locked.](images/mail-05-clean.png)

*Mail server and mailbox removed, and sudo locked.*

## Your turn

Now read your own mail as evidence.

A short check. Which header did a server write, not the sender?

The Received header, which each server adds on the way. A suspect read mail with POP3. Where may the only copy be?

On the suspect's computer. Trust what the servers wrote, and check what the sender wrote. Next, writing the report.

## Your turn

1. Set up local mail, and send yourself a message with an attachment.
2. Read its headers from the bottom up, and decode the attachment; compare hashes.
3. Send one with a forged From, and find what gives it away.

## Check yourself

1. Which header did a server write, not the sender?

   - From
   - Subject
   - Received
   - To

   <details><summary>Answer</summary>Received. Each server adds one on top.</details>

2. A suspect read mail with POP3. Where may the only copy be?

   - on the provider's server
   - on the suspect's computer
   - in the router
   - nowhere

   <details><summary>Answer</summary>on the suspect's computer. POP3 often deletes the server copy.</details>

## Sources

- RFC 5321 (SMTP), RFC 5322 (message format), RFC 2045 (MIME), RFC 1939 (POP3), RFC 9051 (IMAP), RFC 8314 (mail over TLS)
- Microsoft Support: Outlook data files
- readpst and GNU Mailutils manuals
- Rahim's incident response programme, session 4.2
