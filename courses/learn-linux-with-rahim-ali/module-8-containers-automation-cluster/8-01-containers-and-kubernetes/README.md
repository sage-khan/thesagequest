# 8.1 Containers and Kubernetes

*Docker, Compose, and why a cluster needs a manager*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Containers and the kernel

Part 8 begins with containers. Rahim started where we left virtual machines.

> **A virtual machine carries a whole operating system. A container shares the host's kernel**  
> So a container starts in a second and weighs megabytes. The kernel keeps it apart with two features.

Two kernel features do the work.

**Two kernel features, two jobs**

| Feature | Job | Example |
|---|---|---|
| namespaces | what a process can see | its own PIDs, network, mounts |
| cgroups | how much it may use | 64 MB of memory, two CPUs |

In class they were run together. Here is the correction.

> **In class they were explained as one thing. They are two, and Docker uses both**  
> The process owner is not a namespace either. Owners decide rights; namespaces decide what is visible.

## A first container

In the lab, Docker comes from Ubuntu's own package.

![Docker from Ubuntu's own package, running. The student is not in the docker group.](images/docker-01-version.png)

*Docker from Ubuntu's own package, running. The student is not in the docker group.*

Notice the groups. That will matter later. Where do the images come from?

> **Docker Hub is to Docker what Ubuntu's archive is to apt**  
> Rahim's comparison. Images come from there; anyone can publish one, so choose official images and pin a version.

One command starts a web server.

![A web server in a container, port 8080 on the host.](images/docker-03-pid.png)

*A web server in a container, port 8080 on the host.*

Now we see namespaces doing their work.

![Inside, nginx is PID 1. Outside, the same process has an ordinary PID.](images/docker-03-pid.png)

*Inside, nginx is PID 1. Outside, the same process has an ordinary PID.*

And from the host. And a cgroup, limiting memory.

![The cgroup limit, 64 MB, seen from inside.](images/docker-04-cgroup.png)

*The cgroup limit, 64 MB, seen from inside.*

One more thing about where a container writes.

> **A container writes to a thin layer of its own. Remove the container and that layer is gone**  
> The image stays. In class, work was saved as a new image, or data kept in a volume.

## Investigating a container

Now we look at a small incident.

> **Now someone changes the running site and leaves a file in /tmp**  
> An investigator asks four questions. What changed, what did it log, when did it start, and can I keep a copy?

First, what changed.

![In docker diff, A means added and C changed. The page we changed. And the file dropped into /tmp.](images/docker-05-diff.png)

*In docker diff, A means added and C changed. The page we changed. And the file dropped into /tmp.*

Then what it logged.

![docker logs shows what the container printed.](images/docker-06-logs.png)

*docker logs shows what the container printed.*

Then when it started, and from what.

![docker inspect tells when it was made, and from which image.](images/docker-07-inspect.png)

*docker inspect tells when it was made, and from which image.*

And before anything is removed, a copy.

![docker export keeps the whole filesystem, hashed. The changed page and the dropped file are in it.](images/docker-08-export.png)

*docker export keeps the whole filesystem, hashed. The changed page and the dropped file are in it.*

With the evidence inside. Only then remove the container.

![The container is gone. The images stay.](images/docker-10-gone.png)

*The container is gone. The images stay.*

The images are still there.

## Who controls Docker

One line in his notes needs a warning.

> **His notes added the student to the docker group. Docker's own docs warn that this grants root-level privileges**  
> Anyone who can run docker can mount the host's files into a container as root.

Here is why.

![Root inside, counting the host's shadow file.](images/docker-09-root.png)

*Root inside, counting the host's shadow file.*

Attackers know this too.

> **Attackers use the same door, to run a container or to break out of one**  
> MITRE ATT&CK T1610 and T1611. Keep the docker group empty and use sudo, or rootless Docker.

## Compose and Kubernetes

His class also used a compose file.

**His compose file, then and now**

| In his file | Today |
|---|---|
| version: '3.3' | obsolete; leave it out |
| mysql:5.7 | support ended in 2023; use a current version |
| passwords written in the file | secrets, or a .env file kept out of git |

In the lab, a smaller one.

![A compose file describes the service by its image, its port, and a folder to serve.](images/docker-11-compose.png)

*A compose file describes the service by its image, its port, and a folder to serve.*

Then comes the bigger question. What happens at scale?

> **A few containers you start by hand. Thousands need a manager, and that is Kubernetes**  
> It starts, connects, restarts and spreads containers over many machines. Rahim called this an introduction, not a full course.

His class tried it on one machine.

> **For a lab on one machine, his class used MicroK8s**  
> A full cluster comes in lesson 8.4. Kubernetes packages now come from pkgs.k8s.io; the old Google repository is frozen.

In our lab, we removed Docker again.

![Docker, its data and its group gone, sudo locked.](images/docker-12-clean.png)

*Docker, its data and its group gone, sudo locked.*

Containers share the kernel, so keep that door small. Next, automation with Ansible.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Install docker.io and run nginx:alpine on port 8080.
2. Change a file inside it, then read docker diff and docker logs.
3. Export it, hash the file, and find your change in the archive.

## Check yourself

1. What do cgroups do?

   - hide other processes
   - limit and measure resources
   - store images
   - open ports

   <details><summary>Answer</summary>limit and measure resources. Namespaces hide; cgroups limit.</details>

2. What does membership of the docker group give?

   - read-only access
   - root-level privileges
   - nothing without sudo
   - access to Docker Hub

   <details><summary>Answer</summary>root-level privileges. Docker's own documentation says so.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- Rahim's case study [Docker](../../rahim-ali/case-studies.md#docker)

## Sources

- namespaces(7) and cgroups(7) manual pages, Ubuntu 26.04
- Docker docs: Linux post-installation steps; Docker security; storage drivers; docker container diff and export
- Compose file reference: version (obsolete)
- Kubernetes blog, 31 August 2023: legacy package repositories frozen
- MITRE ATT&CK T1610 and T1611

---

Previous: [7.8 Keeping your scripts in git](../../module-7-your-own-server/7-08-keeping-your-scripts-in-git/) · Next: [8.2 Automation with Ansible](../../module-8-containers-automation-cluster/8-02-automation-with-ansible/)
