# 7.1 Databases and MariaDB, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps install a database server, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `sudo apt install mariadb-server`, then `ss -tln | grep 3306` shows `127.0.0.1:3306`, the local address only. The line `bind-address = 127.0.0.1` in `/etc/mysql/mariadb.conf.d/50-server.cnf` decides that.
2. `sudo mariadb` logs you in as the database's root through the Unix socket, with no password, and greets you with "Your MariaDB connection id is" and a number. `SELECT CONNECTION_ID();` prints the same number.
3. ```
   CREATE USER 'reader'@'localhost' IDENTIFIED BY 'a long password';
   CREATE USER 'reader'@'10.0.2.%' IDENTIFIED BY 'another long password';
   SELECT User, Host, plugin FROM mysql.user;
   ```

   The list shows `reader` twice, once per host. To MariaDB these are two accounts, each with its own password and rights.
4. In `~/.my.cnf`:

   ```
   [client]
   user=reader
   password=a long password
   ```

   then `chmod 600 ~/.my.cnf` and `mariadb -e 'SELECT CURRENT_USER();'` answers `reader@localhost`, without a password on the command line.
5. `SELECT User, Host FROM mysql.user WHERE Host = '%';` should return no rows; an account at `'%'` may log in from anywhere the server is reachable. `history | grep -- ' -p'` finds commands that put a password on the command line, where it stays in the history and is visible in the process list while it runs. Remove those lines with `history -d` and the line number, and change the password.
