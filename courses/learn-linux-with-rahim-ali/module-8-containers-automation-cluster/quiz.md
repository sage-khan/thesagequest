# Module 8 quiz

Questions from the lessons of [Module 8](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 8.1

1. What do cgroups do?

   - a) hide other processes
   - b) limit and measure resources
   - c) store images
   - d) open ports

2. What does membership of the docker group give?

   - a) read-only access
   - b) root-level privileges
   - c) nothing without sudo
   - d) access to Docker Hub

## Lesson 8.2

3. What must the managed servers have for Ansible?

   - a) an Ansible agent
   - b) SSH and Python
   - c) a MAAS server
   - d) a GitHub account

4. You run the same playbook a second time. What changes?

   - a) everything again
   - b) only what differs from the playbook
   - c) nothing ever runs
   - d) the inventory

## Lesson 8.3

5. A service fails. What do you read first?

   - a) a forum post
   - b) its status and its own log lines
   - c) the kernel source
   - d) the firewall rules

6. Which command names the program holding a port?

   - a) ls -p
   - b) ss -ltnp
   - c) df -h
   - d) free -h

## Lesson 8.4

7. Why do we turn swap off for kubeadm?

   - a) Kubernetes eats all memory
   - b) the kubelet refuses to start with swap on
   - c) swap is slower than disk
   - d) flannel needs it

8. Who should see the kubeadm join token?

   - a) everyone in the class
   - b) only the people adding machines, and only for a short time
   - c) nobody needs it
   - d) anyone with SSH

## Lesson 8.5

9. You save a sudo rule as /etc/sudoers.d/web.conf. What happens?

   - a) it works
   - b) sudo skips it
   - c) sudo stops working
   - d) it is merged into sudoers

10. In an audit record, which field shows who logged in, even after sudo?

   - a) uid
   - b) auid
   - c) pid
   - d) exe

## Lesson 8.6

11. When is a backup proven?

   - a) when the file exists
   - b) when it has been restored and checked
   - c) when it is large
   - d) when it is encrypted

12. The check gives 26 of 40. What do you do first?

   - a) reinstall the server
   - b) read the FAIL lines and fix one thing at a time
   - c) turn off the firewall
   - d) run it again until it passes
