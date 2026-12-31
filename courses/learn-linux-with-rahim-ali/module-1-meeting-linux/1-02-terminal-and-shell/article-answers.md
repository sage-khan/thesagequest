# 1.2 Terminal and shell, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. `date` prints the date and time with the time zone, `whoami` your user name, and `uptime` the time, how long the machine has run, how many users are logged in and the load average.
2. `locale` lists the language settings, and the first line is `LANG=`, for instance `LANG=en_US.UTF-8`. The part after the dot is the character set, UTF-8 on every current Ubuntu.
3. `history` numbers the commands oldest first, so today's first one is the lowest number you remember typing today. Without time stamps you cannot be sure where today begins; lesson 3.8 adds them.
4. `type cd ls pwd` answers that cd is a shell builtin, ls is aliased to `ls --color=auto` in an interactive Ubuntu terminal (in a plain shell, ls is `/usr/bin/ls`), and pwd is a shell builtin. So `cd` and `pwd` are built in, and `ls` is a separate program.
5. On a fresh Ubuntu the shell says "Command 'ncal' not found, but can be installed with" and names `sudo apt install ncal`. The helper that prints this is Ubuntu's command-not-found package, and lesson 1.3 does what it suggests.
