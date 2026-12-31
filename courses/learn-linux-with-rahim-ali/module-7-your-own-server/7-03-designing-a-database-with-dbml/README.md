# 7.3 Designing a database with DBML

*Write the tables as text, turn them into SQL, and read an unknown database back*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 7](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The exercise

After the case study, Rahim gave his class a design exercise. First, understand what DBML is.

**Rahim's DBML exercise**

1. Understand what DBML is.
2. Install VS Code and a DBML extension.
3. Design a MariaDB database with at least two tables in DBML.
4. Export the design as SQL statements.
5. Run the SQL on MariaDB to create the database and its tables.

Then set up an editor for it. Design a database with at least two tables. Turn the design into SQL. And run it on MariaDB.

## Design in text

First, a word on DBML, a small language for database designs.

> **DBML describes tables and how they link, in plain text**  
> An open-source language from the makers of dbdiagram.io. Being text, a design fits in git and can be reviewed line by line.

Here is our design for the print shop of this course.

![A table, its columns and their rules. When the row was made, filled in by the server. The link makes each order point to a customer.](images/dbml-03-file.png)

*A table, its columns and their rules. When the row was made, filled in by the server. The link makes each order point to a customer.*

One column records when a row was made. And one line links the two tables. About the editor his class used.

> **His class wrote DBML in VS Code. The extension most people installed is now marked deprecated**  
> dbdiagram's own extension is the current one. VS Code itself comes from Microsoft as a .deb, not from Ubuntu.

## The tool

The converter runs on Node, which Ubuntu packages.

![Node 22 and npm 9. Both from Ubuntu's own packages.](images/dbml-01-node.png)

*Node 22 and npm 9. Both from Ubuntu's own packages.*

Both of them come as Ubuntu's own packages. His notes show a long way to install it.

> **Rahim installed it for the whole system, then a dozen extra packages by hand. One package is enough**  
> Install @dbml/cli inside the project folder and run it with npx, no sudo. npm's own guide offers npx in place of global commands.

One install, in the project folder.

![Installed in the project folder. Three commands came with it.](images/dbml-02-local.png)

*Installed in the project folder. Three commands came with it.*

It brings three commands.

## From design to database

We asked it for SQL first.

![Quoted names and IDENTITY, the PostgreSQL way.](images/dbml-04-pg.png)

*Quoted names and IDENTITY, the PostgreSQL way.*

That is not what MariaDB speaks.

> **dbml2sql writes PostgreSQL by default. For MariaDB, add --mysql**  
> MariaDB speaks the MySQL dialect. The same design can become SQL for four kinds of server.

With the right option, the same design comes out in MariaDB's dialect.

![Backticks and AUTO_INCREMENT, the MySQL way. The link becomes a foreign key.](images/dbml-05-sql.png)

*Backticks and AUTO_INCREMENT, the MySQL way. The link becomes a foreign key.*

And the link at the end. We loaded it into MariaDB.

![Two tables in the shop database. The link became a foreign key.](images/dbml-06-tables.png)

*Two tables in the shop database. The link became a foreign key.*

Look at the last rule. First a customer and an order go into the tables.

![Order 1 belongs to customer 1, with its time.](images/dbml-07-insert.png)

*Order 1 belongs to customer 1, with its time.*

Now an order for a customer who is not there.

![An order for customer 99, who does not exist. Refused, error 1452.](images/dbml-08-fk.png)

*An order for customer 99, who does not exist. Refused, error 1452.*

MariaDB refuses it. That is the point of the link.

> **The foreign key refuses an order for a customer who does not exist**  
> Error 1452. The rule lives in the database, so no program can forget it.

One more lesson from his notes.

> **His saved error log shows one wrong path. The .dbml file was not where the command looked**  
> Read the first line of an error before installing anything else.

## Reading a database back

DBML also works in the other direction.

![The customers table, back from the database as DBML.](images/dbml-09-back.png)

*The customers table, back from the database as DBML.*

The link comes back too, under a name the database chose.

![And the link, under the name MariaDB gave it.](images/dbml-09-back.png)

*And the link, under the name MariaDB gave it.*

For an investigator, that is a map.

> **Facing an unknown database, dump its structure and read it back as DBML**  
> mariadb-dump --no-data takes the tables without the data. db2dbml can read a live server too, but wants the password inside the command.

When we were done, we removed everything.

![Tools, project and database gone, sudo locked.](images/dbml-10-clean.png)

*Tools, project and database gone, sudo locked.*

Design in text, check it in the database, and read the unknown back as a map. Next, a web server with Apache.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write a .dbml file with two tables and a link between them.
2. Install @dbml/cli in that folder and turn the file into MySQL statements.
3. Load them into MariaDB and try an order for a customer who does not exist.
4. Dump the structure with --no-data and read it back with sql2dbml.

## Check yourself

1. What does dbml2sql write when you give no option?

   - MySQL
   - PostgreSQL
   - SQLite
   - nothing

   <details><summary>Answer</summary>PostgreSQL. PostgreSQL is the default. Add --mysql for MariaDB.</details>

2. Why did MariaDB refuse the order for customer 99?

   - the table was full
   - a foreign key found no customer 99
   - the order had no time
   - sudo was locked

   <details><summary>Answer</summary>a foreign key found no customer 99. The link in the design became a foreign key, and the database enforces it.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- Rahim's case study [Exercise on DBML](../../rahim-ali/case-studies.md#exercise-on-dbml)

## Sources

- DBML documentation and CLI (dbml.dbdiagram.io)
- npm documentation: npx, global installs
- @dbml/cli 13.1.1 on the npm registry
- Visual Studio Code: setup on Linux; Marketplace listing of DBML extensions
- MariaDB documentation: foreign keys

---

Previous: [7.2 The database exercise](../../module-7-your-own-server/7-02-the-database-exercise/) · Next: [7.4 A web server with Apache](../../module-7-your-own-server/7-04-a-web-server-with-apache/)
