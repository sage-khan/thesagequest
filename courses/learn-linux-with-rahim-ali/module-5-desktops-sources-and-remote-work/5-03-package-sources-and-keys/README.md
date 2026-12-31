# 5.3 Package sources and their keys

*Where apt finds its packages, and why it trusts them*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Where packages come from

Packages come from repositories, as Rahim said at the start of the course. apt keeps their lists on your machine.

> **A repository is an address where packages and their lists are published**  
> apt update fetches the lists. apt upgrade installs the newer packages they name.

In his class, the list of sources was one file. Look at it on a new Ubuntu.

![On new Ubuntu, the old file only points elsewhere. The sources now live in this folder.](images/src-01-list.png)

*On new Ubuntu, the old file only points elsewhere. The sources now live in this folder.*

It points to this folder.

## The sources file

Each source names its type and its address.

![The kind of package, and the address. The release, with its updates and backports. The components. And the key that must have signed it.](images/src-02-deb822.png)

*The kind of package, and the address. The release, with its updates and backports. The components. And the key that must have signed it.*

Then the release. Then the components. And the key that must have signed it. He named main, contrib and non-free. Those are Debian's names. Ubuntu uses four others.

**Components in the two families**

| Ubuntu | Debian |
|---|---|
| main: supported by Canonical | main: free software |
| restricted: closed drivers and tools | non-free-firmware: firmware |
| universe: free, kept by the community | contrib: free, but needs something not free |
| multiverse: licences that limit it | non-free: not free software |

## Keys

Then he added a source that Ubuntu does not have.

> **DBeaver is not in Ubuntu's repositories, so we add DBeaver's own**  
> A database editor. We stop after apt update, and remove it again.

As he said, apt checks a signature before it trusts a package. The signature is OpenPGP, the standard that grew out of Pretty Good Privacy.

![aptchain](images/aptchain-3.png)

To be exact, the signature sits on one file of the repository. And through its checksums it covers every package. His notes added the key with apt-key.

![apt 3.2 on our machine. The apt-key of his notes is gone.](images/src-04-aptkey.png)

*apt 3.2 on our machine. The apt-key of his notes is gone.*

That command no longer exists.

## Adding DBeaver by hand

These are the steps of the DBeaver project today. His Brave example in the notes already worked this way.

**DBeaver's own steps today**

| Command | What it does |
|---|---|
| wget -qO- https://dbeaver.io/debs/dbeaver.gpg.key | downloads the key |
| sudo gpg --dearmor -o /usr/share/keyrings/dbeaver.gpg.key | keeps it as a keyring |
| echo "deb [signed-by=...] https://dbeaver.io/debs/dbeaver-ce /" | the line for the source |
| sudo tee /etc/apt/sources.list.d/dbeaver.list | writes that line as root |
| sudo apt-get update | reads the new list |

First comes the key.

![The key, saved as a keyring.](images/src-05-key.png)

*The key, saved as a keyring.*

Then the source line. tee, as he explained, takes its input and writes it to a file.

![tee prints the line and writes it to the file.](images/src-06-tee.png)

*tee prints the line and writes it to the file.*

Why not sudo echo into the file?

> **sudo echo with > fails, because your own shell opens the file**  
> The redirection happens before sudo runs. sudo tee opens the file as root.

Now we run apt update.

![apt now reads DBeaver's signed index.](images/src-07-update.png)

*apt now reads DBeaver's signed index.*

The package is there to install.

![A version apt could install. And where it comes from.](images/src-08-policy.png)

*A version apt could install. And where it comes from.*

It comes from DBeaver's own address.

## The shortcut and the clean-up

On Ubuntu, he showed the easier way, with the PPA, the personal package archive.

> **On Ubuntu, add-apt-repository does all of it in one step**  
> sudo add-apt-repository ppa:serge-rider/dbeaver-ce fetches the key and writes the source.

We did not install it. We removed the list and the key.

![List and key removed, and apt no longer knows the package.](images/src-09-gone.png)

*List and key removed, and apt no longer knows the package.*

## Sources as a way in

Trust is the point of a package source, and that is exactly why one can be abused.

> **A source added to apt is trusted at every update**  
> An intruder who adds a source and its key can push programs with the next upgrade. ls -l /etc/apt/sources.list.d /etc/apt/keyrings /usr/share/keyrings /etc/apt/trusted.gpg.d shows what was added, and when.

A source is only as safe as its key. Next, scheduled jobs.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Read the sources file of your Ubuntu, and find its components.
2. List /usr/share/keyrings.
3. In a virtual machine, add DBeaver's source with its key.
4. Run apt-cache policy dbeaver-ce, then install it if you like.
5. Remove the list and the key, and run apt update again.

## Check yourself

1. What does apt update do?

   - installs newer packages
   - fetches the package lists from every source
   - updates the kernel only
   - removes old keys

   <details><summary>Answer</summary>fetches the package lists from every source. apt upgrade then installs what those lists offer.</details>

2. Why do we write the source line with sudo tee?

   - tee is faster than echo
   - the file is opened by tee, running as root
   - echo cannot write text
   - apt reads only files made by tee

   <details><summary>Answer</summary>the file is opened by tee, running as root. With > the file would be opened by our own shell, without root.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- sources.list(5), apt-secure(8), apt-key(8)
- Ubuntu Server docs: package management
- Debian Reference, chapter 2
- dbeaver.io/download
- bash(1): redirection

---

Previous: [5.2 Choosing a server, and other distributions](../../module-5-desktops-sources-and-remote-work/5-02-choosing-a-server/) · Next: [5.4 Scheduled jobs: cron and timers](../../module-5-desktops-sources-and-remote-work/5-04-scheduled-jobs/)
