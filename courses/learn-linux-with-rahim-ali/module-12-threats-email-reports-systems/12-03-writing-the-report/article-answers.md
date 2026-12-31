# 12.3 Writing the report, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

The report is your own, so these notes say what a good one contains, using the lesson 11.5 case.

1. The notes from 11.5 hold the three machines, the address `203.0.113.50`, the accounts it tried and the times, all with their files and hashes.
2. One page a manager can read in two minutes, giving what happened (one address tried passwords on three servers within seconds), the impact (no login succeeded, as far as the logs show), the root cause (password logins open to the network) and three recommendations, such as keys only for SSH (5.6), fail2ban or a firewall limit (8.5), and an alert that someone reads (11.5).
3. One line per event, every time in UTC with a Z. A source in local time is converted and the conversion is said once, for instance "auth.log times were CET, UTC+1, and are given here in UTC".
4. One row per item with its name, its SHA-256, the place it is kept (for instance a folder on the case disk) and the person who holds it, as in the chain of custody of lesson 10.2.
5. The test is whether the reader can say what happened, how sure you are and what to do next, without asking. Every question they do ask marks a line to rewrite.
