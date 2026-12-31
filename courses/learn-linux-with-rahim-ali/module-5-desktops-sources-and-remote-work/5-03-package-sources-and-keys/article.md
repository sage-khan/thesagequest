# A Source Is Only as Safe as Its Key

*An article to go with lesson 5.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Packages come from repositories, as Rahim said at the very start of the course. This lesson asks the next two questions. Where does apt keep the list of those repositories, and why does it believe what they send? The answers matter more than they first seem, because a package source is a standing invitation to install software as root.

## Update, Then Upgrade

A repository is an address where packages and their lists are published. `apt update` fetches the lists from every source. `apt upgrade` then installs the newer packages those lists name. The two are easy to mix up, and the order is always the same. Fresh lists first, then the packages.

## The Sources Moved House

In his class the sources lived in one file, `/etc/apt/sources.list`. Look at it on a new Ubuntu and it only points elsewhere.

```
cat /etc/apt/sources.list
cat /etc/apt/sources.list.d/ubuntu.sources
```

On our lab machine, Ubuntu 26.04.1 with apt 3.2.0, the old file held a comment and nothing more. The real list is `ubuntu.sources`, written in the deb822 style, one field per line. The manual describes both styles and adds that files in that folder need the ending `.list` for the old style or `.sources` for the new one (APT, sources.list(5)) [1]. A file with any other ending is ignored.

Each block names the kind of package, the address, the release with its updates and backports, the components and the key that must have signed it. Debian's own reference shows the same layout for a Debian system in `debian.sources` (Debian, Debian Reference, chapter 2) [2].

## Two Families, Two Sets of Names

He named main, contrib and non-free. Those are Debian's components, and Debian now adds non-free-firmware [2]. Ubuntu uses four others, which its wiki sorts by "how reliably they can be maintained, who is primarily responsible for their maintenance, and whether they are open/closed source" (Ubuntu Wiki, Repositories) [3].

| Ubuntu | Debian |
|---|---|
| main, supported by Canonical | main, free software |
| restricted, closed-source tools, codecs and drivers | non-free-firmware, firmware |
| universe, free, kept by the community | contrib, free but needs something not free |
| multiverse, not fully open source | non-free, not free software |

Ubuntu's documentation adds a warning worth reading twice. "Packages in Universe and Multiverse are not officially supported and do not receive security patches, except through Ubuntu Pro's Expanded Security Maintenance" (Ubuntu Server documentation, Package management) [4]. Both are enabled by default.

## What the Key Actually Signs

As he said, apt checks a signature before it trusts anything. The signature is OpenPGP, the open standard that grew out of Pretty Good Privacy, and apt's own manual speaks of "the binary OpenPGP format" for keyrings (APT, apt-key(8)) [5].

To be exact, the signature sits on one file of the repository. apt "does signature checking of the Release file for all repositories" (APT, apt-secure(8)) [6]. The Release file holds checksums of the package lists, and the lists hold checksums of every package. One signature therefore covers everything, as long as the chain of checksums holds.

## apt-key Has Gone

His notes added keys with `apt-key`. The manual already said goodbye years ago. "apt-key(8) will last be available in Debian 12 and Ubuntu 24.04" [5]. On our 26.04 lab machine the command no longer exists. The same page gives the new rule. Keys sit in their own keyring files, and each source names its key with Signed-By. "Since APT 2.4, /etc/apt/keyrings is provided as the recommended location for keys not managed by packages" [5].

## Adding DBeaver by Hand

DBeaver, a database editor, is not in Ubuntu's repositories, so we added DBeaver's own. These are the project's steps as its download page gives them today (DBeaver, Download) [7], and his Brave example in the notes already worked the same way.

```
sudo wget -q -O - https://dbeaver.io/debs/dbeaver.gpg.key | sudo gpg --dearmor -o /usr/share/keyrings/dbeaver.gpg.key
echo "deb [signed-by=/usr/share/keyrings/dbeaver.gpg.key] https://dbeaver.io/debs/dbeaver-ce /" | sudo tee /etc/apt/sources.list.d/dbeaver.list
sudo apt-get update
apt-cache policy dbeaver-ce
```

The first line fetches the key and stores it as a binary keyring. The second writes the source line. Note that DBeaver puts its key in `/usr/share/keyrings`, a folder meant for keys that packages install. For a key you add yourself, apt's manual prefers `/etc/apt/keyrings`, and the line works the same with that path in both places.

Why `sudo tee` and not `sudo echo ... >`? The redirection is done by your own shell before sudo even starts, and your shell has no right to write in `/etc/apt`. bash's manual says it in its first line on the subject. "Before a command is executed, its input and output may be redirected using a special notation interpreted by the shell" (GNU Bash, bash(1)) [8]. `tee` opens the file itself, and tee runs as root.

After the update, `apt-cache policy` showed version 26.3.1 ready to install, from DBeaver's own address. We stopped there and removed the list and the key again.

```
sudo rm /etc/apt/sources.list.d/dbeaver.list /usr/share/keyrings/dbeaver.gpg.key
sudo apt-get update
```

## The PPA Shortcut

On Ubuntu he showed the easier way, a PPA, a personal package archive on Launchpad. `add-apt-repository` takes the form `ppa:USER/PPA` (Ubuntu, add-apt-repository(1)) [9], fetches the archive's key and writes the source in one step. DBeaver publishes one too.

```
sudo add-apt-repository ppa:serge-rider/dbeaver-ce
```

## Every Source Is a Way In

Trust is the point of a package source, and that is exactly what makes one worth abusing. Ubuntu's page on third-party repositories puts the danger plainly. "APT repositories run code that is not sandboxed," and between your distribution and a third party "APT and dpkg provide no security boundary between them" (Ubuntu Server documentation, Third party repository usage) [10]. Whoever controls a source and its key can push a program at the next upgrade, and that program installs as root.

```
ls -l /etc/apt/sources.list.d /etc/apt/keyrings /usr/share/keyrings /etc/apt/trusted.gpg.d
```

Look in all four places. The film's slide names the first two, and our own DBeaver test put the key in the third. A source or key with a date nobody can explain deserves the same suspicion as an unknown user account.

## Exercises

Allow twenty minutes, in a virtual machine.

1. Read `ubuntu.sources` and find its components.
2. List `/usr/share/keyrings` and `/etc/apt/keyrings`.
3. Add DBeaver's source with its key, this time with the key in `/etc/apt/keyrings`.
4. Run `apt-cache policy dbeaver-ce`, and install it if you like.
5. Remove the list and the key, run `apt update`, and check that the package is unknown again.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does `apt update` do?
   <details><summary>Answer</summary>It fetches the package lists from every source. apt upgrade then installs what they offer.</details>
2. Why do we write the source line with sudo tee?
   <details><summary>Answer</summary>tee opens the file, and tee runs as root. With > our own shell would open it, without root.</details>
3. Which file of a repository carries the signature?
   <details><summary>Answer</summary>The Release file. Its checksums cover the lists, and theirs cover each package.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. A source is only as safe as its key. In the next lesson the machine starts doing jobs on its own, on a schedule.

## References

1. APT, "sources.list(5): List of configured APT data sources," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/sources.list.5.html. Accessed 21 December 2026.
2. Debian, "Debian Reference, Chapter 2. Debian package management," https://www.debian.org/doc/manuals/debian-reference/ch02.en.html. Accessed 21 December 2026.
3. Ubuntu Wiki, "Repositories," https://help.ubuntu.com/community/Repositories. Accessed 28 December 2026.
4. Ubuntu Server documentation, "Package management," https://ubuntu.com/server/docs/how-to/software/package-management/. Accessed 21 December 2026.
5. APT, "apt-key(8): Deprecated APT key management utility," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/apt-key.8.html. Accessed 21 December 2026.
6. APT, "apt-secure(8): Archive authentication support for APT," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/apt-secure.8.html. Accessed 21 December 2026.
7. DBeaver, "Download," https://dbeaver.io/download/. Accessed 21 December 2026.
8. GNU Bash, "bash(1): GNU Bourne-Again SHell," section Redirection, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
9. Ubuntu, "add-apt-repository(1): Adds a repository into the /etc/apt/sources.list or /etc/apt/sources.list.d," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/add-apt-repository.1.html. Accessed 21 December 2026.
10. Ubuntu Server documentation, "Third party repository usage," https://ubuntu.com/server/docs/explanation/software/third-party-repository-usage/. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
