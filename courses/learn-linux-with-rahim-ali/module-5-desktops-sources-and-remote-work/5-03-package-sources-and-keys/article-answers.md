# 5.3 Package sources and their keys, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 and 2 on an Ubuntu 24.04 laptop. Answers 3 to 5 add a source and are for a virtual machine.

1. `cat /etc/apt/sources.list.d/ubuntu.sources` showed two blocks, one for the archive with the suites `noble noble-updates noble-backports` and one for `noble-security`. Both list `Components: main restricted universe multiverse`. On 26.04 the suites read `resolute`.
2. `/usr/share/keyrings` holds keys that packages installed, among them Ubuntu's own. `/etc/apt/keyrings` is the place for keys you add by hand, and may be empty or missing on a fresh system.
3. ```
   sudo install -d -m 0755 /etc/apt/keyrings
   wget -q -O - https://dbeaver.io/debs/dbeaver.gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/dbeaver.gpg
   echo "deb [signed-by=/etc/apt/keyrings/dbeaver.gpg] https://dbeaver.io/debs/dbeaver-ce /" | sudo tee /etc/apt/sources.list.d/dbeaver.list
   sudo apt update
   ```

   `signed-by` ties the key to this one source, so it cannot vouch for packages from any other.
4. `apt-cache policy dbeaver-ce` shows a candidate version and the line `https://dbeaver.io/debs/dbeaver-ce` it comes from. `sudo apt install dbeaver-ce` installs it.
5. `sudo rm /etc/apt/sources.list.d/dbeaver.list /etc/apt/keyrings/dbeaver.gpg`, then `sudo apt update`. Now `apt-cache policy dbeaver-ce` shows no candidate, or prints nothing if it was never installed. An installed copy stays installed, but it gets no more updates.
