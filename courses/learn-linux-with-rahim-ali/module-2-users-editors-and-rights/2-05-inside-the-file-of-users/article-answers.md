# 2.5 Inside the file of users, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 and 2 on an Ubuntu 24.04 laptop. Answers 3 to 5 need root on a practice machine, and they describe what you should see.

1. A line such as `student:x:1000:1000:Student,,,:/home/student:/bin/bash` holds, in order, the user name, `x` for "the password is in /etc/shadow", the user number, the main group number, the comment (often the full name), the home folder and the shell.
2. `/etc/passwd` is `-rw-r--r--` owned by root, so everyone may read it, since programs need names and numbers. `/etc/shadow` is `-rw-r-----` with the group `shadow`, so only root and that group may read it, because it holds the password hashes.
3. The first characters name the method between dollar signs. `$y$` is yescrypt, the default on current Ubuntu. `$6$` is SHA-512 crypt, older but still accepted. `!` or `*` at the start means no password works for that account.
4. ```
   sudo mkdir /etc/skel/Projects
   sudo useradd -m -s /bin/bash -c "Rahim Ali" rahim
   sudo ls -a /home/rahim
   ```

   The new home holds `.bashrc`, `.profile`, `.bash_logout` and `Projects`, all copied from `/etc/skel`. Documents and Pictures appear only after the first desktop login.
5. `sudo usermod -c "Rahim Ali, trainer" rahim`, then `grep rahim /etc/passwd` shows the new comment. `sudo userdel -r rahim` removes the account and its home and mail. Remove the Projects folder from `/etc/skel` too, or every later user gets one.
