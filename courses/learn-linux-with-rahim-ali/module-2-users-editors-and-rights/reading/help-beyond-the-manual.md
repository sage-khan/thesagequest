# Help Beyond the Manual

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). Goes with lesson [2.4](../2-04-help-and-kinds-of-commands/).

Lesson 2.4 showed the help that comes with the system, that is `man`, `--help`, `help` for the commands built into bash, and `type` to
find out which kind of command you are dealing with. Rahim also pointed his class to a few places on the web, and they are worth
knowing, as long as you remember that a web page describes a version of a tool, not necessarily the one on your machine.

The manual pages are split into numbered sections, which is why you sometimes see a name written as `passwd(5)`. Section 1 is
for ordinary commands, 5 for file formats, 8 for administration commands, and so on. `man passwd` opens the command, `man 5
passwd` the file `/etc/passwd`. `man -k word` (the same as `apropos word`) searches the short descriptions of all pages, which
helps when you know what you want to do but not the name of the command.

On the web, three sites save time:

- `ss64.com` keeps short reference pages for bash and other shells, one per command, with the options in a table and examples
  at the bottom;
- `explainshell.com` takes a whole command line, such as `tar -xzvf backup.tar.gz -C /tmp`, and shows which part of the
  manual each word comes from;
- `cheat.sh` answers in the terminal itself, `curl cheat.sh/tar`, with the most used forms of a command. The `tldr` program,
  `sudo apt install tldr`, does the same from a local copy of community examples.

Use them to get started and the manual page to check. Options differ between GNU tools on Linux and the BSD tools on macOS, and
between versions, so the page on your own machine is the one that is right for it.

## Sources

- `man-pages(7)` and `man(1)`, for the sections and `man -k`.
- ss64.com, explainshell.com, cheat.sh and the tldr pages project, as visited in December 2026.
