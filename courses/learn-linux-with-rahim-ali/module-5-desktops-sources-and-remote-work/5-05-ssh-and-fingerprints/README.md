# 5.5 SSH and fingerprints

*A safe line to another machine, and how to know it is the right one*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why not telnet

To work on a server, we connect to it from our own machine. Rahim began with the oldest way, and why not to use it. The oldest way is Telnet, which sends everything in plain text.

> **telnet sends everything in clear text, passwords too**  
> Anyone on the path can read it. Rahim's advice is not to turn it on.

The way to use is SSH, the secure shell.

> **SSH keeps the whole session encrypted**  
> It is a live TCP connection. An idle session stays open; it ends only when the connection breaks.

## The server

First, the two halves on our machine.

![The client is there on Ubuntu. The server is not, on a desktop.](images/ssh-01-before.png)

*The client is there on Ubuntu. The server is not, on a desktop.*

A desktop has no SSH server. His lecture installs it with apt.

![After apt install openssh-server, the socket and the service are both active.](images/ssh-02-active.png)

*After apt install openssh-server, the socket and the service are both active.*

It listens on its own port.

![It waits on port 22. ss replaces the older netstat.](images/ssh-03-listen.png)

*It waits on port 22. ss replaces the older netstat.*

And it has keys of its own.

![The server's host keys, made at installation.](images/ssh-04-hostkeys.png)

*The server's host keys, made at installation.*

## The first login

The first time you connect, you see this.

![The first time, SSH cannot know this machine. It shows the fingerprint of the host key. And asks whether to trust it.](images/ssh-06-ask.png)

*The first time, SSH cannot know this machine. It shows the fingerprint of the host key. And asks whether to trust it.*

As he explained, SSH shows the machine's fingerprint. You type yes, and it remembers the machine. We are in.

![Logged in. Here the machine talked to itself, on port 22.](images/ssh-07-in.png)

*Logged in. Here the machine talked to itself, on port 22.*

## Where SSH remembers

He then opened this file in the hidden ssh folder.

![A hashed host name, the key type, and the public key itself.](images/ssh-08-known.png)

*A hashed host name, the key type, and the public key itself.*

The command ssh-keygen shows the fingerprints it holds.

![The same fingerprint we accepted.](images/ssh-09-find.png)

*The same fingerprint we accepted.*

He said the fingerprint comes from the hardware and the system. To be precise, it comes from one thing.

> **The fingerprint is a hash of the host key, not of the hardware**  
> More memory or a new disk leaves it alone. A reinstall makes new keys, and a new fingerprint.

## Hashes

A fingerprint is a hash. As he put it, a one-way function.

**Hashes: one way, fixed length**

| Hash | Bits | Today |
|---|---|---|
| MD5 | 128 | fine for spotting accidents, not forgery |
| SHA-1 | 160 | being retired by 2030 |
| SHA-256 | 256 | the usual choice |
| SHA-512 | 512 | longer still |

He showed it with a file that holds the time.

![MD5 of a file that holds the time. And its SHA-256.](images/ssh-14-hash.png)

*MD5 of a file that holds the time. And its SHA-256.*

Here is its SHA-256 hash. Change the file, and the hash changes completely.

![One second later, a different file, a completely different hash.](images/ssh-15-hash2.png)

*One second later, a different file, a completely different hash.*

## When the key changes

Then he warned about this message.

![We made the host keys again. SSH refuses. It may be an attack, or a changed key. And it shows how to remove the old entry.](images/ssh-10-changed.png)

*We made the host keys again. SSH refuses. It may be an attack, or a changed key. And it shows how to remove the old entry.*

It may be a man in the middle. Or a key that really changed. If you know why, remove the old entry. One command does it.

![Old entries gone, a copy kept.](images/ssh-11-remove.png)

*Old entries gone, a copy kept.*

Before trusting the new key, reach the server another way and check the key there.

![On the server itself, reached by another way in, we read the new fingerprint.](images/ssh-13-newfp.png)

*On the server itself, reached by another way in, we read the new fingerprint.*

Then compare.

![It matches. Only now do we say yes.](images/ssh-12-newask.png)

*It matches. Only now do we say yes.*

## Locking it down

His lecture ended with two settings. Note the first one, which must say no.

**Lock the server down**

| In sshd_config | What it does |
|---|---|
| PasswordAuthentication no | keys only, once your key works; check sshd_config.d and sshd -T |
| PermitRootLogin no | no root at all; the default already refuses root passwords |
| sudo systemctl restart ssh | reads the file again |

## Who came in

The server also writes down every login.

> **Every SSH login leaves a line with who, from where, and when**  
> In an investigation, these lines show how someone came in, and from which machine they moved on.

We logged in once to our own machine. The journal shows the login, the user, and where it came from.

![At 00:35, student logged in from 127.0.0.1.](images/thread-05-accepted.png)

*At 00:35, student logged in from 127.0.0.1.*

Older guides use the command last, which Ubuntu today does not install.

![last is not there by default any more.](images/thread-06-last.png)

*last is not there by default any more.*

It moved to a package called wtmpdb, because the old file breaks in twenty thirty-eight.

> **The old login list left Ubuntu in 24.10. wtmpdb brings last back**  
> The old file format breaks in the year 2038. wtmpdb keeps logins in a small database, /var/log/wtmp.db. The journal has them either way.

Trust a machine by its fingerprint, not by its address. Next, SSH keys and good passwords.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Install openssh-server in a virtual machine.
2. Log in to it from another machine and read the fingerprint.
3. Compare it on the server with ssh-keygen -lf.
4. Look at ~/.ssh/known_hosts, and find your login on the server with journalctl and grep Accepted.
5. Hash a file with sha256sum, change one letter, and hash it again.

## Check yourself

1. SSH warns that the host key has changed. What do you do first?

   - remove the entry and log in
   - check the fingerprint on the server by another way
   - switch to telnet
   - reinstall SSH

   <details><summary>Answer</summary>check the fingerprint on the server by another way. Only remove the old entry once you know why the key changed.</details>

2. What does a host's fingerprint come from?

   - its hardware
   - its host key
   - its IP address
   - its password

   <details><summary>Answer</summary>its host key. New hardware keeps it, new host keys change it.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- ssh(1), ssh-keygen(1), sshd_config(5), ssh_config(5)
- Ubuntu Discourse: sshd socket activation
- RFC 6151; NIST, SHA-1 retirement (2022)
- Basics lecture 22

---

Previous: [5.4 Scheduled jobs: cron and timers](../../module-5-desktops-sources-and-remote-work/5-04-scheduled-jobs/) · Next: [5.6 SSH keys and good passwords](../../module-5-desktops-sources-and-remote-work/5-06-ssh-keys-and-passwords/)
