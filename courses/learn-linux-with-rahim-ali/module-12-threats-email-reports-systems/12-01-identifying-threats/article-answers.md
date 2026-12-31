# 12.1 Identifying threats, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop, in a practice home folder, with a harmless script whose only line calls a documentation address that never answers.

1. ```
   mkdir -p ~/Downloads ~/.config/autostart ~/ioc-lab
   printf '#!/bin/bash\ncurl -s http://203.0.113.77/beacon >/dev/null\n' > ~/Downloads/invoice.pdf.sh
   chmod +x ~/Downloads/invoice.pdf.sh
   printf '[Desktop Entry]\nType=Application\nName=Updater\nExec=%s\n' "$HOME/Downloads/invoice.pdf.sh" > ~/.config/autostart/updater.desktop
   ```

   and a crontab line such as `*/10 * * * * curl -s http://203.0.113.77/beacon`, added with `crontab -e`.
2. `sha256sum ~/Downloads/invoice.pdf.sh | cut -d' ' -f1 > ~/ioc-lab/hashes.txt`, `echo 203.0.113.77 > ~/ioc-lab/addresses.txt` and `echo invoice.pdf.sh > ~/ioc-lab/names.txt`.
3. The lesson's three sweeps each found the script, the hash sweep by its fingerprint, the `grep -rIl -Ff` sweep by the address inside it, and `find -name` by its name. `crontab -l | grep -Ff ~/ioc-lab/addresses.txt` finds the cron line, which the file sweeps of the home folder cannot see, since crontabs live in `/var/spool/cron`.
4. After `echo '# one more line' >> ~/Downloads/invoice.pdf.sh`, the hash sweep counted 0. One added line made the hash useless, while the address and the name still matched. Hashes sit at the bottom of the pyramid of pain because they are the cheapest thing for an attacker to change.
5. `grep -H '^Exec' ~/.config/autostart/*.desktop` printed the autostart file and the script's path behind `Exec=`, which finds the script by what starts it, whatever it is called. Then remove all three, `rm ~/Downloads/invoice.pdf.sh ~/.config/autostart/updater.desktop` and the line in `crontab -e`, and run the sweeps once more to see them come back empty.
