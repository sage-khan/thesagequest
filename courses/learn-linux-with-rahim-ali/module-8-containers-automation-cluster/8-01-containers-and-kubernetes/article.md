# Close to Root

*An article to go with lesson 8.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Part 8 opens where Rahim's seventh day opened, with the difference between a virtual machine and a container. He explained control groups and namespaces, called Docker Hub the package repository of Docker, showed how to save your work as a new image, and asked why anyone needs Kubernetes. His class ran WordPress with MySQL from a compose file. We did the same steps on our lab machine, Ubuntu 26.04.1, with Docker from Ubuntu's own archive, then treated one container as the scene of a small incident. Two corrections came out of it, and one warning that every Docker user should hear.

## Two Kernel Features

A virtual machine carries a whole operating system. A container shares the host's kernel, so it starts in a second and weighs megabytes. The kernel keeps containers apart with two features, and in class the two were explained as one.

| Feature | Job | Example |
|---|---|---|
| namespaces | what a process can see | its own PIDs, network, mounts |
| cgroups | how much it may use | 64 MB of memory, two CPUs |

The manuals keep them apart. A namespace "wraps a global system resource in an abstraction that makes it appear to the processes within the namespace that they have their own isolated instance of the global resource," and "one use of namespaces is to implement containers" (Linux man-pages, namespaces(7)) [1]. Control groups let processes "be organized into hierarchical groups whose usage of various types of resources can then be limited and monitored" (Linux man-pages, cgroups(7)) [2]. The owner of a process is neither. Ownership decides rights, namespaces decide what is visible, cgroups decide how much.

## A First Container

```
sudo apt install docker.io
docker --version; systemctl is-active docker; id -nG
sudo docker run -d --name web -p 8080:80 nginx:alpine
sudo docker exec web ps -o pid,comm | head -3
ps -eo pid,user,cmd | grep '[n]ginx: master'
```

The lab answered with Docker 29.1.3, active, and a list of groups for student with no docker group in it. Hold on to that detail. The image came from Docker Hub, which Rahim compared to Ubuntu's archive for apt. The comparison holds with one difference, since anyone can publish an image there. Choose official images and pin a version.

Inside the container, nginx was PID 1. On the host the same process was 138773, owned by root. That is the PID namespace at work, one process with two numbers. Then a cgroup.

```
sudo docker run --rm --memory 64m alpine cat /sys/fs/cgroup/memory.max
```

It printed 67108864, exactly 64 MiB, the limit as the container itself sees it.

A container writes to a thin layer of its own. Docker's storage guide says "when the container is deleted, the writable layer is also deleted. The underlying image remains unchanged" (Docker, Storage drivers) [3]. In class Rahim saved work as a new image. For data, a volume is the usual answer.

## A Small Incident

Next someone changed the running site and left a file called dropper in /tmp. An investigator asks four questions here, what changed, what did it log, when did it start, and can I keep a copy before anything is removed?

```
sudo docker diff web
sudo docker logs web | tail -2
sudo docker inspect -f 'created {{.Created}} image {{.Config.Image}} started {{.State.StartedAt}}' web
sudo docker export web | gzip > ~/web-export.tar.gz
sha256sum ~/web-export.tar.gz
tar tzf ~/web-export.tar.gz | grep -E '^tmp/dropper|html/index.html$'
```

docker diff lists what changed "since the container was created," marking each path A for added, C for changed or D for deleted (Docker, docker container diff) [4]. Ours named the changed page, usr/share/nginx/html/index.html, and the new file, /tmp/dropper. The log showed the last visitor, a Wget/1.25.0 request from 172.17.0.1. inspect gave the times of creation and start in UTC, and the image it came from, nginx:alpine. Then export wrote the container's whole filesystem "as a tar archive" (Docker, docker container export) [5], 25,402,579 bytes, which we hashed at once. Both the changed page and the dropped file were inside. The same page adds a limit worth knowing, export "doesn't export the contents of volumes associated with the container" [5].

Only then did we remove the container. `docker ps -a` counted nothing left, while the two images stayed, alpine at 13.1 MB and nginx:alpine at 103 MB.

## Who Controls Docker

One line in his notes needs a warning. It adds the student to the docker group, so that docker runs without sudo. Docker's own installation guide is blunt about that. "The docker group grants root-level privileges to the user" (Docker, Linux post-installation steps) [6]. The security guide explains why. Docker "allows you to share a directory between the Docker host and a guest container; and it allows you to do so without limiting the access rights of the container" (Docker, Docker Engine security) [7].

```
sudo docker run --rm -v /etc/shadow:/host-shadow:ro alpine sh -c 'id; wc -l < /host-shadow'
```

Inside, id said uid=0(root), and the host's shadow file, with every password hash on the machine, was readable, 49 lines of it. A member of the docker group can run this line without sudo. The film's slide calls it the host's password file, and to be exact it is the shadow file, the one that holds the hashes.

Attackers use the same door. MITRE ATT&CK lists T1610, where "adversaries may deploy a container into an environment to facilitate execution or evade defenses" (MITRE ATT&CK, T1610 Deploy Container) [8], and T1611, where they "may break out of a container or virtualized environment to gain access to the underlying host" (MITRE ATT&CK, T1611 Escape to Host) [9]. Keep the docker group empty and use sudo, or run Docker in rootless mode.

## His Compose File, Then and Now

| In his file | Today |
|---|---|
| version: '3.3' | obsolete; leave it out |
| mysql:5.7 | support ended in 2023; use a current version |
| passwords written in the file | secrets, or a .env file kept out of git |

Docker's reference says the top-level version "is only informative and you'll receive a warning message that it is obsolete if used" (Docker, Compose file reference) [10]. MySQL 5.7 left support on 31 October 2023, according to the community tracker endoflife.date (endoflife.date, MySQL) [11]. Our lab file was smaller, one nginx service with port 8081 and a folder of pages mounted read-only.

## Why Kubernetes

A few containers you can start by hand. Thousands need a manager that starts them, connects them, restarts them when they fail and spreads them over many machines. That manager is Kubernetes. Rahim called his session an introduction, and his class tried it on one machine with MicroK8s. One thing has moved since then. Kubernetes packages no longer come from Google's apt.kubernetes.io, which the project froze "as of September 13, 2023," and they now live at pkgs.k8s.io (Kubernetes, Legacy Package Repositories) [12]. Lesson 8.4 builds a real cluster from there.

When we were done, we removed Docker, its data in /var/lib/docker and its group, and locked sudo.

## Exercises

Allow forty minutes, in a virtual machine.

1. Install docker.io and run nginx:alpine on port 8080.
2. Compare nginx's PID inside the container and on the host, and read a memory limit from inside.
3. Change a file inside the container, then read docker diff, docker logs and docker inspect.
4. Export it, hash the archive, and find your change in it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What do cgroups do?
   <details><summary>Answer</summary>They limit and measure resources. Namespaces decide what a process can see.</details>
2. What does membership of the docker group give?
   <details><summary>Answer</summary>Root-level privileges, in Docker's own words. A member can mount any host file into a container as root.</details>
3. You remove a container that was changed. What survives?
   <details><summary>Answer</summary>The image. The container's writable layer, with every change, is gone, unless you exported it first.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His day on containers still reads as a good start, two features apart, the group warning added. Containers share the kernel, so whoever runs them is close to root. Keep that door small, and copy a container before you remove it. In the next lesson we automate servers with Ansible.

## References

1. Linux man-pages project, "namespaces(7): overview of Linux namespaces," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man7/namespaces.7.html. Accessed 22 December 2026.
2. Linux man-pages project, "cgroups(7): Linux control groups," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man7/cgroups.7.html. Accessed 22 December 2026.
3. Docker, "Storage drivers," Docker Docs, https://docs.docker.com/engine/storage/drivers/. Accessed 22 December 2026.
4. Docker, "docker container diff," Docker Docs, https://docs.docker.com/reference/cli/docker/container/diff/. Accessed 22 December 2026.
5. Docker, "docker container export," Docker Docs, https://docs.docker.com/reference/cli/docker/container/export/. Accessed 22 December 2026.
6. Docker, "Linux post-installation steps for Docker Engine," Docker Docs, https://docs.docker.com/engine/install/linux-postinstall/. Accessed 22 December 2026.
7. Docker, "Docker Engine security," Docker Docs, https://docs.docker.com/engine/security/. Accessed 22 December 2026.
8. MITRE ATT&CK, "Deploy Container, Technique T1610," https://attack.mitre.org/techniques/T1610/. Accessed 22 December 2026.
9. MITRE ATT&CK, "Escape to Host, Technique T1611," https://attack.mitre.org/techniques/T1611/. Accessed 22 December 2026.
10. Docker, "Version and name top-level elements," Compose file reference, Docker Docs, https://docs.docker.com/reference/compose-file/version-and-name/. Accessed 22 December 2026.
11. endoflife.date, "MySQL," community tracker of support dates, https://endoflife.date/mysql. Accessed 22 December 2026.
12. Kubernetes, 31 August 2023, "Kubernetes Legacy Package Repositories Will Be Frozen On September 13, 2023," Kubernetes Blog, https://kubernetes.io/blog/2023/08/31/legacy-package-repository-deprecation/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
