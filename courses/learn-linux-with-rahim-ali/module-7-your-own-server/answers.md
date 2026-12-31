# Module 7 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 7.1

1. **b**, logins on this machine only. localhost is the machine itself, an SSH session on it included.

2. **a**, in a ~/.my.cnf of mode 600. An option file only its owner can read. Or no password at all, with the Unix socket.

## Lesson 7.2

3. **a**, DATE holds no time of day. Every row of one day looked the same. DATETIME keeps the time.

4. **b**, every change, with its time. Changes to data and structure, with the time and the server number. Reads are not logged.

## Lesson 7.3

5. **b**, PostgreSQL. PostgreSQL is the default. Add --mysql for MariaDB.

6. **b**, a foreign key found no customer 99. The link in the design became a foreign key, and the database enforces it.

## Lesson 7.4

7. **c**, 644. With 644 the owner writes, everyone reads, and nobody runs it.

8. **b**, makes a link in sites-enabled. It links the site's file into sites-enabled. A reload makes it live.

## Lesson 7.5

9. **b**, encryption only. The traffic is encrypted, but nobody vouches for the server.

10. **b**, as ubuntu with your SSH key. Ubuntu images use the user ubuntu, and the key you gave at creation.

## Lesson 7.6

11. **c**, ./configure. configure writes it, make reads it.

12. **b**, its trigger in the tarball, its payload in git. The tarballs carried a build script that was not in git, and it pulled the payload out of test files that were.

## Lesson 7.7

13. **b**, in a header. URLs end up in logs; headers usually do not.

14. **b**, each request carries what the server needs. State such as a login travels with every request, as a cookie or a token.

## Lesson 7.8

15. **b**, only from the folder; the history keeps it. Old commits still hold it, so change the password.

16. **b**, nothing on its own; it can be set by hand. Name and date are whatever the committer set.
