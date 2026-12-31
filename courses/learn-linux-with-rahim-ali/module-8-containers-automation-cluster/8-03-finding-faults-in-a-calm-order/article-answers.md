# 8.3 Finding faults in a calm order, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps write a service, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. With `WorkingDirectory=/srv/printshop` in the unit and the folder missing, `systemctl status printshop-web` shows failed with `status=200/CHDIR`, and `journalctl -u printshop-web -n 4` says it failed at the step of changing to the working directory, "No such file or directory".
2. After `sudo mkdir /srv/printshop`, start something else on the port, for instance `python3 -m http.server 8000 &`. The service now fails with `OSError: [Errno 98] Address already in use`. `sudo ss -ltnp 'sport = :8000'` names the program and its PID, and `ps -o user,pid,etime,cmd -p` with that PID shows who started it and how long ago.
3. One line per step, each beginning with `date -u +%FT%TZ`, as in the lesson's notes, for the symptom, the first cause found and fixed, the second cause, and the check that the page loads.
4. A fault, if only your own practice service was down and nothing suggests anyone else was involved; low impact. It becomes an incident if, for instance, the program on port 8000 belonged to nobody you know.
