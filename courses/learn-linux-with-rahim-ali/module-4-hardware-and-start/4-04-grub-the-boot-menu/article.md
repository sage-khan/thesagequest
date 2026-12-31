# The Menu Most People Never See

*An article to go with lesson 4.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

In the last lesson GRUB was one step of the start. Rahim gave it a class of its own, and with reason. When a kernel update breaks a machine, the GRUB menu is where you choose the old kernel. When someone wants into a machine they can touch, it is also where they begin.

## Press Esc

On a default Ubuntu desktop you never see the menu. The settings hide it and wait zero seconds.

```
grep -v '^#' /etc/default/grub | grep .
```

On our lab machine that showed `GRUB_DEFAULT=0`, `GRUB_TIMEOUT_STYLE=hidden` and `GRUB_TIMEOUT=0`. The GRUB manual explains what hidden means. GRUB waits for the timeout before it shows anything, and "if ESC or F4 are pressed, or SHIFT is held down during that time, it will display the menu and wait for input" (GNU GRUB manual, Simple configuration) [1]. On our lab machine, which starts with UEFI, Esc during the start brought it up.

## One File Then, a Generated File Now

He began with the history. GRUB Legacy kept one file that you edited by hand. GRUB 2 writes its file for you. The manual calls GRUB 2 "a rewrite of GRUB", and notes that "the configuration file has a new name (grub.cfg rather than menu.lst or grub.conf)" [1]. When people say GRUB today, they mean GRUB 2, and our lab machine runs version 2.14.

```
ls -l /boot/grub/grub.cfg
ls /etc/grub.d/
sudo head -12 /boot/grub/grub.cfg
```

On Ubuntu 26.04 `grub.cfg` is readable by root only, `-rw-------`, which is why the class needed `sudo cat`. The folder `/etc/grub.d` holds the scripts that write it, numbered in the order they run. The first lines of the file tell you not to edit it, and say it was generated from those templates and from one settings file, `/etc/default/grub`.

## Read It Part by Part

Every part of `grub.cfg` starts with a line naming the script that wrote it, so the file maps back onto the folder.

```
sudo grep BEGIN /boot/grub/grub.cfg
```

`00_header` writes the header and `05_debian_theme` the colours. `10_linux` writes the entries for Ubuntu, the part that matters most. Near the end come `40_custom` and `41_custom`, the room set aside for entries of your own.

Rahim said the file is written exactly like Bash. It is close, though not quite. The manual says `grub.cfg` "is written in GRUB's built-in scripting language, which has a syntax quite similar to that of GNU Bash and other Bourne shell derivatives" [1]. The scripts in `/etc/grub.d` really are shell scripts, `40_custom` starts with `#!/bin/sh`. The file they produce is read by GRUB itself, before any Linux is running, so there is no Bash to read it.

## One Entry, Up Close

Each line of the menu comes from a line that starts with `menuentry` or `submenu`.

```
sudo grep -E '^(menuentry|submenu)' /boot/grub/grub.cfg | cut -c1-60
```

Our lab machine has two, `menuentry 'Ubuntu'` and `submenu 'Advanced options for Ubuntu'`. The older kernels and the recovery entries sit inside that submenu.

Press e on an entry in the menu and you see the commands behind it, the ones from the last lesson. One line names the kernel file and the root partition, with `ro`, `quiet` and `splash` further along. The next names the initramfs. The manual says that inside this editor "to boot the edited entry, press Ctrl-x", and that Esc "aborts all the changes made to the configuration entry and returns to the main menu" [1]. Nothing typed there is written back to `grub.cfg` on the disk, so the next start uses the file as it was.

## Settings In, grub.cfg Out

You never edit `grub.cfg`. You change the settings and have the file written again.

| In /etc/default/grub | What it does |
|---|---|
| `GRUB_TIMEOUT_STYLE=menu` | shows the menu |
| `GRUB_TIMEOUT=5` | waits 5 seconds |
| `GRUB_DEFAULT=0` | starts the first entry |
| remove `quiet splash` | shows every start message |
| `sudo update-grub` | writes grub.cfg again |

`quiet splash` sits in `GRUB_CMDLINE_LINUX_DEFAULT`, the options handed to the kernel on every normal start. `update-grub` is a shortcut, and its manual says it "is a stub for running grub-mkconfig -o /boot/grub/grub.cfg" (Ubuntu, update-grub(8)) [2].

The film's table sets `GRUB_DEFAULT=1` and calls it the second entry. On Ubuntu the second entry is the Advanced options submenu, not a kernel. The manual counts entries "counted from zero", and for an entry inside a submenu it asks for the submenu and then the entry, "with each element separated by '>'" [1]. So the third line inside Advanced options would be `GRUB_DEFAULT="1>2"`. The manual also suggests ids, which keep working "even though there may be a variable number of entries before it" [1].

His exercise was a menu entry of your own. It goes below the comment in `40_custom`, and the first two lines of that file must stay, because they copy everything after them into `grub.cfg`. He warned the class twice to do this in a virtual machine. One wrong line, and the machine will not start.

## The Menu as a Door

The e key that helps you repair a machine helps an intruder just as much. The manual says so without softening it. "By default, the boot loader interface is accessible to anyone with physical access to the console: anyone can select and edit any menu entry, and anyone can get direct access to a GRUB shell prompt" [1]. Change the kernel line, and a person at the keyboard can start the machine straight into a root shell.

The manual's answer is a GRUB password. Its `password_pbkdf2` command takes a hashed password, made with the tool `grub-mkpasswd-pbkdf2` [1].

```
grub-mkpasswd-pbkdf2
```

Its manual describes it in four words, "generate hashed password for GRUB" (GRUB, grub-mkpasswd-pbkdf2(1)) [3]. The hash it prints goes into the GRUB settings with a user name. The manual is honest about the trade, too. For most systems an open menu is "reasonable", since anyone at the console has other ways in, and a lock "would only serve to make it difficult to recover broken systems" [1]. A laptop in a kiosk or a server room shared with strangers is a different matter.

## Exercises

Do these in a virtual machine. Allow twenty minutes.

1. Read `/etc/default/grub`.
2. List `/etc/grub.d` and find the script that writes the Linux entries.
3. Set `GRUB_TIMEOUT_STYLE=menu` and `GRUB_TIMEOUT=5`.
4. Run `sudo update-grub` and restart.
5. In the menu, press e, read the entry, and leave with Esc.
6. Open Advanced options and count its entries.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You set `GRUB_TIMEOUT=5` and restarted. No menu. What did you forget?
   <details><summary>Answer</summary>sudo update-grub. GRUB reads grub.cfg, not the settings file, and update-grub writes grub.cfg from the settings.</details>
2. Where does your own menu entry belong?
   <details><summary>Answer</summary>In /etc/grub.d/40_custom. grub.cfg is written again by every update-grub, and 40_custom goes into it each time.</details>
3. On Ubuntu, what does `GRUB_DEFAULT=1` point at?
   <details><summary>Answer</summary>The Advanced options submenu. To pick an entry inside it, give the submenu and the entry separated by a greater-than sign, such as "1>2".</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Change the settings, then run update-grub. In the next lesson we partition a disk.

## References

1. GNU GRUB manual, sections "Simple configuration," "Shell-like scripting," "Editing a menu entry," "default," "Differences from previous versions" and "Authentication and authorisation," manual source docs/grub.texi, https://github.com/rhboot/grub2. Accessed 21 December 2026.
2. Ubuntu, "update-grub(8): stub for grub-mkconfig," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/update-grub.8.html. Accessed 21 December 2026.
3. GRUB, "grub-mkpasswd-pbkdf2(1): generate hashed password for GRUB," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/grub-mkpasswd-pbkdf2.1.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
