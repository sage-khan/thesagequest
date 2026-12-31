# 0.11 The first ten minutes, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. `sudo apt update` only fetches the lists and ends with a line such as "12 packages can be upgraded". `sudo apt upgrade` shows how many will be upgraded, newly installed or kept back, and asks before it starts.
2. ```
   cat /etc/os-release
   ```

   The lines `VERSION="..."` and `VERSION_ID="..."` give the version, `PRETTY_NAME` gives it with the name. On our 24.04 machine `VERSION_ID` was "24.04"; on the course's machine it is "26.04".
3. In `df -h`, the line that ends in `/` shows the free space in the column `Avail`. In `free -h`, the column `available` of the line `Mem:` is the memory programs can still get, which is more than `free` because the cache can be given back.
4. `sudo ubuntu-drivers list` prints the driver packages for your hardware, for instance `nvidia-driver-570`, and nothing on many laptops that need none. `sudo ubuntu-drivers install` installs the recommended one; restart afterwards.
5. A copy is only a backup once you have opened something from it. Open the file from the other disk, not from the original folder.
