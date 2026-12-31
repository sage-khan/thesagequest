# 7.4 A web server with Apache, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps install a web server, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `sudo apt install apache2`, then `curl -sI http://localhost | head -4` gives `HTTP/1.1 200 OK` with `Server: Apache`. Without `-I`, curl prints the whole "Apache2 Default Page".
2. Write `/etc/apache2/sites-available/printshop.conf` with the VirtualHost from the lesson, make `/var/www/printshop` with an `index.html`, then `sudo a2ensite printshop`, `sudo apache2ctl configtest` (Syntax OK) and `sudo systemctl reload apache2`. `ls -l /etc/apache2/sites-enabled/` shows `printshop.conf -> ../sites-available/printshop.conf`, a link, which is all a2ensite makes.
3. Without `index.html`, `curl -s -H 'Host: printshop.example' http://localhost/` returns a page titled "Index of /", listing every file. After `Options -Indexes` in a `<Directory /var/www/printshop>` block and a reload, the same request gets 403 Forbidden.
4. `sudo find /var/www -type f -perm -o+w` should print nothing; a page anyone may change is a page an attacker may change. `sudo tail -n 4 /var/log/apache2/printshop-access.log` shows each request with the address, the time, the request line, the status and the size, in the combined format.
