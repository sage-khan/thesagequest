# Module 7 quiz

Questions from the lessons of [Module 7](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 7.1

1. What does 'reader'@'localhost' allow?

   - a) logins from anywhere
   - b) logins on this machine only
   - c) logins from the office network
   - d) no logins at all

2. Where should a database password go instead of after -p?

   - a) in a ~/.my.cnf of mode 600
   - b) in a script
   - c) in the file name
   - d) in the history

## Lesson 7.2

3. Why did his DATE column lose information?

   - a) DATE holds no time of day
   - b) cron ran too slowly
   - c) the ID was not a key
   - d) the dump was compressed

4. What does the binary log record?

   - a) every SELECT
   - b) every change, with its time
   - c) every password typed
   - d) only the last dump

## Lesson 7.3

5. What does dbml2sql write when you give no option?

   - a) MySQL
   - b) PostgreSQL
   - c) SQLite
   - d) nothing

6. Why did MariaDB refuse the order for customer 99?

   - a) the table was full
   - b) a foreign key found no customer 99
   - c) the order had no time
   - d) sudo was locked

## Lesson 7.4

7. Which rights suit a page in the web root?

   - a) 777
   - b) 755
   - c) 644
   - d) 600

8. What does a2ensite do?

   - a) installs a site
   - b) makes a link in sites-enabled
   - c) restarts Apache
   - d) opens port 80

## Lesson 7.5

9. What does a self-signed certificate give you?

   - a) proof of who answers
   - b) encryption only
   - c) a faster login
   - d) nothing at all

10. How should you log in to a new Ubuntu server on AWS?

   - a) as root with a password
   - b) as ubuntu with your SSH key
   - c) as admin with a password
   - d) through Cockpit only

## Lesson 7.6

11. Which step writes the Makefile?

   - a) make
   - b) make install
   - c) ./configure
   - d) git clone

12. Where was the xz backdoor hidden?

   - a) in the git history only
   - b) its trigger in the tarball, its payload in git
   - c) in the Ubuntu installer
   - d) in ssh itself

## Lesson 7.7

13. Where should an API token go?

   - a) in the URL
   - b) in a header
   - c) in the file name
   - d) in the server log

14. What does stateless mean for HTTP?

   - a) the server forgets nothing
   - b) each request carries what the server needs
   - c) it cannot use TCP
   - d) it has no headers

## Lesson 7.8

15. You deleted a file with a password in a new commit. Is it gone?

   - a) yes, everywhere
   - b) only from the folder; the history keeps it
   - c) only if you pushed
   - d) only after a reboot

16. What does a commit's date prove?

   - a) when it was made
   - b) nothing on its own; it can be set by hand
   - c) when it was pushed
   - d) who made it
