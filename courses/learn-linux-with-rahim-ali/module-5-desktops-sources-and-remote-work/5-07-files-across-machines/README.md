# 5.7 Files across machines

*Copy, sync and mount over SSH, then back it all up on a schedule*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Copying with scp

Now we can log in without a password. Rahim used that straight away, to move files. The second machine here is just another account.

> **With the key in place, copying to another machine is one command**  
> No password asked, as in the last lesson. The second machine here is an account called learner.

scp copies a file across. The far side first, then where it should go.

![The far side is user@machine:path. Then where it goes here. The file arrives.](images/files-01-scp.png)

*The far side is user@machine:path. Then where it goes here. The file arrives.*

And it is here. Next we copy an entire folder the same way.

![A folder is not a file.](images/files-02-scpdir.png)

*A folder is not a file.*

A folder needs one more letter.

![-r, small r, copies the folder and all inside it. The whole tree is here.](images/files-03-scpr.png)

*-r, small r, copies the folder and all inside it. The whole tree is here.*

Now it all came across.

## Copying only what changed

For copies you make again and again, there is rsync.

![The slash after project means copy what is inside it. The first time, every file travels.](images/files-04-rsync.png)

*The slash after project means copy what is inside it. The first time, every file travels.*

The first run sends everything. Add one file on the other machine, run the same command again.

![The second time, only the new file.](images/files-05-again.png)

*The second time, only the new file.*

## Mounting a far folder

In class he also mounted a folder over FTP, and then warned us off it.

> **FTP sends your password as plain text**  
> Rahim mounted a folder over FTP in class, then told us never to use it, even at home. Anyone listening on the network reads it.

So these are the three we keep.

**Three ways to move files**

| Command | Best for |
|---|---|
| scp | one copy, now |
| rsync | copying again and again: only what changed |
| sshfs | working on far files as if they were here |

The tool sshfs gives us the same mount over SSH as well.

![The far folder, in a folder of ours. It is mounted over SSH, as type fuse.sshfs.](images/files-07-mount.png)

*The far folder, in a folder of ours. It is mounted over SSH, as type fuse.sshfs.*

You can see what kind of mount it is. When you are done.

![fusermount3 -u lets go of it. Nothing mounted.](images/files-08-umount.png)

*fusermount3 -u lets go of it. Nothing mounted.*

And it is gone.

## The backup script

Then came his assignment. A script that mounts the folder, zips it, and lets go.

![A key of its own, no passphrase, limited by restrict on the far side. The time goes into the name with capitals, %H, %M, %S. Then let go of the mount.](images/files-09-script.png)

*A key of its own, no passphrase, limited by restrict on the far side. The time goes into the name with capitals, %H, %M, %S. Then let go of the mount.*

The date goes into the name. And the mount is released. Run it once by hand.

![One backup, named by the minute and second.](images/files-10-run.png)

*One backup, named by the minute and second.*

Look inside.

![Everything from the far folder.](images/files-11-unzip.png)

*Everything from the far folder.*

Then give it to cron.

![Every minute, for practice.](images/files-12-cron.png)

*Every minute, for practice.*

And a minute later.

![A second zip shows that cron ran it on its own.](images/files-13-cronran.png)

*A second zip shows that cron ran it on its own.*

## Proving the copy

For evidence, arriving is not enough. You have to prove nothing changed on the way.

> **A copy is proven whole only when both ends give the same hash**  
> Run sha256sum on the file where it came from and where it arrived. Matching values mean not one bit changed on the way, which is what evidence needs.

Copy, sync, mount, and let cron repeat it. Next, what is mounted when the machine starts.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Copy one file and one folder from a second machine with scp.
2. Copy the folder with rsync, change one file there, run rsync again.
3. Mount the folder with sshfs, then let go with fusermount3 -u.
4. Write the backup script, run it by hand, then from cron.
5. Change the cron line to once an hour when it works.

## Check yourself

1. You copy a folder with scp and get "not a regular file". What is missing?

   - -R
   - -r
   - sudo
   - a slash

   <details><summary>Answer</summary>-r. -r, small r, copies the folder and all inside it.</details>

2. You run the same rsync twice. What travels the second time?

   - everything again
   - only what changed
   - nothing ever
   - only folders

   <details><summary>Answer</summary>only what changed. That is why rsync is the tool for backups.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- Rahim's case study [Cron and file sharing](../../rahim-ali/case-studies.md#cron-and-file-sharing)

## Sources

- scp(1), rsync(1), sshfs(1), fusermount3(1), zip(1)
- OpenSSH 9.0 release notes
- RFC 959, File Transfer Protocol

---

Previous: [5.6 SSH keys and good passwords](../../module-5-desktops-sources-and-remote-work/5-06-ssh-keys-and-passwords/) · Next: [5.8 What is mounted at start](../../module-5-desktops-sources-and-remote-work/5-08-what-is-mounted-at-start/)
