# 8.6 The final project

*One server, everything you learned, and a mark*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## His exercise

Every course needs an end that shows what you can do. Rahim set his class this exercise.

**Rahim's final exercise**

1. A server rented in the cloud.
2. A web stack with a database, and WordPress.
3. A domain name and HTTPS.
4. fail2ban for SSH and the web server.
5. Extra points for Ansible, more for Docker with Ansible.
6. 40 points. 70 percent to pass.

We keep his idea, and his pass mark.

**Our version, on one test machine**

| Part | Lessons |
|---|---|
| web server, PHP page, database | 7.1, 7.4 |
| HTTPS, firewall, fail2ban | 7.5, 8.5 |
| backup with checksums, a restore test | 5.7, 7.2 |
| a check every five minutes | 4.7, 5.4 |
| audit rules and a playbook | 8.5, Part 9 |

## Building and proving

A script builds the whole server. As always, read a script before you run it.

![One script builds it. Read it before you run it.](images/final-00-setup.png)

*One script builds it. Read it before you run it.*

The shop is online.

![The shop's page, over HTTPS, reading the database.](images/final-01-page.png)

*The shop's page, over HTTPS, reading the database.*

Its certificate is the machine's own.

![Made by the machine for itself, and signed by itself.](images/final-01b-cert.png)

*Made by the machine for itself, and signed by itself.*

That part of his exercise was never in a lesson of its own, so here it is.

> **Two commands, a2enmod ssl and a2ensite default-ssl, give Apache HTTPS**  
> They use the test certificate of the ssl-cert package. A public site needs one from an authority such as Let's Encrypt, which first checks that you control the domain.

Now the backup.

![Database and web files, with a checksum file. Both checksums match.](images/final-02-backup.png)

*Database and web files, with a checksum file. Both checksums match.*

And its checksums. Then comes the real test, which is to restore it.

![Restored into a scratch database, it shows the same three orders.](images/final-03-restore.png)

*Restored into a scratch database, it shows the same three orders.*

That step is the one most people skip.

> **A backup you have never restored is a hope, not a backup**  
> Rahim's cron case study copied files every minute. Ours adds a checksum and a restore, the two checks that make a copy trustworthy.

Two timers keep it going.

![Two timers run the backup each night and the check every five minutes.](images/final-04-timers.png)

*Two timers run the backup each night and the check every five minutes.*

And both leave a trail.

![Each run leaves a line in the journal.](images/final-05-watch.png)

*Each run leaves a line in the journal.*

## Marked by a script

Then the check script marks the server.

![Twelve checks. 40 of 40. A pass.](images/final-06-check.png)

*Twelve checks. 40 of 40. A pass.*

Full marks. Now we break two things, and mark it again.

![The database stopped, and one file made executable. Below 70 percent.](images/final-07-broken.png)

*The database stopped, and one file made executable. Below 70 percent.*

Not enough to pass. Read the failures, fix them one by one, and check again.

![Fixed in a calm order, and marked again.](images/final-08-fixed.png)

*Fixed in a calm order, and marked again.*

Some parts of his exercise need a server on the internet.

> **Two parts of his exercise, a domain name and a certificate from Let's Encrypt, need a real server**  
> Do them when you rent one. Avoid panels whose installer runs as root straight from the internet, as lesson 7.7 showed.

In our lab, we removed it all.

![All removed again, sudo locked.](images/final-09-clean.png)

*All removed again, sudo locked.*

> **As in his exercise, extra credit for doing it again with Ansible**  
> Turn each part into a task in a playbook (lesson 8.2), run it on a fresh machine, and mark it with the same script.

And, as Rahim offered, extra credit. This was the Linux part. Next comes what Rahim built it for, incident response.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Build the shop on a test machine, by hand or with the setup script after reading it.
2. Prove your backup by restoring it, and keep the commands in your notes.
3. Run the check script. 28 of 40 passes. Then break something and find it.

## Files for this lesson

The [files](files/) folder holds [`setup-project.sh`](files/setup-project.sh), [`check-project.sh`](files/check-project.sh) and [`remove-project.sh`](files/remove-project.sh). Its README says how to use them.

## Check yourself

1. When is a backup proven?

   - when the file exists
   - when it has been restored and checked
   - when it is large
   - when it is encrypted

   <details><summary>Answer</summary>when it has been restored and checked. Only a restore shows the copy can bring the data back.</details>

2. The check gives 26 of 40. What do you do first?

   - reinstall the server
   - read the FAIL lines and fix one thing at a time
   - turn off the firewall
   - run it again until it passes

   <details><summary>Answer</summary>read the FAIL lines and fix one thing at a time. The calm order from lesson 8.3.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- Rahim's case study [Final exercise](../../rahim-ali/case-studies.md#final-exercise)

## Sources

- Rahim's final exercise, NextCloud and cron case studies
- Ubuntu Server documentation: Apache2 modules, HTTPS; make-ssl-cert(8); letsencrypt.org: how it works
- final-project/setup-project.sh, check-project.sh, remove-project.sh (this course)
- sha256sum(1), mariadb-dump(1), systemd.timer(5), Ubuntu 26.04

---

Previous: [8.5 Closing the doors](../../module-8-containers-automation-cluster/8-05-closing-the-doors/) · Next: [9.1 What an incident is](../../module-9-understanding-and-managing-incidents/9-01-what-an-incident-is/)
