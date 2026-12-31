# 13.4 Final case: press01, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

This case is staged and solved by you and a classmate, so these notes say what a complete answer contains, following the lesson.

1. A practice machine with a user whose password is in a short word list, that user in the sudo group, and three ways back in, for instance a new account, a key in an `authorized_keys` file and an enabled service that starts a script from `/tmp`. Every address is from `192.0.2.0/24`, `198.51.100.0/24` or `203.0.113.0/24`.
2. A classmate starting from `auth.log` should find the run of failed passwords, the `Accepted password` line, the sudo commands with `COMMAND=`, the new user and group, the key file by its time, and the service through `systemctl list-unit-files --state=enabled`.
3. With the service's PID from `systemctl show -p MainPID --value`, `sudo cp /proc/$P/exe ~/case/program` copies the running program even if its file was deleted, and the script it reads is reached through its open file in `/proc/$P/fd/`. Hash both, then stop the service.
4. One line per trace in UTC, converting each source once and saying how, for instance auth.log from local time and file times from `stat` or a timeline.
5. The summary and the report of lesson 12.3. Two alternative explanations, each checked against the evidence, such as "an administrator made the account for a real reason", answered by who made it and when, and "the key belongs to a staff member", answered by its comment and the time it was written.
