# Keys for Machines, Long Passwords for the Rest

*An article to go with lesson 5.6 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Typing a password for every server gets old fast, and a password typed fifty times a day ends up short and reused. Rahim showed the better way in a class of barely six minutes. A pair of keys logs you in without a password, and the passwords you still need come from a generator and live in a password manager. Both halves of that advice hold up today, with a few updates to the details.

## A Pair of Keys

A key pair is a private key you keep and a public key you give away. The server holds your public key. When you connect, it sends a challenge that only the matching private key can answer, so the private key itself never travels.

```
ssh-keygen
ls -l ~/.ssh/
cat ~/.ssh/id_ed25519.pub
```

His notes made an RSA key, id_rsa. Today the default is different. OpenSSH 9.5 changed it so that "ssh-keygen(1): generate Ed25519 keys by default" (OpenSSH, Release notes 9.5) [1]. On our lab machine, Ubuntu 26.04.1, the files were `id_ed25519` and `id_ed25519.pub`. The private key had mode 600, so only its owner can read it. The public key is a single line with the type, the key and a comment.

As he said, the file without .pub is your private key, and the other one you may share. His most important rule follows from that. When a cloud provider asks for your SSH key, give it the .pub file, never the private one.

## About That Passphrase

ssh-keygen asks for a passphrase, and in class it stayed empty. With one, the private key file is stored encrypted, and a stolen copy is of no use until the thief has guessed the passphrase. The manual is clear about what a good one looks like. "Good passphrases are 10-30 characters long, are not simple sentences or otherwise easily guessable" (OpenSSH, ssh-keygen(1)) [2]. It also warns that "there is no way to recover a lost passphrase" [2].

A passphrase does not mean typing it at every login. ssh-agent is "a program to hold private keys used for public key authentication" (OpenSSH, ssh-agent(1)) [3], and `ssh-add` loads a key into it. "If any file requires a passphrase, ssh-add asks for the passphrase from the user" (OpenSSH, ssh-add(1)) [4], once, and the agent signs for you after that.

```
ssh-keygen -p -f ~/.ssh/id_ed25519
ssh-add ~/.ssh/id_ed25519
ssh-add -l
```

The first line adds or changes the passphrase of a key you already have.

## Copying the Key

Then the whole class sent their key to his machine with `ssh-copy-id`, which by default "adds the keys by appending them to the remote user's ~/.ssh/authorized_keys" (OpenSSH, ssh-copy-id(1)) [5]. We did the same on the lab machine, with a throwaway second account standing in for a second computer.

```
ssh-copy-id trainee@127.0.0.1
ssh trainee@127.0.0.1
```

ssh-copy-id asked for the account's password once and reported one key added. The next login went straight in, with no password asked. On a real network the address would be that of the other machine, such as 192.0.2.10, an address set aside for examples (Arkko et al. 2010, RFC 5737) [6].

## Good Passwords

For the passwords you still need, he was strict. At least 30 characters, random, kept in a password manager, pasted in and never memorised. A terminal tool makes them.

```
sudo apt install pwgen
pwgen -sy 30 3
```

His notes used `pwgen -ysBv 30`, and the flags deserve a closer look, because pwgen's own manual weighs two of them against you.

| Flag | Means |
|---|---|
| -s | completely random, for machine passwords |
| -y | at least one special character |
| -B | no look-alikes such as l and 1, at some cost to strength |
| -v | no vowels, at some cost to strength |
| 30 | the length |

The manual says that -s gives "completely random, hard-to-memorize passwords," meant for machine passwords. Of -B it says that it "reduces the number of possible passwords significantly," and that "in general use of this option is not recommended." Of -v it says that "it provides less secure passwords" (pwgen, pwgen(1)) [7]. At 30 characters the loss is small, but there is no reason to pay it for passwords you will paste and never read. `pwgen -sy 30` keeps his length and his randomness.

## Where Passwords Live

He named one program and showed another.

| Program | For |
|---|---|
| KeePassXC | one person, on the desktop, in Ubuntu's archive |
| KeePassX | the one in his notes, no longer maintained |
| Passbolt | teams, run on a server |

KeePassX's own site has said since 9 December 2021 that it "is no longer actively maintained. You might want to switch to KeePassXC which is based on KeePassX" (KeePassX, News) [8]. KeePassXC calls itself a "Cross-platform Password Manager," free and open source (KeePassXC) [9], and on our lab machine apt offered version 2.7.10. Passbolt describes itself as an "open source credential platform built-first for security-conscious IT teams" (Passbolt) [10]. One person needs the first, a team the third.

## Keys You Did Not Give

Keys make logins easy, for you and for anyone who manages to add one. MITRE ATT&CK lists it as technique T1098.004. "Adversaries may modify the SSH authorized_keys file to maintain persistence on a victim host" (MITRE ATT&CK, T1098.004, last modified 12 May 2026) [11]. An extra line in that file is a door that needs no password, and it survives a password change.

```
ssh-keygen -lf ~/.ssh/authorized_keys
sudo find / -name authorized_keys -path '*/.ssh/*' 2>/dev/null
```

`ssh-keygen -l` shows the fingerprint of a public key file [2], and when we tried it on a file with two keys it printed one fingerprint per key, each with its comment. Compare them with the keys you know you gave out. The second line finds every authorized_keys file on the machine, root's included.

## Exercises

Allow twenty minutes, with a virtual machine or a second account.

1. Make a key with ssh-keygen, this time with a passphrase.
2. Load it with ssh-add and list it with `ssh-add -l`.
3. Copy it to the second machine or account with ssh-copy-id.
4. Log in, and see that no password is asked.
5. Install pwgen and make three 30-character passwords with `pwgen -sy 30 3`.
6. Put one of them in KeePassXC.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. A cloud provider asks for your SSH key. Which file do you give?
   <details><summary>Answer</summary>id_ed25519.pub, the public key. The private one never leaves your machine.</details>
2. Why put a passphrase on a key?
   <details><summary>Answer</summary>A stolen copy of the file cannot be used without it. ssh-add asks for it once per session.</details>
3. Why does pwgen's manual advise against -B?
   <details><summary>Answer</summary>It leaves out look-alike characters, so fewer passwords are possible and each one is weaker.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Keys for machines, long random passwords for the rest. In the next lesson we use those keys to copy, sync and mount files across machines.

## References

1. OpenSSH, "Release notes, OpenSSH 9.5," https://www.openssh.com/txt/release-9.5. Accessed 21 December 2026.
2. OpenSSH, "ssh-keygen(1): OpenSSH authentication key utility," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/ssh-keygen.1.html. Accessed 21 December 2026.
3. OpenSSH, "ssh-agent(1): OpenSSH authentication agent," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/ssh-agent.1.html. Accessed 21 December 2026.
4. OpenSSH, "ssh-add(1): adds private key identities to the OpenSSH authentication agent," manual page as installed with Ubuntu 24.04. Accessed 28 December 2026.
5. OpenSSH, "ssh-copy-id(1): use locally available keys to authorise logins on a remote machine," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/ssh-copy-id.1.html. Accessed 21 December 2026.
6. Arkko et al. 2010, "IPv4 Address Blocks Reserved for Documentation," RFC 5737, IETF, https://www.rfc-editor.org/rfc/rfc5737.txt. Accessed 22 December 2026.
7. pwgen, "pwgen(1): generate pronounceable passwords," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/pwgen.1.html. Accessed 21 December 2026.
8. KeePassX, "News: Development stopped," 9 December 2021, https://www.keepassx.org/. Accessed 21 December 2026.
9. KeePassXC, "KeePassXC Password Manager," https://keepassxc.org/. Accessed 21 December 2026.
10. Passbolt, "Open Source Password Manager for Teams," https://www.passbolt.com. Accessed 21 December 2026.
11. MITRE ATT&CK, "Account Manipulation: SSH Authorized Keys, T1098.004," version 1.4, https://attack.mitre.org/techniques/T1098/004/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
