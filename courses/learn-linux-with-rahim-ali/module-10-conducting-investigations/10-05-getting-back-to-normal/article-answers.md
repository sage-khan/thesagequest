# 10.5 Getting back to normal, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 3 and 4 on an Ubuntu 24.04 laptop on the file itself, without the loop device, which needs root. Answers 1, 2 and 5 are written.

1. A stolen password for the shop's admin account, weighed on NIST's six points, namely damage (data may leave now), evidence (keep the logs and memory), availability (the shop should stay open), resources (one administrator for two hours), effectiveness (locking one account closes this door) and duration (until the password and keys are changed). The choice is to lock the account and end its sessions at once, keep the site running, and copy the logs before anything else changes.
2. In order, with the lesson for each, restore from a clean backup (8.6) or rebuild (Part 1), install the missing updates (8.5), change passwords and keys (5.6), tighten the firewall (8.5), and watch the logs more closely for a while (4.7, 8.5).
3. ```
   truncate -s 64M wipe.img
   sudo losetup -f --show wipe.img
   sudo dd if=/dev/zero of=/dev/loop0 bs=4M status=progress
   ```

   with the device losetup printed. dd ends with "No space left on device", which here means it reached the end. On the file directly, `dd if=/dev/zero of=wipe.img bs=4M count=16 conv=notrunc` does the same.
4. `hexdump -C wipe.img` printed one line of zeros, a `*` for every repeated line, and the end offset `04000000`, which is 64 MiB. `cmp -n 67108864 wipe.img /dev/zero` prints nothing when every byte is zero. Without `-n`, cmp reports "EOF on wipe.img", since `/dev/zero` never ends, which also means no byte differed. `sudo losetup -d /dev/loop0` detaches it.
5. Manufacturer, model and serial, here "none, a 64 MiB file on the lab machine"; media type and source, "file, lab exercise"; method and technique, "clear, overwrite with zeros"; tool and version, "dd from GNU coreutils" with the version from `dd --version`; verification, "full read with hexdump and cmp, no non-zero byte"; and who did it and who checked it, with position, date, place and signature.
