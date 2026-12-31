# 5.1 Desktops and display managers

*What happens between switching on and seeing your desktop*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## From login to desktop

In this class, Rahim explained what draws the screen. He began with the login screen. The program behind the login screen is the display manager.

![desk](images/desk-4.png)

After you log in, it starts a desktop. He knew three display managers well, and wrote down which desktop each one usually starts.

**Display managers and the desktops they usually come with**

| Display manager | Usually starts |
|---|---|
| GDM, the GNOME Display Manager | GNOME, on Ubuntu and Fedora |
| SDDM, the Simple Desktop Display Manager | KDE Plasma |
| LightDM, the Light Display Manager | Xfce, MATE and others |

As he said, the pairs are habits, not rules.

> **Any display manager can start any desktop**  
> The usual pairs simply look and work best together.

## On our machine

On Ubuntu, the display manager is GDM.

![Ubuntu's display manager is gdm3, and it is running.](images/dm-02-ddm.png)

*Ubuntu's display manager is gdm3, and it is running.*

systemd knows it under a general name.

![display-manager is another name for whichever one the system uses.](images/dm-03-dmstat.png)

*display-manager is another name for whichever one the system uses.*

Ask the session what it runs on.

![Our session runs on Wayland. And the desktop is GNOME, in Ubuntu's version.](images/dm-01-session.png)

*Our session runs on Wayland. And the desktop is GNOME, in Ubuntu's version.*

And which desktop. SDDM, LightDM, Xfce and KDE can all be installed beside it.

![The others are one apt install away.](images/dm-07-others.png)

*The others are one apt install away.*

His notes said GNOME is built by Red Hat.

> **GNOME is a community project. Red Hat is its largest contributor**  
> Volunteers and paid developers from several companies work on it. KDE has its own community.

## Toolkits

Programs draw their windows with a toolkit.

**Each desktop has a toolkit**

| Desktop | Toolkit |
|---|---|
| GNOME, Xfce | GTK |
| KDE Plasma | Qt |

ldd lists what a program links to.

![The Files app links to GTK 4.](images/dm-08-toolkits.png)

*The Files app links to GTK 4.*

A Qt program on GNOME still works. apt brings the Qt libraries with it, as a dependency.

## X11 and Wayland

Then he went deeper, into how a window reaches the screen. For decades, the answer was X.

> **In X11, programs ask an X server to draw for them**  
> X began at MIT in 1984, X11 came in 1987, both made to work over a network. The program and the screen could be on different machines.

On a single desktop, the server in the middle was one step too many. That is why Wayland was made.

> **Wayland is a protocol, not a display manager**  
> Programs talk to the compositor, which is the display server and draws the screen. Begun in 2008.

The compositor is the third box.

![desk](images/desk-4.png)

And older programs still work. In his class, Ubuntu still used X. Today it does not. These are the processes on our machine.

![gdm and its helpers. gnome-shell, which is also the compositor. Xwayland, for programs that still speak X11.](images/dm-05-procs.png)

*gdm and its helpers. gnome-shell, which is also the compositor. Xwayland, for programs that still speak X11.*

In GNOME, the shell itself does the drawing. Older programs still run, since a helper called Xwayland is there for them. In its October 2025 release, Ubuntu removed the X11 session for GNOME altogether.

![No X11 sessions any more. One session, on Wayland.](images/dm-04-sessions.png)

*No X11 sessions any more. One session, on Wayland.*

What is left runs on Wayland.

Login screen, desktop, compositor. Next, choosing a server.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find your session type with echo $XDG_SESSION_TYPE.
2. Check which display manager runs with systemctl status display-manager.
3. Look for Xwayland in the list of processes.
4. In a virtual machine, install lightdm and choose it when asked.
5. Log out, and look at the new login screen.

## Check yourself

1. Which program shows the login screen on Ubuntu?

   - GNOME Shell
   - GDM
   - Xwayland
   - systemd

   <details><summary>Answer</summary>GDM. GDM, the display manager. GNOME starts after you log in.</details>

2. What is Wayland?

   - a desktop
   - a display manager
   - a protocol between programs and the compositor
   - a toolkit

   <details><summary>Answer</summary>a protocol between programs and the compositor. The compositor speaks it. On GNOME, that is gnome-shell.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- wayland.freedesktop.org: FAQ and architecture
- Wikipedia: Wayland, X Window System, GNOME, SDDM
- LightDM README (GitHub)
- manual 4.1

---

Previous: [4.8 The clock and log rotation](../../module-4-hardware-and-start/4-08-clock-and-log-rotation/) · Next: [5.2 Choosing a server, and other distributions](../../module-5-desktops-sources-and-remote-work/5-02-choosing-a-server/)
