# 5.2 Choosing a server, and other distributions

*Without a desktop, and beyond Ubuntu*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## A server without a desktop

After the desktops, Rahim turned to machines that have none.

As he said, a server needs no desktop.

Without a desktop, what you see is a text console. He called it the teletype, the old name behind tty.

![tty3, a text console, on our lab machine. A login prompt, and nothing else.](images/srv-05-console.png)

*tty3, a text console, on our lab machine. A login prompt, and nothing else.*

You log in with a name and a password, and get a shell. A desktop machine has these consoles too.

## Groups of packages

Then he asked how to install a whole stack at once, such as a web server with its database.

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

And his notes said only Windows and Ubuntu are signed for Secure Boot.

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

## Your turn

Now on your own machine.

A short check. On Fedora, which command installs htop?

sudo dnf install htop. Why do servers usually run without a desktop?

To leave memory and processor for the work. Pick the family, then the tools. Next, package sources and their keys.

## Your turn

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

## Sources

- tasksel(8), Debian manpages
- Fedora wiki: Changes/SwitchToDnf5
- Flatpak and AppImage documentation
- Wikipedia: UEFI (Secure Boot)
- Basics lecture 20
