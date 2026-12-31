# A Copy You Can Prove

*An article to go with lesson 7.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim closed his database day with a case study on one page. Every student had to build four things.

- An account that may only read.
- An account with admin rights on the local network.
- A database of their own, with a table that a script fills every minute with an ID and the date and time.
- A backup of that database on the instructor's machine.

It looks like a beginner's exercise. Done carefully, it covers least privilege, scheduled jobs, backups, evidence and replication in one go. We built it on our lab machine, Ubuntu 26.04.1 with MariaDB 11.8.6, with a database called labdb, and ran into two things that did not exist when he taught it.

## Least Rights First

```
CREATE USER 'viewer'@'localhost' IDENTIFIED BY '...';
GRANT SELECT ON labdb.* TO 'viewer'@'localhost';
CREATE USER 'student'@'localhost' IDENTIFIED VIA unix_socket;
GRANT INSERT ON labdb.ticks TO 'student'@'localhost';
CREATE USER 'netadmin'@'10.0.2.%' IDENTIFIED BY '...';
GRANT ALL ON labdb.* TO 'netadmin'@'10.0.2.%';
```

viewer may read labdb and nothing else. student, the account for the script, gets even less. It logs in through its Unix account, with no password at all, and may only add rows to one table. His admin account for the local network becomes an account at a network range, netadmin at 10.0.2.%, with every right on labdb and none anywhere else.

Then the proof. viewer tried to insert a row and MariaDB answered "ERROR 1142 (42000) at line 1: INSERT command denied to user 'viewer'@'localhost'". Read-only means read-only.

## DATE Keeps No Time

His table had an ID and a column of type DATE. We tried it.

```
CREATE TABLE labdb.old (ID INT AUTO_INCREMENT PRIMARY KEY, Date DATE);
INSERT INTO labdb.old (Date) VALUES (now());
SELECT * FROM labdb.old;
```

The insert came back with "1 row affected, 1 warning," and the row held 2026-12-22. The time was gone. MariaDB's manual describes DATE in two words, "A date" (MariaDB, DATE) [1], and means exactly that. A row made every minute needs DATETIME, which the manual describes as "A date and time combination" (MariaDB, DATETIME) [2]. With DATE, every row of one day looks the same, and a table meant to prove that cron ran every minute proves nothing.

## A Script With No Secret

His script ran an INSERT as root, with the root password on the command line. Ours is two lines long and holds no password anywhere.

```
#!/bin/bash
mariadb -e "INSERT INTO labdb.ticks (Made) VALUES (now());"
```

It runs as the Unix user student, so MariaDB knows who it is by the socket. The file is mode 700, readable and runnable by its owner only. If the script leaks, nobody learns a password, and the account can do nothing but add a row. cron runs it every minute.

```
* * * * * /home/student/tick.sh
```

A few minutes later the rows were there, 02:45:02, 02:46:02, 02:47:02, one per minute with its time.

## The Backup

```
mariadb-dump --master-data labdb > labdb.sql
ls -l labdb.sql
```

His class typed mysqldump. On Ubuntu that name is only a link to mariadb-dump, and both come in the mariadb-client package. The dump wrote down a position in the binary log, which a replica needs later. The mariadb-dump manual says --master-data causes "the binary log position and filename of the primary to be appended to the dumped data output" (MariaDB, mariadb-dump) [3]. Then came the table and its rows.

Look at who could read it. The file came out as -rw-rw-r--, readable by every user on the machine, because of the default umask. A dump holds all the data, so chmod 600 the file, or set umask 077 before you make it.

In his class every backup landed on his one machine, and he asked us to name them by a clear pattern. A name with the database, the machine and the date tells the backups of a whole class apart. Then hash the file at once.

```
chmod 600 labdb.sql
sha256sum labdb.sql
```

Investigators record the hash of every copy they take, so that anyone can check it later. A different hash means the file changed.

## A Copy That Keeps Itself Current

A dump is a copy of one moment. Replication keeps a copy current.

| Server | What it needs |
|---|---|
| the primary | a binary log, its own server number, an account allowed to replicate |
| the replica | its own server number, where to connect, then the start command |

On the primary we added two settings in a file of their own, `server_id = 1` and `log_bin = labdb-bin`. Rahim's class used the instructor's PC as the second machine. We had one lab machine, so the replica ran beside the primary, with its own data folder, port and socket. MariaDB's documentation covers running several server processes on one host this way (MariaDB, multiple server processes) [4].

The first start failed. The kernel log said apparmor="DENIED", profile mariadbd, for a file in the new data folder. Ubuntu 26.04 confines MariaDB with AppArmor, and its profile allows data only in /var/lib/mariadb and /var/lib/mysql. That surprised me, because MariaDB's own packaging ships the profile empty on purpose. Its file says "This file is intentionally empty to disable apparmor by default for newer versions of MariaDB" (MariaDB, debian/apparmor-profile) [5]. Ubuntu's profile ends with `include if exists <local/mariadbd>`, the place for your own lines, and Ubuntu's AppArmor guide describes these local files for exactly such changes (Ubuntu Server documentation, AppArmor) [6].

```
/var/lib/mysql-replica/ r,
/var/lib/mysql-replica/** rwk,
```

Two lines in `/etc/apparmor.d/local/mariadbd`, then `sudo apparmor_parser -r /etc/apparmor.d/mariadbd` to load the profile again, and both servers ran, on 3306 and 3307. We pointed the replica at the primary with CHANGE MASTER TO, loaded the dump and started it. SHOW REPLICA STATUS gave Slave_IO_Running Yes, Slave_SQL_Running Yes and zero seconds behind. A minute later both servers held the same 29 rows.

A note on the words he typed. CHANGE MASTER TO and START SLAVE still work. The manual says "START REPLICA is a synonym for START SLAVE," and that "MariaDB has begun the process of adding primary and replica synonyms. The old terms will continue to be used to maintain backward compatibility" (MariaDB, START REPLICA) [7].

He also made his class think about money. A second server costs power, cooling and someone's time, and he asked us to count that cost. A copy protects you only while someone looks after it.

## The Log as Evidence

```
sudo mariadb -e 'SELECT @@log_bin_basename; SHOW BINARY LOGS;'
```

The binary log lived in /var/lib/mariadb, which surprised us a second time. In his class the data sat in /var/lib/mysql. Debian's NEWS for 11.8.6-5 says "MariaDB's data directory now defaults to /var/lib/mariadb for new installations," that "this change does not affect existing installations, which will continue to use /var/lib/mysql," and that on those the old path is enforced in a file called 99-legacy-datadir.cnf (Debian, mariadb-server NEWS) [8]. Check the datadir setting before you go looking on any given server.

```
sudo mariadb-binlog /var/lib/mariadb/labdb-bin.000002 | grep -A2 '^#2612'
```

Inside the log, each change has a header with date, time and server id, and under it the statement. Ours read INSERT INTO labdb.ticks, once a minute. The manual says the binary log "contains a record of all changes to the databases, both data and structure," and leaves out "statements that have no effect on the data, such as SELECT and SHOW" (MariaDB, Overview of the Binary Log) [9]. For an investigator it is a timeline of every change. mariadb-binlog reads it back (MariaDB, mariadb-binlog) [10].

When we were done, we took it all down. The crontab, the script, the dump, the AppArmor local file and the replication settings were gone, the binary log was off, the demo accounts were dropped, and sudo was locked.

## Exercises

Allow an hour, in a virtual machine.

1. Make a read-only account and prove that it cannot insert.
2. Fill a DATETIME column every minute from cron, with no password in the script.
3. Dump the database with mariadb-dump, chmod 600 the file and hash it.
4. Start a replica and compare the row counts on both servers.
5. Read the binary log and find the time of one insert.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why did his DATE column lose information?
   <details><summary>Answer</summary>DATE holds the day only. DATETIME keeps the time as well.</details>
2. Why does the script need no password?
   <details><summary>Answer</summary>Its account logs in through the Unix socket as the user who runs it, and may only insert into one table.</details>
3. What does the binary log record?
   <details><summary>Answer</summary>Every change to data and structure, with its time and server id. Reads such as SELECT are not logged.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His single page of a case study held more than I saw in it at the time. Least rights, no passwords in scripts, and a copy you can prove. In the next lesson we design a database in plain text with DBML.

## References

1. MariaDB, "DATE," MariaDB documentation, https://mariadb.com/docs/server/reference/data-types/date-and-time-data-types/date. Accessed 22 December 2026.
2. MariaDB, "DATETIME," MariaDB documentation, https://mariadb.com/docs/server/reference/data-types/date-and-time-data-types/datetime. Accessed 22 December 2026.
3. MariaDB, "mariadb-dump," MariaDB documentation, https://mariadb.com/docs/server/clients-and-utilities/backup-restore-and-import-clients/mariadb-dump. Accessed 22 December 2026.
4. MariaDB, "Running Multiple MariaDB Server Processes," MariaDB documentation, https://mariadb.com/docs/server/server-management/starting-and-stopping-mariadb/running-multiple-mariadb-server-processes. Accessed 22 December 2026.
5. MariaDB, "debian/apparmor-profile," MariaDB Server source, branch 11.8, https://github.com/MariaDB/server/blob/11.8/debian/apparmor-profile. Accessed 22 December 2026.
6. Ubuntu Server documentation, "AppArmor," https://ubuntu.com/server/docs/how-to/security/apparmor/. Accessed 22 December 2026.
7. MariaDB, "START REPLICA," MariaDB documentation, https://mariadb.com/docs/server/reference/sql-statements/administrative-sql-statements/replication-statements/start-replica. Accessed 22 December 2026.
8. Debian, "mariadb-server.NEWS," MariaDB packaging, entry for 1:11.8.6-5, https://salsa.debian.org/mariadb-team/mariadb-server/-/raw/debian/latest/debian/mariadb-server.NEWS. Accessed 28 December 2026.
9. MariaDB, "Overview of the Binary Log," MariaDB documentation, https://mariadb.com/docs/server/server-management/server-monitoring-logs/binary-log/overview-of-the-binary-log. Accessed 22 December 2026.
10. MariaDB, "mariadb-binlog," MariaDB documentation, https://mariadb.com/docs/server/clients-and-utilities/logging-tools/mariadb-binlog. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
