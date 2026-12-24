# 7.4 A web server with Apache

*One package, one folder, one site, and the rights that keep it yours*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The warning

Every machine in this course has been a server of some kind. Now it serves web pages.

In class, Rahim stopped on one point that few people talk about.

## Installing Apache

On Ubuntu, Apache is one package. Installing it also starts it.

![Installed, started and enabled. Listening on port 80.](images/web-01-status.png)

*Installed, started and enabled. Listening on port 80.*

And it already listens for visitors. Ask it for a page, and it answers.

![The server answers, and says what it is.](images/web-02-head.png)

*The server answers, and says what it is.*

The page comes from a folder.

![Owned by root, readable by all.](images/web-03-root.png)

*Owned by root, readable by all.*

That folder has a name.

Apache keeps its settings, sites and logs in a few fixed places.

**Where Apache keeps things on Ubuntu**

| Place | What is there |
|---|---|
| /etc/apache2/apache2.conf | the main settings |
| /etc/apache2/sites-available/ | one file per site |
| /etc/apache2/sites-enabled/ | links to the sites that are on |
| /var/www/ | the files of the sites |
| /var/log/apache2/ | access and error logs |

## A site of our own

The print shop gets its own site, with its own folder and its own log.

![A name and the folder for it. Its own access log.](images/web-04-conf.png)

*A name and the folder for it. Its own access log.*

The log line matters later. Switch the site on.

![The site is switched on. Settings checked, and Apache reloaded.](images/web-05-enable.png)

*The site is switched on. Settings checked, and Apache reloaded.*

The settings pass the check, and Apache reloads. What did switching it on actually do?

![Enabling a site only made a link.](images/web-06-links.png)

*Enabling a site only made a link.*

Ask for the print shop by name.

![The print shop's page.](images/web-07-site.png)

*The print shop's page.*

Now ask for a folder that has no index page.

![No index page, so Apache lists the folder.](images/web-08-index.png)

*No index page, so Apache lists the folder.*

That is easy to miss.

One line in the settings of the site stops it.

![Listing turned off. 403, the list is refused.](images/web-09-noindex.png)

*Listing turned off. 403, the list is refused.*

And the answer is now a refusal.

## Rights in the web root

Back to Rahim's warning, with the numbers.

**Rights in a web root**

| What | Rights |
|---|---|
| folders | 755, owned by root |
| files | 644, owned by root |
| anything | never 777 |
| an upload folder | the only place www-data may write, with no scripts run there |

Here is the page as it should be.

![644 and owned by root. The web server cannot change it.](images/web-10-perms.png)

*644 and owned by root. The web server cannot change it.*

The web server tries to write to it, and fails. Give the same file 777, and the write goes through.

![With 777 it can, and so can any program it runs.](images/web-11-777.png)

*With 777 it can, and so can any program it runs.*

For an attacker, that open door has a name.

## Looking for what changed

A web root should change only when someone deploys, so changes stand out.

![Files anyone can write to. Files changed since the site was set up.](images/web-12-find.png)

*Files anyone can write to. Files changed since the site was set up.*

And so do files changed after the site was set up. Every request also leaves a line in the site's log.

![Address, time, request, status, size, browser. Refused with 400, and still written down.](images/web-13-log.png)

*Address, time, request, status, size, browser. Refused with 400, and still written down.*

One request was refused, and the log kept it anyway. Search it for a request that tries to climb out of the folder.

![Someone tried to climb out of the web root.](images/web-14-grep.png)

*Someone tried to climb out of the web root.*

That is why the log matters.

When we were done, we removed everything.

![Apache, the site and its logs gone, sudo locked.](images/web-15-clean.png)

*Apache, the site and its logs gone, sudo locked.*

## Your turn

Now in a virtual machine of your own.

A short check. Which rights suit a page in the web root?

Six four four. The owner writes, everyone else reads. What does a two en site do?

It makes a link in sites enabled. A reload makes it live. Serve from a folder only root can change, and keep the log. Next, servers in the browser and in the cloud.

## Your turn

1. Install apache2 and fetch the default page with curl.
2. Add a site with its own folder, enable it and read the link it made.
3. Remove the index page and see the folder listed, then turn listing off.
4. Find files in /var/www that anyone can write to, and read the access log.

## Check yourself

1. Which rights suit a page in the web root?

   - 777
   - 755
   - 644
   - 600

   <details><summary>Answer</summary>644. 644: the owner writes, everyone reads, nobody runs it.</details>

2. What does a2ensite do?

   - installs a site
   - makes a link in sites-enabled
   - restarts Apache
   - opens port 80

   <details><summary>Answer</summary>makes a link in sites-enabled. It links the site's file into sites-enabled. A reload makes it live.</details>

## Sources

- Apache HTTP Server 2.4 documentation: virtual hosts, log files, security tips, core Options
- Ubuntu Server documentation: install and configure Apache2
- a2ensite manual page, Ubuntu 26.04
- MITRE ATT&CK T1505.003, Web Shell
