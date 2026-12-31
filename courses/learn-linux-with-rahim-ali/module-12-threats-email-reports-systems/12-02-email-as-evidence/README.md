# 12.2 Email as evidence

*What the headers say, and what they cannot hide*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 12](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## How mail moves

This lesson is about email as evidence. It is where many attacks begin.

> **Many attacks begin with an email**  
> The kill chain's delivery step, lesson 12.1. Rahim taught how to read one as evidence.

Here is how mail moves.

**How mail moves**

| Protocol | Does | Ports |
|---|---|---|
| SMTP | sends mail, server to server | 25; 587 or 465 from a client |
| POP3 | downloads mail; often deletes it from the server | 110, 995 with TLS |
| IMAP | reads mail on the server; it stays there | 143, 993 with TLS |
| webmail | mail in a browser; it stays with the provider | 443 |

And one warning from Rahim.

> **With POP3, the copy on the laptop may be the only copy**  
> Rahim's warning. Image the disk before anyone opens the mail program.

## Reading the headers

Now two messages on the lab machine.

> **The lab machine holds two messages, one real with an attachment and one with a forged sender**  
> A mail server set to deliver only on this machine. The forged addresses use domains reserved for examples.

Here is the mailbox.

![Two messages in the mailbox. The second says it is from the chief executive.](images/mail-00-list.png)

*Two messages in the mailbox. The second says it is from the chief executive.*

Now open the headers of the first message.

![Read from the bottom up. The server adds Return-Path, the envelope sender, when it delivers. Each server adds a Received line on top, saying who passed it on, to whom, and when. Below them come the sender's fields, From, To, Subject and Date. Postfix added Message-Id. No server wrote these two. Our own mail program added them when it listed the mailbox. Work on a copy.](images/mail-01-headers.png)

*Read from the bottom up. The server adds Return-Path, the envelope sender, when it delivers. Each server adds a Received line on top, saying who passed it on, to whom, and when. Below them come the sender's fields, From, To, Subject and Date. Postfix added Message-Id. No server wrote these two. Our own mail program added them when it listed the mailbox. Work on a copy.*

Now look at the last two lines. No server wrote them. Our own mail program added them, just by listing the mailbox. So work on a copy, never on the original. Remember who wrote what.

> **The sender writes From. Servers write Received**  
> So the lowest Received line is the closest you get to where it started. Each server says only what it saw.

Now the attachment.

![MIME splits the message into parts; the attachment is Base64 text.](images/mail-02-mime.png)

*MIME splits the message into parts; the attachment is Base64 text.*

Decode it, and check it.

![The attachment decoded out of the mailbox. Same hash as the file that was sent.](images/mail-03-decode.png)

*The attachment decoded out of the mailbox. Same hash as the file that was sent.*

Now the forged one.

![Return-Path gives the envelope sender, not the chief executive. Received was written by Postfix here, taking it from local user 1000. From holds whatever the sender typed.](images/mail-04-spoof.png)

*Return-Path gives the envelope sender, not the chief executive. Received was written by Postfix here, taking it from local user 1000. From holds whatever the sender typed.*

That is the lesson.

> **A From line proves nothing. Compare it with Return-Path and the Received lines**  
> Providers add SPF, DKIM and DMARC results in Authentication-Results. Read those too.

## Where mail is kept

Mail is kept in different places.

**Where mail is kept**

| Where | What |
|---|---|
| Outlook on Windows | a .pst in Documents\Outlook Files, or an .ost for Exchange and 365; readpst converts it on Linux |
| Linux mail servers | mbox, one file per mailbox; or Maildir, one file per message |
| webmail | with the provider; on the laptop only traces in the browser's history and cache |

Webmail needs a different route.

> **For webmail, ask the provider through the proper legal process. The laptop shows only that it was used**  
> Rahim noted that browser history shows the visits and the account, while the messages themselves stay with the provider.

Then we clean up.

![Mail server and mailbox removed, and sudo locked.](images/mail-05-clean.png)

*Mail server and mailbox removed, and sudo locked.*

Trust what the servers wrote, and check what the sender wrote. Next, writing the report.

## Your turn

Do these in your practice machine, not on a computer you depend on.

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

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Threats, email and the written report](../reading/threats-email-and-reports.md) (reading)

## Sources

- RFC 5321 (SMTP), RFC 5322 (message format), RFC 2045 (MIME), RFC 1939 (POP3), RFC 9051 (IMAP), RFC 8314 (mail over TLS)
- Microsoft Support: Outlook data files
- readpst and GNU Mailutils manuals
- Rahim's incident response programme, session 4.2

---

Previous: [12.1 Identifying threats](../../module-12-threats-email-reports-systems/12-01-identifying-threats/) · Next: [12.3 Writing the report](../../module-12-threats-email-reports-systems/12-03-writing-the-report/)
