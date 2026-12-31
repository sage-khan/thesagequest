# Keep Root Local

*An article to go with lesson 7.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim gave databases a whole day. He began with the kinds of databases, installed MariaDB, walked through the secure installation script prompt by prompt, logged in and pointed at one number on the screen, then came to a question most beginners skip. Who may log in, and from where? This lesson follows that day on our lab machine, Ubuntu 26.04.1 with MariaDB 11.8.6, and corrects a few things that have changed since.

## Kinds of Databases

| Kind | Example | Good at |
|---|---|---|
| relational | MariaDB, PostgreSQL | tables joined by keys, queried with SQL |
| key-value, in memory | Redis | very fast lookups |
| distributed NoSQL | Cassandra | huge data spread over many machines |

Redis was his example of raw speed, checking logins against a user list held in memory. Its own documentation says "Redis is an in-memory data store," and adds that it has "different levels of on-disk persistence" (Redis, Get started) [1]. Memory is where it works, and the disk is where it can keep a copy. Cassandra describes itself as "a NoSQL distributed database" (Apache Cassandra, Cassandra Basics) [2].

One correction to his list. He put Hadoop among the databases. Apache describes Hadoop as "a framework that allows for the distributed processing of large data sets across clusters of computers" (Apache Hadoop) [3]. It processes data. It is not a database.

## Local by Default

```
sudo apt install mariadb-server
systemctl status mariadb --no-pager | head -4
ss -tln | grep 3306
grep -n bind-address /etc/mysql/mariadb.conf.d/50-server.cnf
```

MariaDB came from Ubuntu's own packages, installed, enabled and running. It listened on port 3306, on 127.0.0.1 only, and one line decided that, `bind-address = 127.0.0.1` in 50-server.cnf. Rahim made the point himself in class. Out of the box, only this machine can reach the database. Debian's README for the package says the same, that MariaDB "only listens to the localhost socket and cannot be accessed remotely unless the sysadmin changes the configuration in /etc/mysql to allow so" (MariaDB, README.Debian) [4].

## The Script Nobody Needs

His class ran `mysql_secure_installation`. On Ubuntu 26.04 that name is gone from a plain install. It lives in a compatibility package, mariadb-client-compat, together with the other old mysql names (Ubuntu Packages, mariadb-client-compat file list) [5]. The new name, `mariadb-secure-installation`, still runs, and it opens with a note from Debian, "MariaDB is secure by default in Debian. Running this script is useless at best, and misleading at worst."

The README explains why. There is "no root account with password anymore," root logs in through the Unix socket, and "there is no test database nor test accounts in the out-of-the-box Debian installation. Therefore there is also no need to run the 'mariadb-secure-installation'" [4]. If you run it anyway, read what it says after each answer. Ours kept repeating "The operation might have been successful, or it might have not done anything."

One answer matters more than the rest. For the exercise, Rahim let root log in from outside. Keep root local. Make a separate account for remote work, with only the rights it needs.

## A Name and a Place

```
sudo mariadb
SELECT User, Host, plugin FROM mysql.user;
```

`sudo mariadb` logged us in as root by the Unix socket, with no password, and greeted us with "Your MariaDB connection id is 31." That number was the one Rahim pointed at. The manual for CONNECTION_ID() says "every connection (including events) has an ID that is unique among the set of currently connected clients" (MariaDB, CONNECTION_ID) [10], so the number tells one session apart from every other one running at that moment. A fresh server had three accounts, root, mysql and mariadb.sys, all at localhost.

In MariaDB an account is a name and a place. The CREATE USER page explains that "if the host name is not provided, it is assumed to be '%'," and that host names "may contain the wildcard characters %" (MariaDB, CREATE USER) [6]. We made three demo accounts.

| Account | May log in from |
|---|---|
| `'reader'@'localhost'` | this machine only |
| `'office'@'192.168.1.%'` | the office network |
| `'anyone'@'%'` | any address at all |

One detail needs sharpening. Rahim said localhost means someone sitting at the machine itself. It means a connection made on the machine, and that includes anyone who has logged in to it over SSH. A web application on the same server counts too.

For an investigator the next query is the one to remember.

```
SELECT User, Host FROM mysql.user WHERE Host = '%';
```

Creating an account is a known way for an intruder to stay. MITRE ATT&CK puts it as "Adversaries may create an account to maintain access to victim systems" (MITRE ATT&CK, T1136 Create Account) [7]. An account at '%' that nobody remembers making deserves a question.

## Passwords and Files

Rahim showed the password typed right after -p, and it works.

```
mariadb -u reader -pYOUR_PASSWORD -e 'SELECT CURRENT_USER();'
history | grep -- ' -p'
```

The catch is the history. The line stays there, readable, and our grep found it at once. The client's manual says "Specifying a password on the command line should be considered insecure. You can use an option file to avoid giving the password on the command line" (MariaDB, mariadb client) [8]. His own work notes hold such a line too, and we do not show it. Investigators grep shell histories for exactly that pattern.

The option file is `~/.my.cnf`, which MariaDB reads as the user's own file (MariaDB, option files) [9]. Make it readable by its owner only, mode 600, and the client logs in by itself with nothing typed.

```
chmod 600 ~/.my.cnf
mariadb -e 'SELECT CURRENT_USER();'
```

His class then opened the configuration files.

| File | What it does |
|---|---|
| `/etc/mysql/mariadb.cnf` | reads conf.d and mariadb.conf.d |
| `/etc/mysql/mariadb.conf.d/50-server.cnf` | server settings, bind-address among them |
| `/etc/mysql/debian-start` | runs at every start of MariaDB |
| `~/.my.cnf` | your own client settings, mode 600 |

When we were done, the demo accounts and the option file were gone, MariaDB stayed for the next lesson, and sudo was locked again.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Install mariadb-server and check what it listens on with `ss -tln`.
2. Log in with `sudo mariadb` and note your connection id.
3. Make one account at localhost and one at your own network range, then list them.
4. Log in with a `~/.my.cnf` of mode 600, not with -p.
5. Look for accounts at '%' and for -p lines in your history.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does `'reader'@'localhost'` allow?
   <details><summary>Answer</summary>Logins made on this machine only, an SSH session on it included.</details>
2. Is Hadoop a database?
   <details><summary>Answer</summary>No. It is a framework for processing large data across many machines.</details>
3. Where should a database password go instead of after -p?
   <details><summary>Answer</summary>In a ~/.my.cnf only you can read, or nowhere at all, by logging in through the Unix socket.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Of everything on his database day, the query for '%' is the one I would keep on a sticky note. Keep the database local, keep root local, and know every account. In the next lesson we do his database exercise from start to finish.

## References

1. Redis, "Get started with Redis Open Source," Redis documentation, https://redis.io/docs/latest/get-started/. Accessed 22 December 2026.
2. Apache Cassandra, "Cassandra Basics," Apache Cassandra documentation, https://cassandra.apache.org/_/cassandra-basics.html. Accessed 22 December 2026.
3. Apache Hadoop, "Apache Hadoop," https://hadoop.apache.org/. Accessed 22 December 2026.
4. MariaDB, "README.Debian," MariaDB Server source, branch 11.8, https://github.com/MariaDB/server/blob/11.8/debian/mariadb-server.README.Debian. Accessed 22 December 2026.
5. Ubuntu Packages, "File list of package mariadb-client-compat in resolute," https://packages.ubuntu.com/resolute/all/mariadb-client-compat/filelist. Accessed 22 December 2026.
6. MariaDB, "CREATE USER," MariaDB documentation, https://mariadb.com/docs/server/reference/sql-statements/account-management-sql-statements/create-user. Accessed 22 December 2026.
7. MITRE ATT&CK, "Create Account, Technique T1136," https://attack.mitre.org/techniques/T1136/. Accessed 22 December 2026.
8. MariaDB, "mariadb Command-Line Client," MariaDB documentation, https://mariadb.com/docs/server/clients-and-utilities/mariadb-client/mariadb-command-line-client. Accessed 22 December 2026.
9. MariaDB, "Configuring MariaDB with Option Files," MariaDB documentation, https://mariadb.com/docs/server/server-management/install-and-upgrade-mariadb/configuring-mariadb/configuring-mariadb-with-option-files. Accessed 22 December 2026.
10. MariaDB, "CONNECTION_ID," MariaDB documentation, https://mariadb.com/docs/server/reference/sql-functions/secondary-functions/information-functions/connection_id. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
