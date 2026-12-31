# Update First, Ask Questions Later

*An article to go with lesson 3.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim opened this class with the news of that week. It was December 2021, and every security team in the world was hunting for one library called Log4j. He used it to explain why the dull habit of updating a machine is the first thing a Linux user should learn, and why the hard part of patching is rarely the patch itself.

## One Line in a Login Form

Log4j writes log messages for programs written in Java. The flaw, later named Log4Shell, sat in a feature that looked up names inside the messages it logged. The National Vulnerability Database put it plainly. "An attacker who can control log messages or log message parameters can execute arbitrary code loaded from LDAP servers when message lookup substitution is enabled" (NIST NVD, CVE-2021-44228) [1].

In practice that meant a single line of text typed into a login form. The server logged it, the library read it, fetched code from the attacker's server and ran it. The record was published on 10 December 2021, and it carries a score of 10.0, the highest there is. CISA added it to its list of flaws known to be exploited on the same day [1].

The fix came quickly, and then came again. Apache's own security page records that the first fix, in version 2.15.0, "was incomplete in certain non-default configurations", and that 2.16.0 removed the lookup feature altogether (Apache Logging Services, logging.apache.org) [2]. So the teams that patched in the first week had to patch a second time.

Rahim's point went further than versions. Nobody knew where to patch. The library was buried inside thousands of other programs, often several layers deep, and plenty of owners had no idea they carried it. Updating is easy when you know what you run. Most of the work is knowing.

## 428 Updates Waiting

Our own lab machine made his point for him. A few months after we installed it, the login banner reported 428 updates waiting, 312 of them security fixes. Nothing was broken, and nothing looked wrong. It simply had not been asked.

```
apt list --upgradable
sudo apt update
sudo apt upgrade
```

The first line shows what is waiting. The second fetches the latest lists from the servers, and the third installs the new versions. The apt manual describes `list` as a way to display packages "satisfying certain criteria", with options for installed, upgradeable or all versions (Debian APT, apt(8)) [3]. Make the last two a weekly habit at the very least.

## Three Families

Linux software arrives in packages, and three big families cover most machines you will meet.

| Family | Package file | Tool |
|---|---|---|
| Debian, Ubuntu, Mint | `.deb` | apt and dpkg |
| Red Hat, Fedora, Rocky, Alma | `.rpm` | dnf |
| Arch | `.pkg.tar.zst` | pacman |

His notes from the time named yum for the Red Hat side. yum was the older tool, and dnf took its place. Fedora's change page for the newest generation, DNF5, says the package "will provide a /usr/bin/yum symlink for backwards compatibility" (Fedora Project, fedoraproject.org) [4]. So typing yum still works, and it quietly runs dnf.

The Arch line was blank in his notes. The Arch wiki shows the ending in its own example of installing a local package, `pacman -U /path/to/package/package_name-version.pkg.tar.zst` (Arch Linux, wiki.archlinux.org) [5].

## Look Before You Install

When you do not know the exact name, search for it. Our example was a small tool called `tree`.

```
apt search tree
apt show tree
```

`apt show` is the label on the box. On our lab machine it gave the version, 2.3.1, the team that maintains it in Ubuntu, the Debian original it comes from, and the space it takes, about 125 kB. Reading that label first is a good habit. It tells you who you are trusting before you trust them.

## Every Dot Counts

Rahim's second way was installing from a file already on the disk. `apt download` fetches the `.deb` without installing it, and then you install the file.

```
apt download tree
sudo apt install ./tree_2.3.1-1_amd64.deb
```

He warned his class that every dot of that line matters, and he was right. To apt, a bare word is a package name. The apt-get manual says each argument to install "is a package name, not a fully qualified filename" (Debian APT, apt-get(8)) [6]. The `./` in front turns the word into a path. We tried the same file without it on the desk, and apt answered "Unable to locate package". It went looking in its lists for a package with that long name, and of course found none.

## Under apt, dpkg

apt fetches packages and works out what else they need. Underneath it sits dpkg, the tool that actually unpacks a `.deb` and keeps the record of what is installed.

```
dpkg -l tree
dpkg -L tree
```

The first line starts with `ii`. The dpkg-query manual explains the letters. "The first three columns of the output show the desired action, the package status, and errors, in that order", and in both of the first two columns i stands for install and installed (Debian, dpkg-query(1)) [7]. So `ii` means you asked for it, and it is there. The second command lists every file the package put on the disk. Run `tree` in a folder of your own afterwards and it draws the folder and everything in it.

## Did Anyone Swap a File?

The package system remembers more than names. When a package is installed, dpkg stores a checksum for each of its files, and it can compare the disk with that record later.

```
sudo dpkg --verify
```

It prints only the files that differ. A line such as `??5?????? /usr/bin/something` is the one to read. The dpkg manual says a 5 in the third place means "the digest check failed, which means the file contents have changed" (Debian, dpkg(1)) [8]. On a machine you suspect, that is a fast first look for a program someone replaced.

The same manual adds a warning in the next breath. It calls this "only an integrity check" that "should not be considered as any kind of security verification" [8]. Those stored checksums live in dpkg's own database, and an intruder who became root can change the file and the database together. A clean result is a good sign and nothing more. When it matters, compare the suspect file with a copy from a clean machine or a fresh download of the same package.

dpkg also keeps a diary. Its default log is `/var/log/dpkg.log`, and every install, upgrade and removal lands there with a date and time [8].

```
grep " install " /var/log/dpkg.log | tail
```

A package nobody remembers installing, at three in the morning, tells its own story.

## Exercises

Allow twenty minutes.

1. Run `apt list --upgradable` and count the updates waiting on your machine.
2. Search for `tree` with `apt search` and read `apt show tree`.
3. Download it with `apt download`, then install the file with `sudo apt install ./` and the full name.
4. Try the same install without `./` and read the error.
5. List its files with `dpkg -L tree`, then remove it with `sudo apt remove tree`.
6. Run `sudo dpkg --verify` and look up any file it names.
7. Find the last five installs in `/var/log/dpkg.log`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which file would you install on Fedora?
   <details><summary>Answer</summary>The `.rpm`, with dnf. Typing yum still works, because it points at dnf.</details>
2. You downloaded `tree_2.3.1-1_amd64.deb` into the folder you are in. How do you install it?
   <details><summary>Answer</summary>`sudo apt install ./tree_2.3.1-1_amd64.deb`. Without the `./`, apt looks for a package of that name.</details>
3. `dpkg --verify` prints nothing on a server you were asked to check. Is the server clean?
   <details><summary>Answer</summary>Not necessarily. The checksums sit in dpkg's own database, which root can change. Treat it as a first look and keep checking.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Know what you run, and keep it updated. In the next lesson we start writing shell scripts.

## References

1. NIST National Vulnerability Database, "CVE-2021-44228," published 10 December 2021, https://nvd.nist.gov/vuln/detail/CVE-2021-44228. Accessed 21 December 2026.
2. Apache Logging Services, "Log4j security vulnerabilities," https://logging.apache.org/security.html. Accessed 21 December 2026.
3. Debian APT, "apt(8): command-line interface," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/apt.8.html. Accessed 22 December 2026.
4. Fedora Project, "Changes/SwitchToDnf5," https://fedoraproject.org/wiki/Changes/SwitchToDnf5. Accessed 21 December 2026.
5. Arch Linux, "pacman," ArchWiki, https://wiki.archlinux.org/title/Pacman. Accessed 21 December 2026.
6. Debian APT, "apt-get(8): APT package handling utility, command-line interface," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
7. Debian, "dpkg-query(1): a tool to query the dpkg database," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
8. Debian, "dpkg(1): package manager for Debian," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/dpkg.1.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
