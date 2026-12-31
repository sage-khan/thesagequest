# 3.1 Packages and why updates matter, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1, 2, 3 (the download), 6 and 7 on an Ubuntu 24.04 laptop. The installs need sudo on a practice machine.

1. `apt list --upgradable` prints a first line "Listing..." and then one line per package. `apt list --upgradable 2>/dev/null | tail -n +2 | wc -l` counts them; ours had 22. The count is only as fresh as your last `sudo apt update`.
2. `apt search tree` gives a long list, since every description with the word counts. `apt show tree` names the package, its version (ours 2.1.1, from the universe section) and its description, "displays an indented directory tree, in color".
3. `apt download tree` fetched `tree_2.1.1-2ubuntu3.24.04.2_amd64.deb` into the current folder, without root. `sudo apt install ./tree_2.1.1-2ubuntu3.24.04.2_amd64.deb` installs that file, and apt still checks its dependencies.
4. Without `./`, apt reads the word as a package name and answers "Unable to locate package". The `./` makes it a path.
5. `dpkg -L tree` lists `/usr/bin/tree`, its manual page and its documentation folder. `sudo apt remove tree` removes it; `sudo apt purge tree` would also remove its configuration, which tree does not have.
6. Run it with sudo. Without, our laptop printed hundreds of lines of `?????????`, which only means dpkg could not read the file to check it. With sudo, a `5` in the third place means the content differs from the package. A `c` before the name marks a configuration file, which you are allowed to change, such as `/etc/sudoers`. A changed program under `/usr/bin` is the line that needs looking into, starting with `dpkg -S` for the package that owns it.
7. `grep ' install ' /var/log/dpkg.log | tail -5` printed the last five, each with the date, the time, the package and its version. Older logs are rotated into `dpkg.log.1` and `.gz` files, which `zgrep` reads.
