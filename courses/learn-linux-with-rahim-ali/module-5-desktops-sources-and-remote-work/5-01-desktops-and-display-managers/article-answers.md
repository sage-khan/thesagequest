# 5.1 Desktops and display managers, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 3 on an Ubuntu 24.04 laptop. Answers 4 and 5 belong in a virtual machine, and they describe what you should see.

1. `echo $XDG_SESSION_TYPE` prints `wayland` on a default Ubuntu desktop and `x11` if someone chose the X11 session at the login screen, as on our laptop. In a text console it prints `tty`.
2. `systemctl status display-manager` showed `gdm.service - GNOME Display Manager`, active. The name display-manager is a link to whichever one is chosen.
3. `ps -eo pid,comm | grep -E 'gdm|gnome-shell|Xwayland'` lists gdm and gnome-shell. Xwayland appears only in a Wayland session, and only once a program that needs X has started, so on our X11 session there was none.
4. `sudo apt install lightdm` asks "Default display manager" and offers gdm3 and lightdm. Choose lightdm with the arrow keys and Enter. `sudo dpkg-reconfigure gdm3` asks the same question again if you change your mind.
5. The LightDM screen looks plainer than GDM's. The session menu, a small symbol beside the name or in a corner, lets you pick GNOME or Ubuntu before you type the password.
