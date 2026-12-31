# Rahim's case studies

Part of [Learn Linux with Rahim Ali](../README.md).

These are the tasks Rahim Ali set us in his class in Karachi, in his own words. I corrected the typing and the numbering and changed
nothing else, except where his text held an address, a user name or a password of his lab. Those places are marked
*[in your lab, ...]*, and you choose your own. Under each task I name the lessons it needs, checked against what those lessons
actually teach, so take them first. Where his task needed a second computer, the note under it says how to do it on your one
practice machine.

Rahim graded the final exercise out of 40 and passed you at 70 percent. He did not mark the others, but we did every one of them in
class, and they are the best test of whether the lessons stuck.

## The database exercise

*After lessons 7.1 and 7.2. Item 4 also needs the cron of lesson 5.4.*

1. Create a read-only user.
2. Create a new user with admin privileges on the local network.
3. Create a database in your name.
4. Create a table {DateTimeTable_YourInitials} and create an SQL script to run every 1 minute and create the following entry in the
   table:
   1. ID (auto increment, primary key)
   2. Date and time
5. Create a backup server of the database on the instructor's PC *[in your lab, a second server on your own machine, with an
   address, user and password you choose]*.

In class most of us first made the column a `DATE`, and every row then showed the same day with no time, which is why the task says
date and time. Lesson 7.2 uses `DATETIME`, and it keeps the password out of the script, which ours had on the command line. Do the
same.

## Exercise on DBML

*After lesson 7.3.*

1. Understand what DBML is all about.
2. Install VS Code on Kubuntu.
3. Install the DBML extension in VS Code.
4. Create a MariaDB database with at least 2 tables using DBML.
5. Export the database from the DBML into an SQL statement.
6. Run the SQL statement on MariaDB to create the database along with the tables in the database.

Any Ubuntu flavour does for item 2; the lesson uses the desktop of our practice machine. If `dbml2sql` answers that it cannot find
your file, you are in another folder than the `.dbml` file, which is the error half of our class got.

## Cron and file sharing

*After lessons 5.4, 5.6 and 5.7.*

Create a cron program that

1. runs every minute,
2. zips the crondate.txt file on the remote machine,
3. copies the zip file to your local machine,
4. does not overwrite the previously copied file,
5. deletes the remote zip file on the remote machine,
6. does this via sshfs or scp,
7. after completion disconnects from my system.

*[in your lab, the remote machine can be a second user on your own practice machine, reached as that user over SSH at
`localhost`.]* Cron runs with no one at the keyboard, so it cannot type a password. That is why lesson 5.6 comes before this one,
so that you can give the job an SSH key of its own. A date and time in the name of each zip, as in `date +%F-%H%M%S`, keeps one copy from
overwriting the next.

## NYC taxi trips

*After lessons 3.2 to 3.4 and 3.10.*

Rahim gave us a case study on New York taxi trips, in which we read a large CSV line by line in Bash, work out how long each trip
took, then the average speed and the average fare, and then make the script fast. His sheet came from a published book, so the
version here is our own, on the public trip records of the city. It is in [Module 3, exercises](../module-3-software-and-scripts/exercises/nyc-taxi-trips.md).

## Ansible

*After lessons 7.4 and 8.2.*

1. Develop a playbook that installs Apache and MariaDB on a server automatically.
2. Install WordPress on the web server created above.

## Docker

*After lesson 8.1.*

1. Create the Docker environment with the repositories set up.
2. Create a Docker container with the LAMP framework from Docker Hub.
3. Install WordPress from Docker Hub on the same container.
4. It should be accessible over the network internally in the lab.

Item 3 asks for one container, but WordPress and its database are usually run as two containers that Compose starts together, as
lesson 8.1 does. Either way the test is the same, namely that another machine on your network opens the site. On one practice
machine, open it from the host through the address of the virtual machine.

## Nextcloud server

*After lessons 4.1, 7.1, 7.4 and 7.5.*

1. Install a web server that is suitable for Nextcloud.
2. Install and configure Nextcloud on a separate virtual machine that can be accessed over the network.

*[in your lab, Nextcloud needs a database password; choose your own and keep it out of anything you share. These notes write it as
YOUR_PASSWORD.]* Lesson 4.1 makes the separate virtual machine, lessons 7.1 and 7.4 give it a database and a web server, and lesson
7.5 is where Nextcloud comes up.

## Cloud

*After lesson 7.5.*

Create an AWS cloud account. Follow the guide, implement the structure of the AWS architecture and deploy an Ubuntu server on AWS.

An account needs a payment card even for the free tier. Set a billing alarm on the first day, and delete the server when you are
done, because a forgotten server keeps costing money. Any other cloud provider teaches the same steps.

## Final exercise

*The final Linux project, lesson 8.6. It needs most of Modules 5 to 8, and lesson 8.5 for fail2ban.*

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

Lesson 8.6 keeps his idea and his pass mark of 28 out of 40, but builds the server from plain packages instead of a hosting panel,
so you can see every part of it, and adds a backup, a watch on the site and an audit trail. Its three scripts are in the lesson's
`files` folder.
