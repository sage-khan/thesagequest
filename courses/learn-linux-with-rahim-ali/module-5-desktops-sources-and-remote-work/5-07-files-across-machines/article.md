# Copy, Sync, Mount, Repeat

*An article to go with lesson 5.7 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

With a key in place, another machine is one command away. Rahim used that straight away, to move files, and then he set the class an assignment that tied the last few lessons together. Mount a far folder over SSH, zip it with the time in its name, let go of it, and let cron do the whole thing again every minute. We rebuilt that assignment on our lab machine, with a throwaway second account reached by keys only standing in for the second computer.

## One Copy, Now

```
scp trainee@127.0.0.1:notes.txt .
ls -l notes.txt
```

scp names the far side first, as `user@machine:path`, and then where the copy should go here. The file arrived. Next we copied a whole folder the same way and got a refusal, "not a regular file." A folder needs one more letter.

```
scp -r trainee@127.0.0.1:project .
```

The manual says it in four words, `-r` will "recursively copy entire directories" (OpenSSH, scp(1)) [1]. Mind the case. Capital `-R` does something else entirely. "Copies between two remote hosts are performed by connecting to the origin host and executing scp there" [1].

One change happened under the hood since his class. OpenSSH 9.0 "switches scp(1) from using the legacy scp/rcp protocol to using the SFTP protocol by default" (OpenSSH, Release notes 9.0) [2]. The command looks the same. The old protocol let the remote shell expand file names, and the release notes warn that shell characters in a name "could be interpreted as shell commands on the remote side" [2]. SFTP does not hand names to a shell.

## Only What Changed

For copies you make again and again, there is rsync. Its manual sums up why. It is "famous for its delta-transfer algorithm, which reduces the amount of data sent over the network by sending only the differences between the source files and the existing files in the destination" (rsync, rsync(1)) [3].

```
rsync -av trainee@127.0.0.1:project/ ./project-copy/
rsync -av trainee@127.0.0.1:project/ ./project-copy/
```

Watch the slash after project. "You can think of a trailing / on a source as meaning "copy the contents of this directory"" [3]. Without it you get a project folder inside project-copy. The first run sent every file. We then added one file on the other side and ran the same line again, and only the new file travelled. That is why rsync is the usual tool for backups.

## Never FTP

In class he also mounted a folder over FTP, then told everyone never to use it, even at home. He was right. FTP's own standard describes the PASS command as carrying "a Telnet string specifying the user's password" (Postel and Reynolds 1985, RFC 959) [4]. That string travels in clear, and anyone listening on the network reads it. His class command also put the password on the command line, and we left that part out of the film.

## A Far Folder, Here

These are the three tools we keep.

| Command | Best for |
|---|---|
| scp | one copy, now |
| rsync | copying again and again, only what changed |
| sshfs | working on far files as if they were here |

sshfs mounts a far folder "using SSH (more precisely, the SFTP subsystem)" (SSHFS, sshfs(1)) [5], so it needs nothing new on the server.

```
sudo apt install sshfs
mkdir -p ~/far
sshfs trainee@127.0.0.1:project ~/far
findmnt ~/far
fusermount3 -u ~/far
```

findmnt shows the mount with its type, fuse.sshfs. When you are done, `fusermount3 -u` lets go of it, which is the way sshfs's own manual gives for Linux [5]. A plain umount by the user answered "target is busy" on our lab machine, so stay with fusermount3.

## The Backup Script

Then came his assignment. Here is our version.

```
#!/bin/bash
# Mount the far folder, zip it with the time in the name, let go.
cd "$HOME"; mkdir -p remote backups
sshfs -o IdentityFile=~/.ssh/backup_key trainee@localhost:project remote
zip -rq "backups/project-$(date +%Y-%m-%d-%H-%M-%S).zip" remote
fusermount3 -u remote
```

Three details carry the weight. First, the script uses a key of its own with no passphrase, because cron runs it with nobody there to type one and no agent to ask. Second, the time in the name is written in capitals, `%H-%M-%S`. Lesson 5.4 showed what the lower-case letters of his notes gave instead. Third, the mount is released at the end, so the next run starts clean. `zip -r` will "travel the directory structure recursively" (Info-ZIP, zip(1)) [6].

We ran it once by hand, listed the zip with `unzip -l` and found everything from the far folder. Then we gave it to cron, every minute for practice.

```
echo "* * * * * $HOME/bin/backup.sh" | crontab -
```

A minute later there was a second zip, and cron had made it on its own. Once it works, change the line to once an hour or once a night.

A key without a passphrase deserves a short leash. On the far side, sshd lets you add options in front of a key in authorized_keys. `restrict` will "disable port, agent and X11 forwarding, as well as disabling PTY allocation" (OpenSSH, sshd(8)) [7], and `from="pattern-list"` accepts the key only from the listed hosts [7]. A key that can only be used from the backup machine, with no shell tricks, is worth much less to a thief.

## Proving the Copy

For evidence, arriving is not enough. You have to show that nothing changed on the way.

```
scp backups/project-*.zip trainee@127.0.0.1:
sha256sum backups/project-*.zip
ssh trainee@127.0.0.1 'sha256sum project-*.zip'
```

Run the same hash where the file came from and where it arrived. Matching values give strong proof that the copy is bit for bit the same, and `sha256sum -c` checks a whole list of files against values saved earlier (GNU coreutils, sha256sum(1)) [8]. Write the values into your notes before you hand the copy on.

## Exercises

Allow thirty minutes, with a second machine or account.

1. Copy one file and one folder from the second machine with scp.
2. Copy the folder with rsync, change one file there, and run rsync again.
3. Mount the folder with sshfs, then let go with `fusermount3 -u`.
4. Write the backup script, run it by hand, then from cron.
5. Compare the sha256sum of one backup on both machines.
6. Change the cron line to once an hour when it works.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You copy a folder with scp and get "not a regular file". What is missing?
   <details><summary>Answer</summary>-r, small r. Capital -R copies between two remote hosts.</details>
2. You run the same rsync twice. What travels the second time?
   <details><summary>Answer</summary>Only what changed.</details>
3. Why does the backup key have no passphrase, and what makes that safer?
   <details><summary>Answer</summary>cron has nobody to type it. Options such as restrict and from= in authorized_keys limit what the key can do.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. One command to copy, one to sync, one to mount, and cron to repeat it. In the next lesson we look at what the machine mounts on its own, every time it starts.

## References

1. OpenSSH, "scp(1): OpenSSH secure file copy," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/scp.1.html. Accessed 21 December 2026.
2. OpenSSH, "Release notes, OpenSSH 9.0," https://www.openssh.com/txt/release-9.0. Accessed 21 December 2026.
3. rsync, "rsync(1): a fast, versatile, remote (and local) file-copying tool," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/rsync.1.html. Accessed 21 December 2026.
4. Postel and Reynolds 1985, "File Transfer Protocol (FTP)," RFC 959, IETF, https://www.rfc-editor.org/rfc/rfc959.txt. Accessed 21 December 2026.
5. SSHFS, "sshfs(1): filesystem client based on SSH," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/sshfs.1.html. Accessed 21 December 2026.
6. Info-ZIP, "zip(1): package and compress (archive) files," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/zip.1.html. Accessed 21 December 2026.
7. OpenSSH, "sshd(8): OpenSSH daemon," section Authorized_keys file format, manual page as installed with Ubuntu 24.04 (openssh-server 9.6p1). Accessed 28 December 2026.
8. GNU coreutils, "sha256sum(1): compute and check SHA256 message digest," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/sha256sum.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
