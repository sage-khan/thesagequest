# Still a Server

*An article to go with lesson 7.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

One day in class Rahim's students stopped typing into their own terminals. They opened a browser, logged in to his instructor PC, and made virtual machines on it from a web page. The tool was Cockpit. His lecture on cloud servers then went one step further, to a machine you do not own at all. This lesson does both on our lab machine, Ubuntu 26.04.1 with Cockpit from Ubuntu's own archive, and keeps one thought in view. A server you reach through a browser, or rent by the hour, is still a server, with logins, updates and doors to watch.

## A Socket That Waits

```
sudo apt install cockpit
systemctl status cockpit.socket --no-pager | head -4
ss -tln | grep 9090
```

Right after the install nothing was running. systemd held a socket open, `cockpit.socket`, active and listening, and Cockpit itself would start only when someone connected. The manual of its web server puts it the same way. "Usually Cockpit is started on demand by systemd socket activation," and without other settings it binds "to all available addresses" (Cockpit, cockpit-ws(8)) [1]. ss confirmed it. Port 9090 was open on every address the machine had, so anyone who can reach the machine can reach the page.

## The Warning Is Honest

Where was its certificate? We listed the folder Cockpit reads them from.

```
sudo ls -l /etc/cockpit/ws-certs.d/
```

It said total 0, nothing there. Then we opened https://localhost:9090 in Firefox, and the first thing on screen was "Be careful. Something doesn't look right." Under Advanced, Firefox explained that "This site's certificate is self-signed" and gave the error code MOZILLA_PKIX_ERROR_SELF_SIGNED_CERT.

The install had made no certificate. Cockpit's TLS helper makes one when it runs, and its manual says that "if there is no TLS certificate, a self-signed certificate is automatically generated using sscg (if available) or openssl and stored in the 0-self-signed.cert file" (Cockpit, cockpit-tls(8)) [2]. Such a certificate encrypts the traffic, yet nobody stands behind it, so it proves nothing about who answers. In a lab you control, accepting the risk is fine. On a real server, the same manual says to drop a certificate from a trusted authority "with the extension .cert in the /etc/cockpit/ws-certs.d directory" [2].

## A Login Page on the Network

Past the warning came the login page, with the words "Log in with your server user account," our machine's name, and Ubuntu 26.04.1 LTS. We typed nothing. The project's own guide says the same thing in its own words, browse to port 9090 and log in with the accounts the machine already has (Cockpit Project, Running Cockpit) [3].

So the page is a door. Whoever reaches port 9090 can try passwords against every account on the machine. Allow it only from the networks that need it, keep the accounts few, and watch its logins like any other way in.

Rahim's class added one package more, cockpit-machines, and that is what let his students build virtual machines from a browser. Ubuntu describes it as the "Cockpit user interface for virtual machines," and it depends on libvirt-daemon-system and libvirt-clients (Ubuntu Packages, cockpit-machines) [4]. Underneath it is the same libvirt and KVM from lesson 4.1, with a web page on top.

## Renting a Machine

His lecture then left the room. NIST defines cloud computing as "a model for enabling ubiquitous, convenient, on-demand network access to a shared pool of configurable computing resources ... that can be rapidly provisioned and released with minimal management effort or service provider interaction" (Mell and Grance 2011) [5]. In plain words, somebody else's computers, set up in minutes and given back when you are done. The same document names three ways to rent.

| Model | You get | Example |
|---|---|---|
| IaaS | a machine; you run everything on it | a cloud server |
| PaaS | a place to deploy your program | an app platform |
| SaaS | a finished program | web mail |

A cloud server is IaaS. NIST's wording is that the consumer "has control over operating systems, storage, and deployed applications" [5], and so the patching, the accounts and the firewall stay yours.

Every provider then asks the same few questions. His lecture used Linode, and the steps carry over anywhere:

1. an image, for example Ubuntu Server LTS;
2. a region close to your users;
3. a size, where the smallest is enough to learn on;
4. your public SSH key;
5. the user to log in as, and an update straight after.

## Not as Root

One step in his notes needs changing. He logged in as root with a password. A root password on a public address gets guessed around the clock, and lesson 5.6 showed the better way in. Give the provider your public key when you create the server, and log in with it as the image's own user. On AWS that user is fixed per image, and Amazon's guide says "For an Ubuntu AMI, the username is ubuntu" (Amazon Web Services, Manage system users on your Amazon EC2 Linux instance) [6]. From there, sudo does what root used to.

## The Biggest Key

In the cloud one account matters more than any server, namely the account that rents them. Whoever holds it can make, copy or delete every machine, and no exploit is needed when the password works. MITRE ATT&CK lists it as its own technique, T1078.004, and warns that "valid accounts in cloud environments may allow adversaries to perform actions to achieve Initial Access, Persistence, Privilege Escalation, or Defense Evasion" (MITRE ATT&CK, T1078.004 Cloud Accounts) [7]. Put a second factor on it, give daily work to a smaller account, and read its login history as you would read /var/log/auth.log.

When we were done, we removed Cockpit. Its folder in /etc was gone, port 9090 was closed, and sudo was locked again.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Install cockpit, open https://localhost:9090 and read the browser's warning to the end.
2. Find which addresses port 9090 listens on, and list /etc/cockpit/ws-certs.d right after the install and again after your first visit.
3. Write down the five choices you would make for a cloud server, and the user you would log in as.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does a self-signed certificate give you?
   <details><summary>Answer</summary>Encryption, with no proof of who answers. Nobody vouches for the server.</details>
2. How should you log in to a new Ubuntu server on AWS?
   <details><summary>Answer</summary>As ubuntu, with the SSH key you gave when you created it.</details>
3. Cockpit is installed, but no process of it is running. Can someone reach it?
   <details><summary>Answer</summary>Yes. systemd holds port 9090 open and starts Cockpit on the first connection.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. A browser was all his students needed to run a machine on his PC, and that is the point worth keeping. Behind every web console sits a login page, and behind every cloud server sits an account worth more than the server. In the next lesson we build a program from its source code.

## References

1. Cockpit Project, "cockpit-ws(8): Cockpit web service," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/cockpit-ws.8.html. Accessed 22 December 2026.
2. Cockpit Project, "cockpit-tls(8): TLS proxy for Cockpit," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man8/cockpit-tls.8.html. Accessed 22 December 2026.
3. Cockpit Project, "Running Cockpit," https://cockpit-project.org/running. Accessed 22 December 2026.
4. Ubuntu Packages, "cockpit-machines (351-1), Cockpit user interface for virtual machines," Ubuntu 26.04, https://packages.ubuntu.com/resolute/cockpit-machines. Accessed 28 December 2026.
5. Mell and Grance 2011, "The NIST Definition of Cloud Computing," NIST SP 800-145, https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-145.pdf. Accessed 22 December 2026.
6. Amazon Web Services, "Manage system users on your Amazon EC2 Linux instance," Amazon EC2 User Guide, https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/managing-users.html. Accessed 22 December 2026.
7. MITRE ATT&CK, "Valid Accounts: Cloud Accounts, Sub-technique T1078.004," https://attack.mitre.org/techniques/T1078/004/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
