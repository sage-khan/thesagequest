# Rahim's case studies

Part of [Learn Linux with Rahim Ali](../README.md). These are the tasks Rahim Ali set his class in Karachi, in his own words. Typing
mistakes are corrected and nothing else is changed, except where his text held an address, a user name or a password of his lab;
those places are marked *[in your lab: ...]* and you use your own. The lesson named under each task teaches what it needs, and its
notes show how we did it on our practice machine.

## The database exercise

*After lessons 7.1 and 7.2.*

1. Create a read-only user.
2. Create a new user with admin privileges on the local network.
3. Create a database in your name.
4. Create a table {DateTimeTable_YourInitials} and create an SQL script to run every 1 minute and create the following entry in the
   table:
   1. ID (auto increment, primary key)
   2. Date and time
5. Create a backup server of the database on the instructor's PC *[in your lab: a second server on your own machine, with an
   address, user and password you choose]*.

## Exercise on DBML

*After lesson 7.3.*

1. Understand what DBML is all about.
2. Install VS Code on Kubuntu.
3. Install the DBML extension in VS Code.
4. Create a MariaDB database with at least 2 tables using DBML.
5. Export the database from the DBML into an SQL statement.
6. Run the SQL statement on MariaDB to create the database along with the tables in the database.

## Cron and file sharing

*After lessons 5.4 and 5.7.*

Create a cron program that

1. runs every minute,
2. zips the crondate.txt file on the remote machine,
3. copies the zip file to your local machine,
4. does not overwrite the previously copied file,
5. deletes the remote zip file on the remote machine,
6. does this via sshfs or scp,
7. after completion disconnects from my system.

## Ansible

*After lesson 8.2.*

1. Develop a playbook that installs Apache and MariaDB on a server automatically.
2. Install WordPress on the web server created above.

## Docker

*After lesson 8.1.*

1. Create the Docker environment with the repositories set up.
2. Create a Docker container with the LAMP framework from Docker Hub.
3. Install WordPress from Docker Hub on the same container.
4. It should be accessible over the network internally in the lab.

## Nextcloud server

*After lessons 7.4 and 4.1.*

1. Install a web server that is suitable for Nextcloud.
2. Install and configure Nextcloud on a separate virtual machine that can be accessed over the network.

*[in your lab: choose your own database password, written as YOUR_PASSWORD in these notes]*

## Cloud

*After lesson 7.5.*

Create an AWS cloud account. Follow the guide, implement the structure of the AWS architecture and deploy an Ubuntu server on AWS.

## Final exercise

*The final Linux project, lesson 8.6.*

Deployment of a web server with a hosting panel and WordPress in the cloud.

1. You need to provision a VPS with a cloud service provider of your choice.
2. Set up aaPanel.
3. Install the LAMP framework in the panel.
4. Connect a subdomain address to it.
5. Install WordPress via the panel.
6. Set up SSL on the installed WordPress site.
7. Protect the server with fail2ban for SSH and Apache.

Points:

1. If you complete the above tasks manually you will be awarded 25 points.
2. If you automate the installation with Ansible you will be given 10 additional points.
3. If you deploy this on Docker and automate it with Ansible you will receive 15 additional points.

The total for the exercise is 40 points. Remember, passing the class needs 70 percent of the total score.

Lesson 8.6 keeps his idea and his pass mark, but builds the server from plain packages instead of a hosting panel, and adds a backup,
a watch on the site and an audit trail. Its three scripts are in the lesson's `files` folder.
