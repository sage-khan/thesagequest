# 3.5 Running your own scripts, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 4 to 6 on an Ubuntu 24.04 laptop. Answers 1 to 3 and 7 change `/usr/local/bin` and are best done on a practice machine.

1. `nano rolls.sh` with the two lines from the lesson, `#!/bin/bash` and the `for` loop. `bash rolls.sh` prints five lines such as `1:19344`, since bash reads the file itself and needs no x.
2. `./rolls.sh` fails with "Permission denied". After `chmod u+x rolls.sh` it runs.
3. After `sudo cp rolls.sh /usr/local/bin/rolls`, `ls -l` showed `-rwxr--r--` owned by root, so typing `rolls` as yourself still gives "Permission denied". `sudo chmod 755 /usr/local/bin/rolls` gives everyone x, and `rolls` runs from any folder, since `/usr/local/bin` is in PATH.
4. `RANDOM=7; echo $RANDOM $RANDOM`, twice, printed the same pair both times, ours 19344 26956. A seed makes the sequence repeat, which is useful in a test and fatal in a password. `echo $SRANDOM $SRANDOM` gave two new large numbers each time, because it cannot be seeded.
5. `head -1 /usr/bin/debconf` printed `#!/usr/bin/perl`, so debconf is a Perl script. `file /usr/bin/perl` said "ELF 64-bit LSB pie executable", a compiled program, the one that runs the script.
6. ```
   d=$(mktemp -d /tmp/case-XXXX)
   ./collect.sh "$d"
   cd "$d" && sha256sum -c SHA256SUMS
   ```

   Every file printed OK. We then added one line to `01-who.txt`, and the check said FAILED for that file and "1 computed checksum did NOT match". Run without a folder, the script printed its usage line and ended with 1. Run it as root if `ss` should name the program behind every connection.
7. `sudo rm /usr/local/bin/rolls`, then `type rolls` should say "not found". If bash still finds the old path, `hash -r` makes it forget.
