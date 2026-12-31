# Never 777

*An article to go with lesson 7.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Every machine in this course has been a server of some kind. Now ours serves web pages. In class Rahim stopped on a point few people talk about when they set up their first site. The folder a web server reads from is read by the whole world, so never give it 777, or anyone can write to your site. This lesson builds a site for the print shop of our running case on the lab machine, Ubuntu 26.04.1, and then tests his warning with the numbers.

## One Package

```
sudo apt install apache2
systemctl status apache2 --no-pager | head -4
ss -tln | grep ':80 '
curl -sI http://localhost | head -4
```

On Ubuntu, Apache is one package, and installing it also starts and enables it. It listened on port 80 at once, and a request for the default page came back with 200 OK and the header `Server: Apache/2.4.66 (Ubuntu)`. The server answers, and says what it is.

The page comes from a folder, the document root. Ubuntu's guide says its "default value is /var/www/html, as specified in /etc/apache2/sites-available/000-default.conf" (Ubuntu Server documentation, Configure Apache2 settings) [1]. On our machine the folder and the page were owned by root, 755 and 644, readable by all. Every file in that folder can be fetched by anyone who reaches the server.

| Place | What is there |
|---|---|
| `/etc/apache2/apache2.conf` | the main settings |
| `/etc/apache2/sites-available/` | one file per site |
| `/etc/apache2/sites-enabled/` | links to the sites that are on |
| `/var/www/` | the files of the sites |
| `/var/log/apache2/` | access and error logs |

## A Site of Our Own

```
<VirtualHost *:80>
    ServerName printshop.example
    DocumentRoot /var/www/printshop
    CustomLog ${APACHE_LOG_DIR}/printshop-access.log combined
</VirtualHost>
```

A name, a folder, and a log of its own. printshop.example uses a name reserved for examples, and we asked for it with curl and a Host header, so no name service was needed.

```
sudo a2ensite printshop
sudo apache2ctl configtest
sudo systemctl reload apache2
ls -l /etc/apache2/sites-enabled/
curl -s -H 'Host: printshop.example' http://localhost/
```

The settings passed the check with Syntax OK, Apache reloaded, and the print shop's page came back. What did switching the site on actually do? The manual says a2ensite enables a site "by creating symlinks within /etc/apache2/sites-enabled" (Debian, a2ensite(8)) [2]. That is all. The listing showed printshop.conf as a link to ../sites-available/printshop.conf, and the reload made it live.

## A Folder Shows Its Files

Next we asked for a folder that had no index page, /files/. Apache answered with a page titled "Index of /files" and a link to prices.txt. Apache's core documentation explains that with Options Indexes, "if a URL which maps to a directory is requested and there is no DirectoryIndex (e.g., index.html) in that directory, then mod_autoindex will return a formatted listing of the directory" (Apache HTTP Server, core) [3]. Easy to miss, and a gift to anyone looking for backups left lying about.

```
<Directory /var/www/printshop>
    Options -Indexes
</Directory>
```

Three lines in the site's file, a reload, and the same request got 403.

## Rights in the Web Root

His own number in class was 755, which is right for folders. Files want less, since a page has no reason to be executable. The full set looks like this.

| What | Rights |
|---|---|
| folders | 755, owned by root |
| files | 644, owned by root |
| anything | never 777 |
| an upload folder | the only place www-data may write, with no scripts run there |

We tested it. With the page at 644 and owned by root, `sudo -u www-data sh -c 'echo hacked >> /var/www/printshop/index.html'` failed with "Permission denied." The web server could not change its own site. Then we gave the same file 777 and ran the same line. The write went through, and the next request showed the word hacked under the shop's name. Whatever runs as www-data could do the same, and that includes the scripts Apache runs for the site.

For an attacker that open door has a name. MITRE ATT&CK describes a web shell as "a Web script that is placed on an openly accessible Web server to allow an adversary to access the Web server as a gateway into a network" (MITRE ATT&CK, T1505.003 Web Shell) [4]. A writable web root is how one gets planted. Apache's own security tips go further than the web root. For anything root runs, "not only must the files themselves be writable only by root, but so must the directories, and parents of all directories" (Apache HTTP Server, Security Tips) [5].

## What Changed, and Who Asked

A web root should change only when someone deploys, so a change stands out.

```
sudo find /var/www -type f -perm -o+w
sudo find /var/www -type f -newer /etc/apache2/sites-available/printshop.conf
```

The first finds files anyone may write to. The second finds files changed after the site was set up. Both named our index.html, which is exactly what we had done to it.

Every request also leaves a line in the site's log. The combined format holds the address, the time, the request, the status, the size, the referrer and the browser, as Apache's log documentation lays out field by field (Apache HTTP Server, Log Files) [6].

```
sudo tail -n 4 /var/log/apache2/printshop-access.log
sudo grep -F '../' /var/log/apache2/printshop-access.log
```

One of our requests tried to climb out of the web root with /../../etc/passwd. Apache refused it with 400, and the log kept the line anyway. That is why the log matters. It records the failures too, which are often the first sign that someone is probing. The same security tips advise watching it, since log files "help you understand what attacks are being attempted" [5]. Logs and their folder must be writable by root alone. Otherwise, the tips warn, someone "may be able to overwrite the log itself with bogus data" [5].

When we were done, we removed Apache, the site and its logs, and locked sudo.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Install apache2 and fetch the default page with curl.
2. Add a site with its own folder, enable it, and read the link it made.
3. Remove the index page and see the folder listed, then turn listing off.
4. Find files in /var/www that anyone can write to, and read the access log.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which rights suit a page in the web root?
   <details><summary>Answer</summary>644, owned by root. The owner writes, everyone reads, nobody runs it.</details>
2. What does a2ensite do?
   <details><summary>Answer</summary>It links the site's file into sites-enabled. A reload makes it live.</details>
3. A request in the log asks for /../../etc/passwd and got 400. Why keep looking?
   <details><summary>Answer</summary>Someone tried to climb out of the web root. One refusal is a probe, and the next request may be a different trick.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. He said never 777, and one echo proved him right. Serve from a folder only root can change, and keep the log. In the next lesson we look at servers you run from a browser, and servers that live in the cloud.

## References

1. Ubuntu Server documentation, "How to configure Apache2 settings," https://ubuntu.com/server/docs/how-to/web-services/configure-apache2-settings/. Accessed 22 December 2026.
2. Debian, "a2ensite(8): enable or disable an apache2 site / virtual host," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/a2ensite.8.html. Accessed 22 December 2026.
3. Apache HTTP Server, "Apache Core Features: Options Directive," Apache HTTP Server Version 2.4 documentation, https://httpd.apache.org/docs/2.4/mod/core.html#options. Accessed 22 December 2026.
4. MITRE ATT&CK, "Server Software Component: Web Shell, Sub-technique T1505.003," https://attack.mitre.org/techniques/T1505/003/. Accessed 22 December 2026.
5. Apache HTTP Server, "Security Tips," Apache HTTP Server Version 2.4 documentation, https://httpd.apache.org/docs/2.4/misc/security_tips.html. Accessed 22 December 2026.
6. Apache HTTP Server, "Log Files," Apache HTTP Server Version 2.4 documentation, https://httpd.apache.org/docs/2.4/logs.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
