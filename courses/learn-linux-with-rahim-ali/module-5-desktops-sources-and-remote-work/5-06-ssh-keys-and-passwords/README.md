# 5.6 SSH keys and good passwords

*Log in without typing a password, and make the ones you need strong*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 5](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Keys instead of passwords

Typing a password for every server gets old fast. Rahim showed the better way. A pair of keys.

> **A key pair is a private key you keep and a public key you give away**  
> The server holds your public key. Only your private key can answer its challenge.

One command makes them.

![Today the default is an Ed25519 key. Then a passphrase, or none. Two files appear, the private key and the .pub.](images/keys-01-keygen.png)

*Today the default is an Ed25519 key. Then a passphrase, or none. Two files appear, the private key and the .pub.*

It asks for a passphrase. And saves two files. As he said, the one without .pub is your private key.

![Only you can read the private key. The public key ends in .pub.](images/keys-02-files.png)

*Only you can read the private key. The public key ends in .pub.*

The other one you can share. This is all of it.

![One line holds the type, the key, and a comment.](images/keys-03-pub.png)

*One line holds the type, the key, and a comment.*

About that passphrase.

> **A good passphrase makes a stolen key file hard to use**  
> In class it stayed empty. With one, ssh-add asks for it once, and the agent logs you in as before.

And one thing he stressed.

> **When a cloud server asks for your key, give it the .pub, never the private one**  
> Rahim's rule, and the one that matters most.

## Copying the key

Then the whole class sent their key to his machine, with ssh-copy-id.

![ssh-copy-id asks for the account's password once. And puts the public key in its authorized_keys.](images/keys-04-copyid.png)

*ssh-copy-id asks for the account's password once. And puts the public key in its authorized_keys.*

Once. And logged in again.

![Next time, straight in. No password asked.](images/keys-05-nopass.png)

*Next time, straight in. No password asked.*

## Good passwords

For the passwords you still need, he was strict.

> **Where you still need a password, make it long and random**  
> He advised at least 30 characters, kept in a password manager, pasted in, never memorised.

In the terminal, the tool pwgen makes them.

![Three random passwords, 30 characters each.](images/keys-07-pwgen.png)

*Three random passwords, 30 characters each.*

These are the flags from his notes.

**The flags in his notes**

| Flag | Means |
|---|---|
| -y | at least one symbol |
| -s | completely random, for machines |
| -B | no look-alikes, weaker; the manual advises against it |
| -v | no vowels, weaker |
| 30 | the length |

He named one program and showed another.

**Password managers**

| Program | For |
|---|---|
| KeePassXC | one person, on the desktop; in Ubuntu's archive |
| KeePassX | of the notes: stopped in 2021, KeePassXC took over |
| Passbolt | teams, run on a server |

On our machine.

![KeePassXC is one apt install away.](images/keys-08-keepass.png)

*KeePassXC is one apt install away.*

## Keys you did not give

Keys make logins easy, for you and also for anyone who manages to add one.

> **An extra line in authorized_keys is a door that needs no password**  
> ssh-keygen -lf ~/.ssh/authorized_keys prints a fingerprint for every key in it. Compare them with the keys you know you gave out. MITRE ATT&CK T1098.004.

Keys for machines, long random passwords for the rest. Next, files across machines.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make a key with ssh-keygen, with a passphrase.
2. Copy it to a second machine or account with ssh-copy-id.
3. Log in, and see that no password is asked.
4. Install pwgen and make three 30-character passwords.
5. Put them in KeePassXC.

## Check yourself

1. A cloud provider asks for your SSH key. Which file do you give?

   - id_ed25519
   - id_ed25519.pub
   - known_hosts
   - authorized_keys

   <details><summary>Answer</summary>id_ed25519.pub. The public key. The private one never leaves your machine.</details>

2. Why put a passphrase on a key?

   - SSH refuses keys without one
   - a stolen key file is then hard to use
   - it makes logins faster
   - the server needs it

   <details><summary>Answer</summary>a stolen key file is then hard to use. And with ssh-add you type it only once per session.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- Rahim's case study [Cron and file sharing](../../rahim-ali/case-studies.md#cron-and-file-sharing)

## Sources

- ssh-keygen(1), ssh-copy-id(1), ssh-agent(1)
- OpenSSH 9.5 release notes
- pwgen(1)
- keepassx.org news, December 2021; keepassxc.org; passbolt.com

---

Previous: [5.5 SSH and fingerprints](../../module-5-desktops-sources-and-remote-work/5-05-ssh-and-fingerprints/) · Next: [5.7 Files across machines](../../module-5-desktops-sources-and-remote-work/5-07-files-across-machines/)
