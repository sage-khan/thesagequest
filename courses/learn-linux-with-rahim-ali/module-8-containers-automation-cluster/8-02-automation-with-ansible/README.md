# 8.2 Automation with Ansible

*Describe a server once, and let a tool make it so, again and again*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why automate

Setting up one server by hand is fine. Setting up many is not. The reason is simple.

> **Ten servers by hand means ten chances to forget a step**  
> Configuration management writes the steps down as code, and a tool applies them the same way everywhere.

Rahim chose Ansible for his class.

> **Ansible needs nothing on the servers it manages, only SSH and Python**  
> Rahim's notes describe it as agentless, written in Python, free, with a paid edition. It logs in with the accounts the servers already have.

One line in his notes mixes up two tools.

> **His notes called MAAS Ubuntu's version of Ansible. MAAS installs bare-metal machines**  
> MAAS gives a server its operating system. Ansible configures what runs on it. They work well together.

## First steps

In the lab, Ansible comes from Ubuntu's own archive.

![ansible-core from Ubuntu.](images/ansible-01-version.png)

*ansible-core from Ubuntu.*

Two small files describe the work. First, where.

![The inventory says which machines, and how to reach them. The playbook describes what each machine should look like.](images/ansible-02-files.png)

*The inventory says which machines, and how to reach them. The playbook describes what each machine should look like.*

Then what. Before changing anything, check that every host answers.

![The host in the group answers pong.](images/ansible-03-ping.png)

*The host in the group answers pong.*

A single command can go to all of them.

![One command, run on every host in the group.](images/ansible-04-adhoc.png)

*One command, run on every host in the group.*

## Running a playbook

Now run the playbook.

![On the first run, two things changed.](images/ansible-05-run1.png)

*On the first run, two things changed.*

And run it again.

![The second run finds nothing left to change.](images/ansible-06-run2.png)

*The second run finds nothing left to change.*

That difference is the point.

> **Ansible checks first and changes only what differs**  
> Run it once or a hundred times, the result is the same. That is what makes it safe to run often.

## Ansible in an incident

The same reach helps an investigator.

> **In an incident, the same tool asks a hundred servers the same question at once**  
> Who is logged in, which processes run, what changed. Answers come back side by side.

And it can collect evidence.

![fetch copies a file back, with its checksum. The same checksum on the machine itself.](images/ansible-07-fetch.png)

*fetch copies a file back, with its checksum. The same checksum on the machine itself.*

Check the copy against the original.

## Keep it safe

One setting decides whether you trust the right machine.

![Host key checking is on by default.](images/ansible-08-hostkey.png)

*Host key checking is on by default.*

Rahim's rule was firm.

> **Rahim warned never to turn host key checking off in production**  
> The key proves you reach the real server. Without it, a machine in the middle receives your commands and passwords.

And his warning was right.

> **His notes also called Ansible a hacking tool. MITRE agrees**  
> Under ATT&CK T1072, whoever controls the deployment tool controls every machine it reaches. Guard its keys like root's password.

Finally, where playbooks live.

> **Keep playbooks in git. GitHub takes a token or an SSH key, not your password**  
> Account passwords for git stopped working on 13 August 2021.

In our lab, we removed it all again.

![Ansible, its files and the test changes gone, sudo locked.](images/ansible-09-clean.png)

*Ansible, its files and the test changes gone, sudo locked.*

Write the server down as code, and guard the tool that reaches everything. Next, finding faults in a calm order.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Install ansible-core on one and give it an SSH key to the other.
2. Write an inventory and ping the second machine.
3. His task was a playbook that installs Apache and MariaDB. Run it twice and compare.

## Check yourself

1. What must the managed servers have for Ansible?

   - an Ansible agent
   - SSH and Python
   - a MAAS server
   - a GitHub account

   <details><summary>Answer</summary>SSH and Python. Ansible is agentless.</details>

2. You run the same playbook a second time. What changes?

   - everything again
   - only what differs from the playbook
   - nothing ever runs
   - the inventory

   <details><summary>Answer</summary>only what differs from the playbook. Each task checks first and changes only what differs.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [A floating address, and machines that fetch their own settings](../reading/failover-and-pull-automation.md) (reading)
- Rahim's case study [Ansible](../../rahim-ali/case-studies.md#ansible)

## Sources

- Ansible community documentation: introduction, inventory, ad hoc commands, fetch module, configuration settings
- Canonical: MAAS
- GitHub blog: token authentication requirements for Git operations (2020)
- MITRE ATT&CK T1072, Software Deployment Tools

---

Previous: [8.1 Containers and Kubernetes](../../module-8-containers-automation-cluster/8-01-containers-and-kubernetes/) · Next: [8.3 Finding faults in a calm order](../../module-8-containers-automation-cluster/8-03-finding-faults-in-a-calm-order/)
