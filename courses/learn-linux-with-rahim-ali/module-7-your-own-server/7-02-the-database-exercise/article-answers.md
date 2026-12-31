# 7.2 The database exercise, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps run a database server and a replica, so we did not run them on our laptop. They describe what you should see in the virtual machine.

1. ```
   CREATE USER 'viewer'@'localhost' IDENTIFIED BY '...';
   GRANT SELECT ON labdb.* TO 'viewer'@'localhost';
   ```

   Logged in as viewer, `SELECT` works and `INSERT INTO labdb.ticks (Made) VALUES (now());` fails with error 1142, "INSERT command denied to user 'viewer'@'localhost'".
2. Make the account `'student'@'localhost' IDENTIFIED VIA unix_socket` with `GRANT INSERT ON labdb.ticks`, so the Linux user student gets in without a password. The script holds one line, `mariadb -e "INSERT INTO labdb.ticks (Made) VALUES (now());"`, and the crontab line `* * * * * /home/student/tick.sh`. After three minutes, `SELECT * FROM labdb.ticks;` shows three rows a minute apart.
3. `mariadb-dump --master-data labdb > labdb.sql`, then `chmod 600 labdb.sql`, since the dump holds every row, and `sha256sum labdb.sql > labdb.sql.sha256`. The `--master-data` line at the top records the binary log position the replica starts from.
4. On the replica, after loading the dump and starting replication, `SELECT COUNT(*) FROM labdb.ticks;` on both servers gives the same number, and it grows on both each minute. `SHOW REPLICA STATUS\G` shows `Slave_IO_Running: Yes` and `Slave_SQL_Running: Yes`.
5. `sudo mariadb -e 'SHOW BINARY LOGS;'` names the files, and `sudo mariadb-binlog` followed by the file name prints every change. Each event starts with a line such as `#261231  5:03:00`, the date as year, month and day, then the time, followed by the INSERT itself.
