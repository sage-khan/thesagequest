# 7.5 Servers in the browser and in the cloud

*Run a machine from a web page, and rent one from somebody else*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 7](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## His class

So far we managed machines from a terminal. Rahim also showed another way. One day in class, his students worked on his machine through their browsers.

> **In class, his students made virtual machines on his own PC, from their browsers**  
> The tool was Cockpit, with its page for virtual machines. Each student logged in to his machine through it.

## Cockpit

After installing Cockpit, nothing runs yet. It waits.

![Cockpit waits on a socket, and starts when someone connects. Port 9090, on every address.](images/cockpit-01-socket.png)

*Cockpit waits on a socket, and starts when someone connects. Port 9090, on every address.*

And it waits on every address the machine has. Where is its certificate? Right after install, nowhere yet.

![Right after install, no certificate yet.](images/cockpit-02-certs.png)

*Right after install, no certificate yet.*

Open it in a browser, and the first thing you meet is a warning.

![The browser does not trust what Cockpit shows it.](images/cockpit-03-warning.png)

*The browser does not trust what Cockpit shows it.*

Firefox explains why.

![Firefox explains that the certificate is self-signed. The error code says the same.](images/cockpit-04-advanced.png)

*Firefox explains that the certificate is self-signed. The error code says the same.*

Its error code says the same. That is worth understanding.

> **Cockpit makes a self-signed certificate the first time it runs. It encrypts, but proves nothing about who answers**  
> Fine in a lab you control. On a real server, give Cockpit a certificate from a trusted authority in /etc/cockpit/ws-certs.d.

Accept the risk in your own lab, and the login page appears.

![The machine's own accounts log in here. We typed nothing.](images/cockpit-05-login.png)

*The machine's own accounts log in here. We typed nothing.*

For an attacker, that page is an invitation.

> **A web console is a login page on the network**  
> Whoever reaches port 9090 can try passwords. Allow it only from the networks that need it, and watch its logins.

Rahim's class added one more package.

> **With cockpit-machines added, the same page creates and runs virtual machines**  
> That is what his class used. It needs libvirt and KVM on the machine, as in lesson 4.1.

## The cloud

His lecture went one step further, to a server you do not own at all.

> **The cloud is somebody else's computers, rented by the hour and set up in minutes**  
> NIST defines it as on-demand network access to a shared pool of computing resources, released again with minimal effort.

You can rent at three levels.

**Three ways to rent**

| Model | You get | Example |
|---|---|---|
| IaaS | a machine; you run everything on it | a cloud server |
| PaaS | a place to deploy your program | an app platform |
| SaaS | a finished program | web mail |

Every provider asks the same five things.

**A cloud server, at any provider**

1. Choose an image, for example Ubuntu Server LTS.
2. Choose a region close to your users.
3. Choose a size; the smallest is enough to learn.
4. Give it your public SSH key, not a password.
5. Log in as the image's user, then update.

One step in his notes needs changing.

> **His lecture logged in as root with a password. Use an SSH key and the image's own user**  
> On AWS, Ubuntu images log in as ubuntu. A root password on a public address is guessed around the clock.

And in the cloud, one account matters more than any server.

> **In the cloud, the account that rents the servers is the biggest key of all**  
> Whoever holds it can make, copy or delete every machine. Stolen cloud accounts are MITRE ATT&CK T1078.004. Protect it with a second factor.

In our lab, we removed Cockpit again afterwards.

![Cockpit gone, port 9090 closed, sudo locked.](images/cockpit-06-clean.png)

*Cockpit gone, port 9090 closed, sudo locked.*

A server in a browser or in the cloud is still a server. Next, building software from its source.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Install cockpit, open https://localhost:9090 and read the browser's warning.
2. Find which addresses port 9090 listens on.
3. Write down the five choices you would make for a cloud server, and which user you would log in as.

## Check yourself

1. What does a self-signed certificate give you?

   - proof of who answers
   - encryption only
   - a faster login
   - nothing at all

   <details><summary>Answer</summary>encryption only. The traffic is encrypted, but nobody vouches for the server.</details>

2. How should you log in to a new Ubuntu server on AWS?

   - as root with a password
   - as ubuntu with your SSH key
   - as admin with a password
   - through Cockpit only

   <details><summary>Answer</summary>as ubuntu with your SSH key. Ubuntu images use the user ubuntu, and the key you gave at creation.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [The cloud or your own machines](../reading/cloud-or-your-own-machines.md) (reading)
- Rahim's case study [Nextcloud server](../../rahim-ali/case-studies.md#nextcloud-server)
- Rahim's case study [Cloud](../../rahim-ali/case-studies.md#cloud)

## Sources

- NIST SP 800-145, The NIST Definition of Cloud Computing (2011)
- Cockpit project: Running Cockpit; cockpit-ws manual page, Ubuntu 26.04
- AWS EC2 User Guide: default user names
- MITRE ATT&CK T1078.004, Cloud Accounts

---

Previous: [7.4 A web server with Apache](../../module-7-your-own-server/7-04-a-web-server-with-apache/) · Next: [7.6 Building software from its source](../../module-7-your-own-server/7-06-building-software-from-its-source/)
