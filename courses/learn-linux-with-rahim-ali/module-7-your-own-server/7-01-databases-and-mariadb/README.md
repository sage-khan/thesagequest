# 7.1 Databases and MariaDB

*Kinds of databases, a MariaDB server, and who may log in from where*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Kinds of databases

Rahim began his database day with the kinds of databases.

Three kinds came up in his class.

**Kinds of databases from his class**

| Kind | Example | Good at |
|---|---|---|
| relational | MariaDB, PostgreSQL | tables joined by keys, SQL |
| key-value, in memory | Redis | very fast lookups |
| distributed NoSQL | Cassandra | huge data over many machines |

Redis was his example of raw speed.

One correction to the list he gave.

## A MariaDB server

Then he installed MariaDB. Here it is on Ubuntu today.

![MariaDB 11.8.6, from Ubuntu's own packages. Installed and running.](images/db-01-status.png)

*MariaDB 11.8.6, from Ubuntu's own packages. Installed and running.*

And it runs. Now look at where it listens.

![Port 3306, on 127.0.0.1 only.](images/db-03-listen.png)

*Port 3306, on 127.0.0.1 only.*

One line in its settings decides that.

![The line that keeps it local.](images/db-04-bind.png)

*The line that keeps it local.*

He made this point himself.

## The secure installation script

Next, his class ran the secure installation script.

![His command is gone from Ubuntu 26.04.](images/db-05-old.png)

*His command is gone from Ubuntu 26.04.*

Under its new name, it starts with a warning.

![The new name prints Debian's own warning.](images/db-06-note.png)

*The new name prints Debian's own warning.*

If you run it anyway, answer yes to keep root local.

![Keep root local: answer yes. Its own answer: it may have done nothing.](images/db-07-remote.png)

*Keep root local: answer yes. Its own answer: it may have done nothing.*

And read what it says after each answer. So why is it no longer needed?

One change to his class.

## Accounts by host

Rahim logged in to MariaDB with sudo, and pointed at one number.

![Every connection gets its own number.](images/db-08-connid.png)

*Every connection gets its own number.*

A fresh server has three accounts.

![Three accounts, all on localhost.](images/db-09-users.png)

*Three accounts, all on localhost.*

In MariaDB, an account is a name and a place.

**An account is a name and a place**

| Account | May log in from |
|---|---|
| 'reader'@'localhost' | this machine only |
| 'office'@'192.168.1.%' | the office network |
| 'anyone'@'%' | any address at all |

We made all three.

![anyone: from everywhere. office from one network, reader from here only.](images/db-10-hosts.png)

*anyone: from everywhere. office from one network, reader from here only.*

Each with its own place. One detail to sharpen from his class.

For an investigator, one query matters here.

![Accounts that may come from any address.](images/db-11-anywhere.png)

*Accounts that may come from any address.*

Here is why.

## Passwords and files

Rahim showed the password typed right after minus p.

![The password right after -p. It works.](images/db-12-cmdline.png)

*The password right after -p. It works.*

The catch is the history.

![And it stays in the history, readable.](images/db-13-history.png)

*And it stays in the history, readable.*

So the rule is simple.

Use an option file instead.

![~/.my.cnf, readable by its owner only. Logged in, no password typed.](images/db-14-optfile.png)

*~/.my.cnf, readable by its owner only. Logged in, no password typed.*

Then the client logs in by itself. His class then opened the configuration files.

![The configuration lives in /etc/mysql.](images/db-15-files.png)

*The configuration lives in /etc/mysql.*

These four matter.

**The files Rahim opened**

| File | What it does |
|---|---|
| /etc/mysql/mariadb.cnf | reads conf.d and mariadb.conf.d |
| mariadb.conf.d/50-server.cnf | server settings, bind-address |
| /etc/mysql/debian-start | runs at every start of MariaDB |
| ~/.my.cnf | your own client settings, mode 600 |

When we were done, we cleaned up.

![Demo accounts gone, option file gone, sudo locked.](images/db-16-clean.png)

*Demo accounts gone, option file gone, sudo locked.*

## Your turn

Now in a virtual machine of your own.

A short check. What does reader at localhost allow?

Logins on this machine only. Where should a password go instead of after minus p?

In an option file only you can read. Keep the database local, keep root local, and know every account. Next, the database exercise.

## Your turn

1. Install mariadb-server and check what it listens on with ss -tln.
2. Log in with sudo mariadb and note your connection id.
3. Make one account at localhost and one at your own network, then list them.
4. Log in with a ~/.my.cnf of mode 600, not with -p.
5. Look for accounts at '%' and for -p lines in your history.

## Check yourself

1. What does 'reader'@'localhost' allow?

   - logins from anywhere
   - logins on this machine only
   - logins from the office network
   - no logins at all

   <details><summary>Answer</summary>logins on this machine only. localhost is the machine itself, an SSH session on it included.</details>

2. Where should a database password go instead of after -p?

   - in a ~/.my.cnf of mode 600
   - in a script
   - in the file name
   - in the history

   <details><summary>Answer</summary>in a ~/.my.cnf of mode 600. An option file only its owner can read. Or no password at all, with the Unix socket.</details>

## Sources

- MariaDB documentation: authentication, CREATE USER, client, option files, remote access, CONNECTION_ID
- MariaDB Debian README and packaging files
- Ubuntu package list: mariadb-client-compat
- Redis, Apache Cassandra and Apache Hadoop documentation
- MITRE ATT&CK T1136 Create Account
