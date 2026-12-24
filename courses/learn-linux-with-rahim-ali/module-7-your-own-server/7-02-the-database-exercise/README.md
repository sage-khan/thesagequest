# 7.2 The database exercise

*Accounts, a table filled every minute, a dump, and a copy on a second server*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The exercise

Rahim closed his database day with an exercise.

First, an account that may only read.

**Rahim's case study**

1. A read-only account.
2. An account with admin rights on the local network.
3. A database in your own name, with a table that a script fills every minute with an ID and the date and time.
4. A backup of that database on the instructor's machine.

Then one with admin rights on the local network. A database in your own name, with a table that fills itself every minute. And a backup of it on the instructor's machine.

## Accounts with least rights

We built it on our lab machine, starting with the accounts.

![viewer may only read labdb.](images/dbx-01-grants.png)

*viewer may only read labdb.*

The account for the script gets even less.

![student logs in by its Unix account and may only add rows.](images/dbx-01-grants.png)

*student logs in by its Unix account and may only add rows.*

His second account becomes an account at a network range.

Now the proof that read-only means read-only.

![viewer tries to add a row and is refused.](images/dbx-06-readonly.png)

*viewer tries to add a row and is refused.*

## A table that fills itself

His table kept the date in a column of type DATE. We tried it.

![One warning. The day only. The time is gone.](images/dbx-02-date.png)

*One warning. The day only. The time is gone.*

Look at what was stored. So one change to his design.

The script that adds a row is two lines long.

![Readable and runnable by its owner only. No password anywhere in it.](images/dbx-03-script.png)

*Readable and runnable by its owner only. No password anywhere in it.*

And it holds no password. That is a change from his version.

Cron runs it.

![Every minute of every day.](images/dbx-04-cron.png)

*Every minute of every day.*

A few minutes later, the rows are there.

![A row each minute, with the time.](images/dbx-05-rows.png)

*A row each minute, with the time.*

## The backup

For the backup, a dump of the database.

![mysqldump is only a link to mariadb-dump. Both come with mariadb-client.](images/dbx-07-names.png)

*mysqldump is only a link to mariadb-dump. Both come with mariadb-client.*

The old name still works. Here is the dump.

![Every user on this machine can read it. Where a copy must start reading the log. Then the table and its rows.](images/dbx-09-dump.png)

*Every user on this machine can read it. Where a copy must start reading the log. Then the table and its rows.*

It also writes down a position in the binary log. Then the table itself. Mind who can read that file.

In his class, every backup landed on his machine.

One more step, right away.

![Its fingerprint, taken at once.](images/dbx-10-hash.png)

*Its fingerprint, taken at once.*

Here is why it matters.

## A copy on a second server

A dump is a copy of one moment. Replication keeps a copy current.

**A copy that keeps itself up to date**

| Server | What it needs |
|---|---|
| the primary | a binary log, its own server number, an account allowed to replicate |
| the replica | its own server number, where to connect, then the start command |

On the primary, two settings.

![The primary: number 1, and a binary log.](images/dbx-08-repcnf.png)

*The primary: number 1, and a binary log.*

Our setup differs from his class in one way.

The first try failed.

![AppArmor stopped the new server.](images/dbx-11-denied.png)

*AppArmor stopped the new server.*

The profile shows why.

![Data only in these folders. And a place for your own rules.](images/dbx-12-profile.png)

*Data only in these folders. And a place for your own rules.*

It also shows the way out. This is new since his class.

So we added two lines.

![Two lines for the new data folder. The profile asks for exactly this.](images/dbx-13-local.png)

*Two lines for the new data folder. The profile asks for exactly this.*

Exactly where the profile points. Now both servers run.

![Two servers, on 3306 and 3307.](images/dbx-14-two.png)

*Two servers, on 3306 and 3307.*

We pointed the replica at the primary, loaded the dump and started it.

![Both replica threads running. No delay.](images/dbx-15-status.png)

*Both replica threads running. No delay.*

It keeps up. A minute later we counted the rows on the primary.

![The primary holds 29 rows. The replica holds the same 29.](images/dbx-16-same.png)

*The primary holds 29 rows. The replica holds the same 29.*

And on the replica. A note on the words he typed.

He also made his class think about money.

## The log as evidence

The binary log is worth a look of its own.

![The log lives in /var/lib/mariadb. Two log files so far.](images/dbx-17-where.png)

*The log lives in /var/lib/mariadb. Two log files so far.*

And the files. That folder surprised us.

![New on 26.04: /var/lib/mariadb, no longer /var/lib/mysql.](images/dbx-19-news.png)

*New on 26.04: /var/lib/mariadb, no longer /var/lib/mysql.*

So remember the new place.

Inside the log, each change has a header.

![Date, time and server of each change. And the statement itself.](images/dbx-18-binlog.png)

*Date, time and server of each change. And the statement itself.*

And under it, the statement. An investigator reads it line by line.

When we were done, we took it all down again.

![Files gone, log off, demo accounts gone, sudo locked.](images/dbx-20-clean.png)

*Files gone, log off, demo accounts gone, sudo locked.*

## Your turn

Now in a virtual machine of your own.

A short check. Why did his DATE column lose information?

Because DATE holds no time of day. What does the binary log record?

Every change, with its time. Least rights, no passwords in scripts, and a copy you can prove. Next, designing a database with DBML.

## Your turn

1. Make a read-only account and prove that it cannot insert.
2. Fill a DATETIME column every minute from cron, with no password in the script.
3. Dump the database with mariadb-dump, chmod 600 the file and hash it.
4. Start a replica and compare the row counts on both servers.
5. Read the binary log and find the time of one insert.

## Check yourself

1. Why did his DATE column lose information?

   - DATE holds no time of day
   - cron ran too slowly
   - the ID was not a key
   - the dump was compressed

   <details><summary>Answer</summary>DATE holds no time of day. Every row of one day looked the same. DATETIME keeps the time.</details>

2. What does the binary log record?

   - every SELECT
   - every change, with its time
   - every password typed
   - only the last dump

   <details><summary>Answer</summary>every change, with its time. Changes to data and structure, with the time and the server number. Reads are not logged.</details>

## Sources

- MariaDB documentation: DATE, DATETIME, GRANT, mariadb-dump, setting up replication, CHANGE MASTER TO, START REPLICA, binary log, mariadb-binlog, multiple servers
- MariaDB packaging: AppArmor profile (upstream)
- Debian NEWS for mariadb 11.8.6-5
- Ubuntu Server documentation: AppArmor; apparmor_parser manual
