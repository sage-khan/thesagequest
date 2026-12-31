# 5.2 Choosing a server, and other distributions, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 2, 4 and 5 on an Ubuntu 24.04 laptop. Answer 1 needs you at the keyboard, and answer 3 a virtual machine.

1. Ctrl+Alt+F3 shows a black screen with a login prompt, tty3. On the course machine, Ubuntu 26.04.1, Ctrl+Alt+F2 brought the desktop back; on some installs it is F1. Try each until the desktop returns.
2. `grep ID_LIKE /etc/os-release` printed `ID_LIKE=debian`. Ubuntu is built on Debian, so instructions for Debian mostly work here too.
3. `sudo apt install tasksel`, then `tasksel --list-tasks` prints one task per line, a `u` or `i` for not installed or installed, the name and a description, such as a server for web pages or one for mail.
4. `snap list` showed bases such as `bare` and `core18`, Canonical's own tools such as `canonical-livepatch`, and on a desktop usually Firefox and the Snap Store. Each line names the publisher and the channel it follows.
5. `journalctl --list-boots` numbers every start it remembers; 0 is the current one. On ours the list held six, back to 20 November 2026.
