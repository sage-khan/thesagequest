# Who Draws Your Screen?

*An article to go with lesson 5.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Part 5 opens with the screen. Rahim began with the moment everyone sees and nobody thinks about, the login screen, and worked his way down to the program that puts each window on the glass. Three names carry the whole lesson. A display manager shows the login screen, a desktop takes over after it, and a compositor draws what you see. Once those three are apart in your head, most of the forum threads about Linux desktops start to make sense.

## The Login Screen Has a Name

The program behind the login screen is the display manager. It asks for your name and password, and then it starts a desktop session for you. Rahim knew three of them well and wrote down which desktop each one usually brings.

| Display manager | Usually starts |
|---|---|
| GDM, the GNOME Display Manager | GNOME, on Ubuntu and Fedora |
| SDDM, the Simple Desktop Display Manager | KDE Plasma |
| LightDM, the Light Display Manager | Xfce, MATE and others |

The full names matter, because the short ones get misread. SDDM is the "Simple Desktop Display Manager" (Wikipedia, Simple Desktop Display Manager) [1], and LightDM's own README calls it "a lightweight, cross-desktop display manager" (LightDM project, README) [2]. Cross-desktop is the word to keep. Any display manager can start any desktop, and the pairs in the table are habits that look and work well together.

```
systemctl status display-manager
echo $XDG_SESSION_TYPE
echo $XDG_CURRENT_DESKTOP
```

On our lab machine, Ubuntu 26.04.1 with GNOME Shell 50.1, the first line answered with gdm3. systemd keeps the general name display-manager as another name for whichever one the system uses, so the same command works on Xubuntu or Kubuntu. The session type came back as wayland and the desktop as `ubuntu:GNOME`, which is Ubuntu's version of GNOME.

## Who Builds GNOME

His notes said GNOME is built by Red Hat. The picture is wider than one company. "The GNOME Project is composed of both volunteers and paid contributors, the largest contributor being Red Hat" (Wikipedia, GNOME) [3]. For a learner the practical point is small but real. A desktop does not belong to one vendor, so the same GNOME runs on Ubuntu, Fedora and Debian.

The others are one install away, and they live happily beside each other.

```
apt policy sddm lightdm xfce4 kde-plasma-desktop
```

All four had candidates in Ubuntu's archive on the lab machine. Try them in a virtual machine first. Installing lightdm asks which display manager should start at boot, and the wrong answer on your daily machine is an annoying evening.

## Every Desktop Has a Toolkit

Programs draw their buttons and menus with a toolkit. GNOME and Xfce use GTK, and KDE Plasma uses Qt.

```
ldd /usr/bin/nautilus | grep -i gtk
```

`ldd` lists the libraries a program links to, and the Files app on our machine linked to GTK 4. A Qt program still runs on GNOME. apt brings the Qt libraries along as a dependency, and the window simply looks a little foreign.

## X, the Old Middleman

Then Rahim went deeper, into how a window reaches the screen. For decades the answer was X. "X originated as part of Project Athena at Massachusetts Institute of Technology (MIT) in 1984," and the protocol "has been at version 11 (hence "X11") since September 1987" (Wikipedia, X Window System) [4]. X was built for networks. A program asks an X server to draw for it, and that program and the screen could sit on different machines.

On a single desktop that server in the middle became one step too many. The Wayland developers say it bluntly. "The X server is now just a middle man that introduces an extra step between applications and the compositor and an extra step between the compositor and the hardware" (Wayland project, Wayland architecture) [5].

## Wayland Is a Protocol

Here is where most confusion starts, so it is worth being exact. Wayland is no display manager and no desktop. Its own FAQ calls it "a protocol between a compositor and its clients" (Wayland project, FAQ) [6]. The compositor is the program that does the drawing, and in Wayland "the compositor is the display server" [5]. The project began with Kristian Høgsberg's first commit of 30 September 2008 (Wikipedia, Wayland) [7].

```
ps -eo pid,comm | grep -E 'gdm|gnome-shell|Xwayland'
ls /usr/share/xsessions /usr/share/wayland-sessions
```

On our machine the process list showed gdm and its helpers, then gnome-shell, which is also the compositor, and Xwayland. Xwayland is the X server rebuilt to run "upon the Wayland protocol" (Wikipedia, X.Org Server) [8], and it is there so older X11 programs keep working.

In his class Ubuntu still used X. Wayland became Ubuntu's default again in 21.04, and "Ubuntu 25.10 removed the GNOME X.Org session following its disablement in GNOME 49" [7]. The second command above proves it on a fresh 26.04 install. There is no xsessions folder at all, only one session, on Wayland.

## What Changes for You

Most of the time, nothing. You log in and work. The difference shows when an old guide tells you to edit an Xorg configuration file, or to pick an X11 session at the login screen. On a fresh Ubuntu 26.04 there is no such session to pick, and Xwayland only carries the programs that still speak X11. When a tutorial assumes X, check its date first.

## Exercises

Allow twenty minutes, most of it in a virtual machine.

1. Print your session type with `echo $XDG_SESSION_TYPE`.
2. Run `systemctl status display-manager` and note which one runs.
3. Look for Xwayland in the process list.
4. In a virtual machine, install lightdm and choose it when asked.
5. Log out, look at the new login screen, and log in to GNOME from it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which program shows the login screen on Ubuntu?
   <details><summary>Answer</summary>GDM, the display manager. GNOME starts after you log in.</details>
2. What is Wayland?
   <details><summary>Answer</summary>A protocol between programs and the compositor. On GNOME, gnome-shell is the compositor.</details>
3. An old X11 program still opens on Ubuntu 26.04. Which helper makes that possible?
   <details><summary>Answer</summary>Xwayland, an X server that runs on top of Wayland.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Login screen, desktop, compositor. In the next lesson we leave the desktop behind and choose a server.

## References

1. Wikipedia, "Simple Desktop Display Manager," https://en.wikipedia.org/wiki/Simple_Desktop_Display_Manager. Accessed 21 December 2026.
2. LightDM project, "LightDM README," GitHub, https://github.com/ubuntu/lightdm. Accessed 21 December 2026.
3. Wikipedia, "GNOME," https://en.wikipedia.org/wiki/GNOME. Accessed 21 December 2026.
4. Wikipedia, "X Window System," https://en.wikipedia.org/wiki/X_Window_System. Accessed 21 December 2026.
5. Wayland project, "Wayland architecture," freedesktop.org, https://wayland.freedesktop.org/architecture.html. Accessed 21 December 2026.
6. Wayland project, "Wayland FAQ," freedesktop.org, https://wayland.freedesktop.org/faq.html. Accessed 21 December 2026.
7. Wikipedia, "Wayland (protocol)," https://en.wikipedia.org/wiki/Wayland_(protocol). Accessed 21 December 2026.
8. Wikipedia, "X.Org Server, XWayland," https://en.wikipedia.org/wiki/X.Org_Server#XWayland. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
