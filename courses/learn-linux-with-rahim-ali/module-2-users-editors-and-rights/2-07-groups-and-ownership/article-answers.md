# 2.7 Groups and ownership, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answer 5 on an Ubuntu 24.04 laptop. Answers 1 to 4 need root on a practice machine, and they describe what you should see.

1. `sudo groupadd analysts`, then `tail -n 1 /etc/group` shows `analysts:x:1001:` or the next free number, with no members yet after the last colon.
2. `sudo useradd -m ali`, `sudo usermod -aG analysts ali`, `id ali` lists `analysts` among the groups. Without `-a`, `-G` replaces every extra group of the user with this one, a mistake that can take sudo away from an admin.
3. `mkdir case1 && touch case1/notes.txt`, then `ls -ld case1` and `ls -l case1` show you as owner and your own group for both.
4. `sudo chown ali:analysts case1` changes the folder only; `ls -l case1` still shows you as owner of `notes.txt`. `sudo chown -R ali:analysts case1` changes everything inside it as well.
5. `getent group sudo` printed `sudo:x:27:` followed by the members, on ours one account. Every name there can become root, so each one must be a person you know and expect.
