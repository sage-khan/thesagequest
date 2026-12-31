# A Server Needs No Desktop

*An article to go with lesson 5.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

After the desktops, Rahim turned to machines that have none. His point was simple. A server is there to do one job, and everything that does not serve that job takes memory and processor time away from it. A graphical desktop is the largest such thing. So servers usually run without one, and you reach them over the network with SSH, which comes in lesson 5.5.

## The Console Behind the Desktop

Without a desktop, what you see is a text console. Rahim called it the teletype, the old name behind tty, from the days when a terminal was a typewriter wired to the computer. You get a login prompt and nothing else. After the name and the password comes a shell, and from there everything in this course works exactly as before.

A desktop machine has these consoles as well. Press Ctrl+Alt+F3 and the screen turns into tty3, a plain login prompt. On our lab machine, Ubuntu 26.04.1, Ctrl+Alt+F2 brought the desktop back. It is worth knowing these keys before you need them. When a desktop freezes, a console is often the quickest way to log in and see what went wrong.

## Whole Stacks at Once

Then he asked how to install a web server with its database in one go. Debian and Ubuntu have tasksel for that. A task is a named group of packages, such as a web server, a mail server or a desktop, and `tasksel --list-tasks` will "list on stdout the tasks that would be displayed in the tasksel interface" (Debian, tasksel(8)) [1].

```
apt policy tasksel
sudo apt install tasksel
tasksel --list-tasks
```

On our desktop install tasksel was not there, though the archive had it, version 3.87ubuntu1. Try it in a virtual machine. On a real server most people today install the few packages they need by name, which keeps the list of running software short and known.

## Every Distribution Has a Family

```
cat /etc/os-release
```

The file names the release and, in the line ID_LIKE, the family it belongs to. Ours says debian. His lecture also covered the Red Hat family, and the commands differ more than the ideas.

| Debian, Ubuntu | Fedora |
|---|---|
| `apt search htop` | `dnf search htop` |
| `sudo apt install htop` | `sudo dnf install htop` |
| `sudo apt upgrade` | `sudo dnf upgrade` |
| `dpkg -l` | `rpm -qa` |

One catch on the enterprise members of that family. On Fedora, htop is in the normal repositories. On RHEL and AlmaLinux it comes from EPEL, and Fedora's package list shows htop built for EPEL 8, 9 and 10 (Fedora Project, htop package) [2]. EPEL is "a high quality set of additional packages for Enterprise Linux" that "will never conflict with or replace packages in the base Enterprise Linux distributions," and AlmaLinux turns it on with `dnf install epel-release` (AlmaLinux Wiki, Extra Repositories) [3]. So on AlmaLinux the second line above works only after that first step.

The lecture said CentOS uses yum. That is out of date in two ways. CentOS Linux has ended, its last version 7 on 30 June 2024 (CentOS Project, End dates are coming) [4], and yum itself is now only another name. Fedora's switch to dnf5 promised a "/usr/bin/yum symlink for backwards compatibility" (Fedora Project, Changes/SwitchToDnf5) [5]. We checked it in a Fedora 45 container on our server. Both `/usr/bin/yum` and `/usr/bin/dnf` pointed to dnf5, version 5.4.6.

## Secure Boot Is for Everyone

His notes said only Windows and Ubuntu are signed for Secure Boot. Far more are. Secure Boot is supported by "several Linux distributions including Fedora (since version 18), openSUSE (since version 12.3), RHEL (since version 7)," Debian since version 10, Ubuntu since 12.04.2 and others (Wikipedia, UEFI) [6]. Most of them start through shim, "a first-stage UEFI bootloader" (shim project, README) [7], which lesson 4.3 met on our own machine. A server you plan to run with Secure Boot on is no reason to pick Ubuntu over the rest.

## Programs That Run Anywhere

Some programs come in a form that runs on any distribution.

| Format | How it works |
|---|---|
| snap | from the Snap Store, Ubuntu's own |
| Flatpak | mostly from Flathub, sandboxed, with shared runtimes |
| AppImage | one file, made executable and run |

Flatpak calls itself "a framework for distributing desktop applications across various Linux distributions" (Flatpak, Introduction to Flatpak) [8]. AppImage's first principle is "One app = one file" (AppImage, Concepts) [9]. On our lab machine `snap list` showed that even Firefox came as a snap. These formats are made for desktop programs above all. On a server, packages from the distribution are still the normal way, because they get security updates through the same `apt upgrade` as everything else.

## Logs From the First Day

One more choice belongs at install time, long before anything goes wrong. A server that forgets its logs at every restart leaves nothing to investigate after a break-in. systemd's journal can be kept in memory or on disk, and the setting is Storage= in journald.conf. With "volatile" the journal lives only below /run and is gone at the next start, and "none" keeps nothing. "auto" behaves like "persistent" if the /var/log/journal directory exists, and "volatile" otherwise. The film stops at that point. The Ubuntu 26.04 manual adds that the default is "persistent," a value "determined at compilation time" (systemd, journald.conf(5)) [10]. So a fresh Ubuntu server keeps its journal on disk, and the thing to check is that nobody changed it.

```
ls -ld /var/log/journal
grep -r '^Storage' /etc/systemd/journald.conf /etc/systemd/journald.conf.d 2>/dev/null
journalctl --list-boots | head
```

The first line shows the folder, the second shows whether anyone changed the setting, and the third lists the boots the journal still remembers. One line in the list means it remembers only this boot. Check the clock the same day. Lesson 4.8 showed why a log with the wrong time is a weak witness.

## Exercises

Allow fifteen minutes, the tasksel part in a virtual machine.

1. Press Ctrl+Alt+F3, look at the console, and go back to the desktop.
2. Read `/etc/os-release` and find ID_LIKE.
3. In a virtual machine, install tasksel and list its tasks.
4. Run `snap list` and see what came as a snap.
5. Run `journalctl --list-boots` and count how many starts your journal remembers.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. On Fedora, which command installs htop?
   <details><summary>Answer</summary>sudo dnf install htop. On RHEL or AlmaLinux, turn on EPEL first.</details>
2. Why do servers usually run without a desktop?
   <details><summary>Answer</summary>To leave memory and processor for the work. They are managed over the network anyway.</details>
3. Is yum still a separate program on Fedora?
   <details><summary>Answer</summary>No. It is a link to dnf5.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Pick the family, then the tools. In the next lesson we look at where apt finds its packages and why it trusts them.

## References

1. Debian, "tasksel(8): a user interface for installing tasks," Debian manpages, trixie, https://manpages.debian.org/trixie/tasksel/tasksel.8.en.html. Accessed 21 December 2026.
2. Fedora Project, "htop," Fedora Packages, https://packages.fedoraproject.org/pkgs/htop/htop/. Accessed 28 December 2026.
3. AlmaLinux Wiki, "Extra Repositories: EPEL," https://wiki.almalinux.org/repos/Extras.html. Accessed 28 December 2026.
4. CentOS Project, "End dates are coming for CentOS Stream 8 and CentOS Linux 7," CentOS blog, https://blog.centos.org/2023/04/end-dates-are-coming-for-centos-stream-8-and-centos-linux-7/. Accessed 22 December 2026.
5. Fedora Project, "Changes/SwitchToDnf5," Fedora Project Wiki, https://fedoraproject.org/wiki/Changes/SwitchToDnf5. Accessed 21 December 2026.
6. Wikipedia, "UEFI," https://en.wikipedia.org/wiki/UEFI. Accessed 21 December 2026.
7. shim project, "shim, a first-stage UEFI bootloader," README, GitHub, https://github.com/rhboot/shim. Accessed 21 December 2026.
8. Flatpak, "Introduction to Flatpak," Flatpak documentation, https://docs.flatpak.org/en/introduction.html. Accessed 21 December 2026.
9. AppImage, "Concepts," AppImage documentation, https://docs.appimage.org/introduction/concepts.html. Accessed 21 December 2026.
10. systemd, "journald.conf(5): Journal service configuration files," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/journald.conf.5.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
