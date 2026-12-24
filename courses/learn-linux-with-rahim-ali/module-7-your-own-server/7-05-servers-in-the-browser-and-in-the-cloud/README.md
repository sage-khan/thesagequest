# 7.5 Servers in the browser and in the cloud

*Run a machine from a web page, and rent one from somebody else*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## His class

So far we managed machines from a terminal. Rahim also showed another way.

One day in class, his students worked on his machine through their browsers.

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

![Firefox explains: the certificate is self-signed. The error code says the same.](images/cockpit-04-advanced.png)

*Firefox explains: the certificate is self-signed. The error code says the same.*

Its error code says the same. That is worth understanding.

Accept the risk in your own lab, and the login page appears.

![The machine's own accounts log in here. We typed nothing.](images/cockpit-05-login.png)

*The machine's own accounts log in here. We typed nothing.*

For an attacker, that page is an invitation.

Rahim's class added one more package.

## The cloud

His lecture went one step further, to a server you do not own at all.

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

And in the cloud, one account matters more than any server.

In our lab, we removed Cockpit again afterwards.

![Cockpit gone, port 9090 closed, sudo locked.](images/cockpit-06-clean.png)

*Cockpit gone, port 9090 closed, sudo locked.*

## Your turn

Now in a virtual machine of your own.

A short check. What does a self-signed certificate give you?

Encryption, but no proof of who answers. How should you log in to a new Ubuntu server on AWS?

As ubuntu, with your SSH key. A server in a browser or in the cloud is still a server. Next, building software from its source.

## Your turn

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

## Sources

- NIST SP 800-145, The NIST Definition of Cloud Computing (2011)
- Cockpit project: Running Cockpit; cockpit-ws manual page, Ubuntu 26.04
- AWS EC2 User Guide: default user names
- MITRE ATT&CK T1078.004, Cloud Accounts
