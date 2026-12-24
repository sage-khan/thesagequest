# 8.2 Automation with Ansible

*Describe a server once, and let a tool make it so, again and again*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Why automate

Setting up one server by hand is fine. Setting up many is not.

The reason is simple.

Rahim chose Ansible for his class.

One line in his notes mixes up two tools.

## First steps

In the lab, Ansible comes from Ubuntu's own archive.

![ansible-core from Ubuntu.](images/ansible-01-version.png)

*ansible-core from Ubuntu.*

Two small files describe the work. First, where.

![The inventory: which machines, and how to reach them. The playbook: what each machine should look like.](images/ansible-02-files.png)

*The inventory: which machines, and how to reach them. The playbook: what each machine should look like.*

Then what. Before changing anything, check that every host answers.

![The host in the group answers: pong.](images/ansible-03-ping.png)

*The host in the group answers: pong.*

A single command can go to all of them.

![One command, run on every host in the group.](images/ansible-04-adhoc.png)

*One command, run on every host in the group.*

## Running a playbook

Now run the playbook.

![First run: two things changed.](images/ansible-05-run1.png)

*First run: two things changed.*

And run it again.

![Second run: nothing left to change.](images/ansible-06-run2.png)

*Second run: nothing left to change.*

That difference is the point.

## Ansible in an incident

The same reach helps an investigator.

And it can collect evidence.

![fetch copies a file back, with its checksum. The same checksum on the machine itself.](images/ansible-07-fetch.png)

*fetch copies a file back, with its checksum. The same checksum on the machine itself.*

Check the copy against the original.

## Keep it safe

One setting decides whether you trust the right machine.

![Host key checking is on by default.](images/ansible-08-hostkey.png)

*Host key checking is on by default.*

Rahim's rule was firm.

And his warning was right.

Finally, where playbooks live.

In our lab, we removed it all again.

![Ansible, its files and the test changes gone, sudo locked.](images/ansible-09-clean.png)

*Ansible, its files and the test changes gone, sudo locked.*

## Your turn

This time, use two virtual machines.

A short check. What must the managed servers have for Ansible?

SSH and Python. No agent. You run the same playbook a second time. What changes?

Only what differs from the playbook. Write the server down as code, and guard the tool that reaches everything. Next, finding faults in a calm order.

## Your turn

1. Install ansible-core on one and give it an SSH key to the other.
2. Write an inventory and ping the second machine.
3. His task: a playbook that installs Apache and MariaDB. Run it twice and compare.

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

## Sources

- Ansible community documentation: introduction, inventory, ad hoc commands, fetch module, configuration settings
- Canonical: MAAS
- GitHub blog: token authentication requirements for Git operations (2020)
- MITRE ATT&CK T1072, Software Deployment Tools
