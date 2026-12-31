# Module 8. Day seven: containers, automation, cluster

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions | Rahim on film |
|---|---|---|---|---|
| [8.1](8-01-containers-and-kubernetes/) | Containers and Kubernetes: Docker, compose, microk8s | 3 | 2 | 24.4 min |
| [8.2](8-02-automation-with-ansible/) | Automation with Ansible | 3 | 2 | 14.0, with 8.3 |
| [8.3](8-03-finding-faults-in-a-calm-order/) | Finding faults in a calm order | 3 | 2 | in 8.2 |
| [8.4](8-04-building-a-small-cluster/) | Building a small cluster: kubeadm, flannel, a NodePort service | 3 | 2 | 8.5 min |
| [8.5](8-05-closing-the-doors/) | Closing the doors: firewall, updates, fail2ban, sudoers, AppArmor, auditd | 3 | 2 |  |
| [8.6](8-06-the-final-project/) | Final Linux project: a site with database, backup and monitoring, marked by a script | 3 | 2 |  |

## What you practise

**[8.1](8-01-containers-and-kubernetes/) Containers and Kubernetes: Docker, compose, microk8s**

1. Install docker.io and run nginx:alpine on port 8080.
2. Change a file inside it, then read docker diff and docker logs.
3. Export it, hash the file, and find your change in the archive.

**[8.2](8-02-automation-with-ansible/) Automation with Ansible**

1. Install ansible-core on one and give it an SSH key to the other.
2. Write an inventory and ping the second machine.
3. His task was a playbook that installs Apache and MariaDB. Run it twice and compare.

**[8.3](8-03-finding-faults-in-a-calm-order/) Finding faults in a calm order**

1. Write a service with a missing working folder, start it, and find the cause from its log.
2. Then take its port with another program, and find who holds it with ss -p.
3. Keep notes with UTC times, and sort the problem as fault or incident.

**[8.4](8-04-building-a-small-cluster/) Building a small cluster: kubeadm, flannel, a NodePort service**

1. Build a one-machine cluster with kubeadm and flannel, with 2 processors and 2 GB or more.
2. Run nginx behind a NodePort and open it from the machine.
3. Save the events and the pod's logs to a file, then reset the cluster.

**[8.5](8-05-closing-the-doors/) Closing the doors: firewall, updates, fail2ban, sudoers, AppArmor, auditd**

1. Turn on ufw with SSH limited, and read the rules back.
2. Write a sudo rule for one command, check it with visudo -cf, install it with mode 0440.
3. Watch /etc/passwd with auditd, add a user, and find the event with ausearch.

**[8.6](8-06-the-final-project/) Final Linux project: a site with database, backup and monitoring, marked by a script**

1. Build the shop on a test machine, by hand or with the setup script after reading it.
2. Prove your backup by restoring it, and keep the commands in your notes.
3. Run the check script. 28 of 40 passes. Then break something and find it.

Its files are in [8-06-the-final-project/files](8-06-the-final-project/files/).

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [A floating address, and machines that fetch their own settings](reading/failover-and-pull-automation.md), lessons 8.2 and 8.4

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
