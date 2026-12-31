# 2.8 Permissions in letters and numbers, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 5 on an Ubuntu 24.04 laptop. Answer 6 needs sudo and describes what to look for.

1. ```
   printf '#!/bin/bash\necho hello\n' > hello.sh
   ./hello.sh
   ```

   bash answered "Permission denied", because a new file has no x.
2. After `chmod u+x hello.sh`, `./hello.sh` printed `hello`.
3. With `chmod 300` (write and execute, no read) it still said "Permission denied". A script is read by bash line by line, so execute without read is not enough. With `chmod 000` even `cat hello.sh` failed. As owner you can always change the mode back.
4. `chmod 755 hello.sh` gives `-rwxr-xr-x`, read and execute for everyone, write for the owner only.
5. `umask` printed `0002`. A new file got `-rw-rw-r--` (666 minus 002) and a new folder `drwxrwxr-x` (777 minus 002). Files never get x from the umask, since 666 is their starting point.
6. `sudo find / -xdev -type f -perm -0002` lists files every account may write to. On a healthy system the list is short or empty. For any file it shows, ask which package owns it with `dpkg -S` and whether a script or a service runs it, since anyone could change that file.
