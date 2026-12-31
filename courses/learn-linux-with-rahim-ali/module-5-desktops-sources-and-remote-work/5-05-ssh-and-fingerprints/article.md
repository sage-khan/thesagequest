# Trust the Fingerprint, Not the Address

*An article to go with lesson 5.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

A server without a desktop is reached over the network, and this lesson is about how. Rahim began with the oldest way and why not to use it, then spent most of the class on one small question that SSH asks you the first time you connect. Most people type yes without reading it. By the end of this lesson you will know what it is asking, and when the honest answer is no.

## Why Not Telnet

Telnet sends everything in plain text, the password included. Anyone on the path between you and the server can read it. Rahim's advice was short. Do not turn it on.

The way to use is SSH, the secure shell. The whole session is encrypted, and the ssh manual makes the point about passwords directly. "The password is sent to the remote host for checking; however, since all communications are encrypted, the password cannot be seen by someone listening on the network" (OpenSSH, ssh(1)) [1]. An SSH session is a live TCP connection. By default the server does not drop an idle one, since ClientAliveInterval defaults to 0 (OpenSSH, sshd_config(5)) [2], so a session left open over lunch is still there when you come back.

## Two Halves

```
which ssh sshd
sudo apt install openssh-server
systemctl status ssh.socket ssh.service
ss -tln | grep ':22'
```

On our lab machine, Ubuntu 26.04.1, the client was there and the server was not, which is normal for a desktop. His lecture installs it with apt. Since Ubuntu 22.10 the server is started through a socket unit, which "means that sshd will not be started until an incoming connection request is received" (Ubuntu Discourse, sshd socket-based activation) [3]. `ss` shows the listening port, and it is the tool to reach for where older guides say netstat. Its manual says it shows "information similar to netstat" and more TCP detail besides (iproute2, ss(8)) [4].

```
ls -l /etc/ssh/ssh_host_*
```

The server also has keys of its own, its host keys, made when the package was installed. They are the subject of the rest of this lesson.

## The First Question

The first time you connect, you see this, here with the machine talking to itself.

```
ssh student@127.0.0.1
The authenticity of host '127.0.0.1 (127.0.0.1)' can't be established.
ED25519 key fingerprint is SHA256:...
Are you sure you want to continue connecting (yes/no/[fingerprint])?
```

SSH cannot know this machine yet. It shows the fingerprint of the server's host key and asks whether to trust it. The careful answer is to compare that fingerprint with one you got another way, from the server's console or from its administrator. Once you type yes, ssh "automatically maintains and checks a database containing identification for all hosts it has ever been used with," stored in `~/.ssh/known_hosts` [1].

Rahim opened that file in class. Each line holds the host's name, the key type and the public key itself. On Ubuntu the name is hashed, because Ubuntu's `/etc/ssh/ssh_config` sets HashKnownHosts to yes, while the manual gives "no" as the plain default [5]. A thief who copies the file then gets keys, and no list of the servers you use.

```
ssh-keygen -F 127.0.0.1 -l
```

`ssh-keygen -F` finds the entry for a host, and `-l` prints its fingerprint. On our machine it was the same fingerprint we had accepted.

## What a Fingerprint Comes From

He said the fingerprint comes from the hardware and the system. To be precise, it comes from one thing, the host key. The fingerprint is a hash of the public host key (OpenSSH, ssh-keygen(1)) [6]. Add memory or swap a disk and it stays the same. Reinstall the system, or make the host keys again, and it changes. That is why a rebuilt server greets every client with a warning.

## One Way, Fixed Length

A fingerprint is a hash, which Rahim called a one-way function. Any input gives an output of fixed length, and the input cannot be worked back from it.

| Hash | Bits | Today |
|---|---|---|
| MD5 | 128 | fine for spotting accidents, not forgery |
| SHA-1 | 160 | being phased out by 2030 |
| SHA-256 | 256 | the usual choice |
| SHA-512 | 512 | longer still |

RFC 6151 says of MD5 that "it is not prudent to use MD5 when collision resistance is required" (Turner and Chen 2011) [7]. NIST announced in 2022 that "SHA-1 should be phased out by Dec. 31, 2030" (NIST, NIST Retires SHA-1) [8].

```
date > now.txt; md5sum now.txt; sha256sum now.txt
sleep 1; date > now.txt; sha256sum now.txt
```

He showed it with a file that holds the time. One second later the file differs by one character, and the hash is completely different.

## When the Key Changes

Then he warned about the message every SSH user meets sooner or later. We made the host keys of our lab machine again and connected.

```
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@    WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!     @
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
```

SSH refuses. The manual says that if a host's identification changes, "ssh warns about this and disables password authentication to prevent server spoofing or man-in-the-middle attacks" [1]. It may be an attack, or a key that really changed. The message cannot tell which, and neither can you without a second check.

So reach the server another way, on its console or through its administrator, and read the new fingerprint there.

```
ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
ssh-keygen -R 127.0.0.1
```

The first line runs on the server. Only when its answer matches the new fingerprint SSH offers do you remove the old entry with the second line, which "removes all keys belonging to the specified hostname" from known_hosts [6] and keeps a copy as `known_hosts.old`. Then connect again and say yes.

## Locking It Down

His lecture ended with two settings in `/etc/ssh/sshd_config`.

| In sshd_config | What it does |
|---|---|
| `PasswordAuthentication no` | keys only, once your key works |
| `PermitRootLogin no` | no root at all |
| `sudo systemctl restart ssh` | reads the file again |

Note the first one. Uncommenting the line is not enough. It must say no. The manual gives the default of PermitRootLogin as prohibit-password [2], so root is already refused a password, and no closes the door to root's keys as well.

There is one trap the film does not show. On Ubuntu the main file begins with `Include /etc/ssh/sshd_config.d/*.conf`, and the manual on Ubuntu explains that these files "are included at the start of the configuration file, so options set there will override those in /etc/ssh/sshd_config" (OpenSSH, sshd_config(5), Ubuntu 24.04) [9]. Since "the first obtained value will be used" [9], a drop-in file that says yes beats your no. Ask the server what it actually uses.

```
sudo sshd -T | grep -iE 'passwordauthentication|permitrootlogin'
ls /etc/ssh/sshd_config.d/
```

`sshd -T` checks the configuration and prints the effective values (OpenSSH, sshd(8)) [10].

## Who Came In

The server writes down every login, who, from where and when. In an investigation those lines show how someone came in and from which machine they moved on.

```
journalctl -u ssh --since today | grep Accepted
```

We logged in once to our own machine with a password. The journal had the line, with the time, the user student and the address 127.0.0.1.

Older guides use `last` for this, and Ubuntu today does not install it. The commands left util-linux in Ubuntu 24.10 (Launchpad, bug 2084854) [11]. They now come with wtmpdb, which "is year 2038-safe and uses sqlite3 to store the information" in `/var/log/wtmp.db` (wtmpdb, manual page, Ubuntu 26.04) [12]. The journal has the logins either way.

## Exercises

Allow thirty minutes, with two virtual machines or a virtual machine and your own.

1. Install openssh-server in a virtual machine.
2. Read its fingerprint on its console with `ssh-keygen -lf`.
3. Log in from the other machine and compare the fingerprint before you type yes.
4. Look at `~/.ssh/known_hosts`, then find your login on the server with journalctl and grep Accepted.
5. Hash a file with sha256sum, change one letter, and hash it again.
6. Run `sudo sshd -T` and find the value of PasswordAuthentication.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. SSH warns that the host key has changed. What do you do first?
   <details><summary>Answer</summary>Check the fingerprint on the server by another way. Remove the old entry only once you know why it changed.</details>
2. What does a host's fingerprint come from?
   <details><summary>Answer</summary>Its host key. New hardware keeps it, new host keys change it.</details>
3. You set PasswordAuthentication no, and passwords still work. Where do you look?
   <details><summary>Answer</summary>In /etc/ssh/sshd_config.d. A file there is read first and wins. sshd -T shows the value in force.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Trust a machine by its fingerprint, not by its address. In the next lesson we log in with keys instead of passwords, and make the passwords we still need strong.

## References

1. OpenSSH, "ssh(1): OpenSSH remote login client," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/ssh.1.html. Accessed 21 December 2026.
2. OpenSSH, "sshd_config(5): OpenSSH daemon configuration file," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/sshd_config.5.html. Accessed 21 December 2026.
3. Ubuntu Discourse, "sshd now uses socket-based activation (Ubuntu 22.10 and later)," https://discourse.ubuntu.com/t/sshd-now-uses-socket-based-activation-ubuntu-22-10-and-later/30189. Accessed 21 December 2026.
4. iproute2, "ss(8): another utility to investigate sockets," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/ss.8.html. Accessed 22 December 2026.
5. OpenSSH, "ssh_config(5): OpenSSH client configuration file," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man5/ssh_config.5.html. Accessed 21 December 2026.
6. OpenSSH, "ssh-keygen(1): OpenSSH authentication key utility," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/ssh-keygen.1.html. Accessed 21 December 2026.
7. Turner and Chen 2011, "Updated Security Considerations for the MD5 Message-Digest and the HMAC-MD5 Algorithms," RFC 6151, IETF, https://www.rfc-editor.org/rfc/rfc6151.txt. Accessed 21 December 2026.
8. NIST, December 2022, "NIST Retires SHA-1 Cryptographic Algorithm," https://www.nist.gov/news-events/news/2022/12/nist-retires-sha-1-cryptographic-algorithm. Accessed 21 December 2026.
9. OpenSSH, "sshd_config(5): OpenSSH daemon configuration file," manual page as installed with Ubuntu 24.04 (openssh-server 9.6p1), Description. Accessed 28 December 2026.
10. OpenSSH, "sshd(8): OpenSSH daemon," manual page as installed with Ubuntu 24.04 (openssh-server 9.6p1), option -T. Accessed 28 December 2026.
11. Launchpad, "Bug 2084854: last and lastb missing in 24.10," https://bugs.launchpad.net/bugs/2084854. Accessed 21 December 2026.
12. wtmpdb, "wtmpdb: display login, logout and reboot information," Linux manual page served as last(1), Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/last.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
