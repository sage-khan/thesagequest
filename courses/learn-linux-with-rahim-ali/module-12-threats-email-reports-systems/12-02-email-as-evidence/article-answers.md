# 12.2 Email as evidence, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps install a mail server, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `sudo apt install postfix mailutils`, choosing "Local only" when asked, then `echo hello | mail -s test -A note.txt student`. `mail -H` lists the message.
2. `cp /var/mail/student ~/mail-lab/mbox-copy`, and read only the copy. The first line, `From student@... Tue Dec 22 ...`, is the mbox separator, written when the message was filed. Return-Path, X-Original-To, Delivered-To and Received were added by Postfix at delivery, and Message-Id carries Postfix's queue number, so it came from the server too. MIME-Version down to From is what the sending program wrote.
3. The lesson's small Python line with the `mailbox` module writes each attachment under its own name, decoded from base64. `sha256sum` of that file and of the original match.
4. `mail -s 'Urgent payment' -r billing@example.net -a 'From: Chief Executive <ceo@example.com>' student` sends a message whose From says example.com while the envelope says example.net. The exact options depend on the mail program; check its manual.
5. The separator line and Return-Path give `billing@example.net`, not the From address. The only Received line says the message came "from userid 1000" on this machine, so no server of example.com ever touched it. Message-Id and Date were added by Postfix. On a real receiving server, Authentication-Results would also show SPF and DMARC failing for the From domain.
