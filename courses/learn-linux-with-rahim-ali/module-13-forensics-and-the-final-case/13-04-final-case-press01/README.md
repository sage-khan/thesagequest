# 13.4 Final case: press01

*A small server was broken into. Find out how*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 13](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The call

This is the final case, press01. Meet the shop.

> **Lantern Print House runs one server, press01, with its order database and logins for its designers**  
> A made-up shop. Everything in this case was staged by us on the lab machine, and removed afterwards.

And the call that started it.

> **The owner calls to say a process called kworker is busy on press01, and nobody started it**  
> We are asked to find out what happened, and to write it up.

We work in order.

**Our order of work**

1. Memory and connections first, then the disk, lesson 10.2.
2. Who logged in, and from where.
3. What changed in accounts, programs and ways back in.
4. What crossed the network, and what was read.
5. A timeline, alternative explanations, then the report.

## Who got in

Start with the logins. We read the log only from the time the trouble began, so older lines do not get in the way.

![From the break-in on, the log shows twelve failed passwords for designer1, all from one address. A guess every few seconds means a program, not a person.](images/press-00-fails.png)

*From the break-in on, the log shows twelve failed passwords for designer1, all from one address. A guess every few seconds means a program, not a person.*

Then we find the login that worked.

![Then a password that worked, from the same address.](images/press-01-accepted.png)

*Then a password that worked, from the same address.*

What did designer1 do next?

![designer1 ran a script from /tmp as root. The script is gone.](images/press-02-sudo.png)

*designer1 ran a script from /tmp as root. The script is gone.*

## What they left

Check the accounts.

![Two accounts with user number 0. Only root should have it. The log shows when sysupd was made.](images/press-03-uid0.png)

*Two accounts with user number 0. Only root should have it. The log shows when sysupd was made.*

Look for SUID files.

![A new SUID file, hidden by its dot, is a shell that runs as root for anyone.](images/press-04-suid.png)

*A new SUID file, hidden by its dot, is a shell that runs as root for anyone.*

Check the services.

![A service with a harmless-sounding name, enabled at boot. It starts kworker from a hidden folder in /tmp.](images/press-05-service.png)

*A service with a harmless-sounding name, enabled at boot. It starts kworker from a hidden folder in /tmp.*

And the busy process.

![The busy kworker. Real kernel workers have no program file. Its program and its script were deleted while it runs.](images/press-06-process.png)

*The busy kworker. Real kernel workers have no program file. Its program and its script were deleted while it runs.*

Check the scheduled jobs.

![And a cron line to start it again.](images/press-07-cron.png)

*And a cron line to start it again.*

And then the SSH keys of each user.

![A key added to designer1's account gives a way in without the password.](images/press-08-key.png)

*A key added to designer1's account gives a way in without the password.*

What was installed?

![socat was installed during the same minutes.](images/press-09-dpkg.png)

*socat was installed during the same minutes.*

## What left the machine

Watch the network.

![Every twenty seconds, a connection to 198.51.100.7, port 8082.](images/press-10-beacon.png)

*Every twenty seconds, a connection to 198.51.100.7, port 8082.*

And look at the data they wanted.

![The order database was last changed days ago, but read during the break-in.](images/press-11-orders.png)

*The order database was last changed days ago, but read during the break-in.*

Now put it in order.

![In order, the story runs from the login to the script as root and the new account.](images/press-12-timeline.png)

*In order, the story runs from the login to the script as root and the new account.*

Here is the story.

**What happened**

| Step | Evidence |
|---|---|
| guessed designer1's password over SSH | auth.log: failures, then success, one address |
| became root through sudo | auth.log: the script run as root |
| made ways back in | UID 0 account, SUID shell, service, cron, SSH key |
| called out to its server | the beacon, every 20 seconds |
| read the orders | the database's read time |

But be careful with the last line.

> **Did the orders leave? The read time says they were opened. It does not prove they were sent**  
> Say so in the report, and check the firewall and the outside logs before deciding, lesson 12.3.

And then, what to change.

**What to change**

| Fix | Lesson |
|---|---|
| SSH keys only, no passwords | 5.6 |
| block repeated guessing | 8.5 |
| no sudo for accounts that do not need it | 2.7 |
| send logs to another machine | 11.5 |
| rebuild the server from a clean image; do not just delete what we found | 10.5 |

Finally, we clean up our staging.

![And our staging, removed from the lab machine.](images/press-13-clean.png)

*And our staging, removed from the lab machine.*

Every clue in this case came from a lesson you have already done. Next, the assessment.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Stage this case yourself, with the script from the course notes.
2. Find every trace, and put them on a timeline in UTC.
3. Write the executive summary and the incident report, lesson 12.3.

## Files for this lesson

The [files](files/) folder holds [`build-press01.sh`](files/build-press01.sh), [`attacker-actions.sh`](files/attacker-actions.sh) and [`clean-press01.sh`](files/clean-press01.sh). Its README says how to use them.

## Check yourself

1. Which evidence shows how the attacker got in?

   - the cron line
   - failed then accepted passwords from one address
   - the SUID file
   - the beacon

   <details><summary>Answer</summary>failed then accepted passwords from one address. The rest came after.</details>

2. After finding all this, what is the safe fix?

   - delete the files we found
   - rebuild from a clean image
   - change the kworker name
   - reboot

   <details><summary>Answer</summary>rebuild from a clean image. We cannot be sure we found everything.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Our own staged case on the lab machine
- RFC 5737 documentation addresses
- The lessons of this course

---

Previous: [13.3 The Sleuth Kit timeline](../../module-13-forensics-and-the-final-case/13-03-the-sleuth-kit-timeline/) · Next: [13.5 The assessment](../../module-13-forensics-and-the-final-case/13-05-the-assessment/)
