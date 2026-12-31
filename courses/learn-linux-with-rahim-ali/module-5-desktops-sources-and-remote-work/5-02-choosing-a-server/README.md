# 5.2 Choosing a server, and other distributions

*Without a desktop, and beyond Ubuntu*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## A server without a desktop

After the desktops, Rahim turned to machines that have none. As he said, a server needs no desktop.

> **A server usually runs without a desktop**  
> The memory a desktop would take goes to the work instead. You reach the server over the network, with SSH.

Without a desktop, what you see is a text console. He called it the teletype, the old name behind tty.

![tty3, a text console, on our lab machine. A login prompt, and nothing else.](images/srv-05-console.png)

*tty3, a text console, on our lab machine. A login prompt, and nothing else.*

You log in with a name and a password, and get a shell. A desktop machine has these consoles too.

> **Ctrl+Alt+F3 opens a text console, even on a desktop machine**  
> On our machine, Ctrl+Alt+F2 brought the desktop back.

## Groups of packages

Then he asked how to install a whole stack at once, such as a web server with its database.

> **tasksel installs a whole group of packages at once**  
> A web server, a mail server or a desktop. sudo tasksel --list-tasks shows the groups.

On our desktop, tasksel was not there.

![Not on a desktop install, but one apt install away.](images/srv-02-tasksel.png)

*Not on a desktop install, but one apt install away.*

## Other families

Every distribution belongs to a family. Ask the system which one.

![Which release we run. And the family it belongs to.](images/srv-04-os.png)

*Which release we run. And the family it belongs to.*

Ours is Debian's. His lecture also covered the Red Hat family. The commands differ, the ideas do not.

**The same job in two families**

| Debian, Ubuntu | Fedora (RHEL, AlmaLinux: add EPEL first) |
|---|---|
| apt search htop | dnf search htop |
| sudo apt install htop | sudo dnf install htop |
| sudo apt upgrade | sudo dnf upgrade |
| dpkg -l | rpm -qa |

The lecture said CentOS uses yum.

> **yum is now only another name for dnf**  
> On Fedora 45, both /usr/bin/yum and /usr/bin/dnf point to dnf5.

And his notes said only Windows and Ubuntu are signed for Secure Boot.

> **Secure Boot is not only for Windows and Ubuntu**  
> Fedora, RHEL, Debian, openSUSE and others start with it too, through shim.

## Programs for every distribution

Some programs come in a form that runs on any distribution.

**Programs that run on any distribution**

| Format | How it works |
|---|---|
| snap | from the Snap Store, in a sandbox; Ubuntu's own |
| Flatpak | mostly from Flathub, in a sandbox, with shared runtimes |
| AppImage | one file: make it executable and run it |

Our lab machine already has a few.

![On Ubuntu, even Firefox comes as a snap.](images/srv-03-snaps.png)

*On Ubuntu, even Firefox comes as a snap.*

## Logs from the first day

One more choice belongs at install time, long before anything goes wrong.

> **Decide at install that the server keeps its logs, and keeps the right time**  
> On Ubuntu 26.04 journald keeps the journal on disk by default (Storage=persistent); check that nobody changed it. A server that forgets its logs at every restart leaves nothing to investigate.

Pick the family, then the tools. Next, package sources and their keys.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Press Ctrl+Alt+F3, look at the console, and go back.
2. Read /etc/os-release and find ID_LIKE.
3. In a virtual machine, install tasksel and list its groups.
4. Run snap list and see what came as a snap.
5. Try a Fedora or AlmaLinux live image, and use dnf.

## Check yourself

1. On Fedora, which command installs htop?

   - apt install htop
   - sudo dnf install htop
   - snap htop
   - rpm htop

   <details><summary>Answer</summary>sudo dnf install htop. dnf, the package manager of the Fedora family. yum points to it too.</details>

2. Why do servers usually run without a desktop?

   - Linux servers cannot show one
   - to leave memory and processor for the work
   - SSH does not allow it
   - a desktop needs a licence

   <details><summary>Answer</summary>to leave memory and processor for the work. And they are managed over the network anyway.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- tasksel(8), Debian manpages
- Fedora wiki: Changes/SwitchToDnf5
- Flatpak and AppImage documentation
- Wikipedia: UEFI (Secure Boot)
- Basics lecture 20

---

Previous: [5.1 Desktops and display managers](../../module-5-desktops-sources-and-remote-work/5-01-desktops-and-display-managers/) · Next: [5.3 Package sources and their keys](../../module-5-desktops-sources-and-remote-work/5-03-package-sources-and-keys/)
