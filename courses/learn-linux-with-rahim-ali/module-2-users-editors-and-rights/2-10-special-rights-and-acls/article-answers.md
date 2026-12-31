# 2.10 Special rights and access lists, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1, 3 and 4 on an Ubuntu 24.04 laptop. Answers 2 and 5 need sudo and describe what you should see.

1. `ls -l /usr/bin/passwd` shows `-rwsr-xr-x`, the `s` in place of the owner's x, which is setuid. `ls -ld /tmp` shows `drwxrwxrwt`, the `t` in place of the last x, which is the sticky bit.
2. `mkdir ~/sec && chmod 700 ~/sec`, then `sudo -u nobody ls ~/sec` fails with "Permission denied". If your home folder itself is closed to others, as on newer Ubuntu with mode 750, nobody is stopped one step earlier, at the home folder, and needs `x` there too, as the lesson did.
3. `setfacl -m u:nobody:rx ~/sec`, then `getfacl ~/sec` printed the lines `user::rwx`, `user:nobody:r-x`, `group::---`, `mask::r-x` and `other::---`. The mask is the most any named entry may give.
4. `ls -ld ~/sec` showed `drwxr-x---+`; the plus means an access list is attached. After `setfacl -x u:nobody ~/sec`, the plus stayed on ours, because the `mask::` entry is left behind. `setfacl -b ~/sec` removes the whole list, and then the line reads `drwx------` again.
5. `sudo find / -xdev -perm -4000 -type f` on our laptop listed, among others, `passwd`, `su`, `sudo`, `mount`, `umount`, `chsh`, `chfn`, `gpasswd`, `newgrp` and `pkexec`. Keep the list with the date. A later run that shows a new name, above all a copy of a shell, is worth a close look.
