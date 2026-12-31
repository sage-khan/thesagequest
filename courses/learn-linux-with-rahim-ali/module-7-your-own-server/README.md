# Module 7. Days five and six: your own server

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions | Rahim on film |
|---|---|---|---|---|
| [7.1](7-01-databases-and-mariadb/) | Databases: kinds, MariaDB, `mysql_secure_installation`, users by host | 5 | 2 | 20.5 min |
| [7.2](7-02-the-database-exercise/) | The database exercise: a table filled by cron, a dump, a copy on a second machine | 5 | 2 | in 7.1 |
| [7.3](7-03-designing-a-database-with-dbml/) | Designing a database with DBML | 4 | 2 |  |
| [7.4](7-04-a-web-server-with-apache/) | A web server: Apache, sites, permissions | 4 | 2 | 7.1 min |
| [7.5](7-05-servers-in-the-browser-and-in-the-cloud/) | Servers in the browser and in the cloud: Cockpit, a cloud server | 3 | 2 | in 7.4 |
| [7.6](7-06-building-software-from-its-source/) | Building software from its source: `./configure`, `make`, `make install` | 3 | 2 | 6.7 min |
| [7.7](7-07-curl-wget-and-rest/) | curl, wget and REST | 3 | 2 |  |
| [7.8](7-08-keeping-your-scripts-in-git/) | Keeping your scripts in git | 3 | 2 |  |

## What you practise

**[7.1](7-01-databases-and-mariadb/) Databases: kinds, MariaDB, `mysql_secure_installation`, users by host**

1. Install mariadb-server and check what it listens on with ss -tln.
2. Log in with sudo mariadb and note your connection id.
3. Make one account at localhost and one at your own network, then list them.
4. Log in with a ~/.my.cnf of mode 600, not with -p.
5. Look for accounts at '%' and for -p lines in your history.

**[7.2](7-02-the-database-exercise/) The database exercise: a table filled by cron, a dump, a copy on a second machine**

1. Make a read-only account and prove that it cannot insert.
2. Fill a DATETIME column every minute from cron, with no password in the script.
3. Dump the database with mariadb-dump, chmod 600 the file and hash it.
4. Start a replica and compare the row counts on both servers.
5. Read the binary log and find the time of one insert.

**[7.3](7-03-designing-a-database-with-dbml/) Designing a database with DBML**

1. Write a .dbml file with two tables and a link between them.
2. Install @dbml/cli in that folder and turn the file into MySQL statements.
3. Load them into MariaDB and try an order for a customer who does not exist.
4. Dump the structure with --no-data and read it back with sql2dbml.

**[7.4](7-04-a-web-server-with-apache/) A web server: Apache, sites, permissions**

1. Install apache2 and fetch the default page with curl.
2. Add a site with its own folder, enable it and read the link it made.
3. Remove the index page and see the folder listed, then turn listing off.
4. Find files in /var/www that anyone can write to, and read the access log.

**[7.5](7-05-servers-in-the-browser-and-in-the-cloud/) Servers in the browser and in the cloud: Cockpit, a cloud server**

1. Install cockpit, open https://localhost:9090 and read the browser's warning.
2. Find which addresses port 9090 listens on.
3. Write down the five choices you would make for a cloud server, and which user you would log in as.

**[7.6](7-06-building-software-from-its-source/) Building software from its source: `./configure`, `make`, `make install`**

1. Install build-essential and git, and clone a small project.
2. Run configure with --prefix=$HOME/.local, then make and make install.
3. Write down the commit you built, and run strings on the program.

**[7.7](7-07-curl-wget-and-rest/) curl, wget and REST**

1. Serve a JSON file with python3 -m http.server on 127.0.0.1.
2. GET it with curl, then look at only the headers with -I.
3. Send a made-up token once in the URL and once in a header, and compare the server's log.

**[7.8](7-08-keeping-your-scripts-in-git/) Keeping your scripts in git**

1. Put the scripts from Part 3 in a folder and run git init.
2. Commit them, change one, and read git diff and git log.
3. Commit a made-up secret, delete it, and find it again with git log -S.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [The cloud or your own machines](reading/cloud-or-your-own-machines.md), lesson 7.5

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
