# 3.1 Packages and why updates matter

*Where your software comes from, and why patching it is not optional*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why updates matter

Rahim opened this class with a warning. In December 2021 the world was talking about Log4j.

> **In December 2021, one line typed into a login form could take over a server**  
> Log4Shell, CVE-2021-44228, scored 10 out of 10. A logging library ran code it was sent. The patch came out in days. Finding every program that carried the library took far longer.

Log4j is a library that writes log messages for programs written in Java. An attacker could type one special line into a login form. The server wrote it to its log, and the library fetched and ran the attacker's code. From there, a remote shell on the server. The patch came out in days. His point was the hard part. Nobody knew where to patch, because the library was hidden inside thousands of programs. So keep your machine updated. Our own lab machine, a few months after it was installed, had four hundred twenty eight updates waiting, three hundred twelve of them for security.

![Our lab machine, a few months after install, had 428 updates waiting, 312 of them security fixes.](images/pkg-00-banner.png)

*Our lab machine, a few months after install, had 428 updates waiting, 312 of them security fixes.*

## Three families

Linux software comes in packages, and there are three big families.

**Three families**

| Family | Package file, tool |
|---|---|
| Debian, Ubuntu, Mint | .deb, apt and dpkg |
| Red Hat, Fedora, Rocky, Alma | .rpm, dnf. yum is the older name |
| Arch | .pkg.tar.zst, pacman |

On Debian and on Ubuntu, packages are dot deb files, handled by apt and dpkg. Red Hat and Fedora use dot R P M, with yum in his notes and dnf today.

## Finding and installing

When you do not know the exact name, search. Here, a small tool called tree.

![apt search finds a package by name or description.](images/pkg-01-search.png)

*apt search finds a package by name or description.*

apt show tells you more before you install it. The name and the version.

![apt show gives the name and the version, 2.3.1. Ubuntu maintains it, from the Debian original. 125 kB on the disk.](images/pkg-02-show.png)

*apt show gives the name and the version, 2.3.1. Ubuntu maintains it, from the Debian original. 125 kB on the disk.*

Who looks after it, and how much space it takes. His second way was installing from a file on the disk. apt download fetches the dot deb without installing it.

![apt download fetches the .deb file without installing it.](images/pkg-03-download.png)

*apt download fetches the .deb file without installing it.*

Then sudo apt install, dot slash, and the full file name. Rahim's warning holds here. Miss one dot, and apt looks for a package name instead of a file.

![To install from the file, ./ tells apt this is a path, not a name. apt confirms it took the file.](images/pkg-04-install.png)

*To install from the file, ./ tells apt this is a path, not a name. apt confirms it took the file.*

dpkg, the lower tool under apt, tells you what is installed and which files a package put on the disk.

![In dpkg -l, ii means installed. dpkg -L lists every file the package put on the disk.](images/pkg-05-dpkg.png)

*In dpkg -l, ii means installed. dpkg -L lists every file the package put on the disk.*

Every file of tree, listed. And the tool itself. tree draws a folder and everything in it.

![And the tool works, as tree draws a folder and what is in it.](images/pkg-06-tree.png)

*And the tool works, as tree draws a folder and what is in it.*

## Checking what is installed

The package system also remembers what each file should look like. On a machine you suspect, that is a quick first look for a swapped program, though an intruder with root can change that record too.

> **dpkg can check installed files against the md5 sums their packages brought**  
> dpkg --verify prints only the files that differ; a 5 in the third place means the content changed. /var/log/dpkg.log keeps the date of every install and removal. It is a first look only, because root can change both.

Update first, ask questions later. Next, we start writing shell scripts.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Run apt list --upgradable. How many updates are waiting?
2. Search for tree with apt search and read apt show tree.
3. Download it with apt download and install the file with sudo apt install ./
4. List its files with dpkg -L tree, then remove it with sudo apt remove tree.

## Check yourself

1. Which file would you install on Fedora?

   - tree.deb
   - tree.rpm
   - tree.pkg.tar.zst
   - tree.exe

   <details><summary>Answer</summary>tree.rpm. Fedora and Red Hat use .rpm, installed with dnf.</details>

2. You downloaded this file into the folder you are in. How do you install it?

   ```
   tree_2.3.1-1_amd64.deb
   ```

   - sudo apt install tree_2.3.1-1
   - sudo apt install ./tree_2.3.1-1_amd64.deb
   - sudo dpkg tree
   - apt install tree.deb

   <details><summary>Answer</summary>sudo apt install ./tree_2.3.1-1_amd64.deb. The ./ and the full name with .deb tell apt it is a file.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- NVD, CVE-2021-44228 (Log4Shell)
- Apache Logging Services, Log4j security page
- Arch wiki, pacman
- DNF5 README, rpm-software-management
- man apt, man dpkg

---

Previous: [2.10 Special rights and access lists](../../module-2-users-editors-and-rights/2-10-special-rights-and-acls/) · Next: [3.2 Shell scripts: variables, quotes and sums](../../module-3-software-and-scripts/3-02-variables/)
