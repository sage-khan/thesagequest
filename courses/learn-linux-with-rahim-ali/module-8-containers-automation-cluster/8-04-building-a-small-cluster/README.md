# 8.4 Building a small cluster

*kubeadm, flannel and a service you can reach*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 8](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The parts of a cluster

In class, Rahim built a real cluster with his students. Several machines, working as one.

> **In class, one machine became the control plane and the others joined it**  
> He used kubeadm with the flannel network. We build the same thing on one machine, so you can follow with a single virtual machine.

Three programs do the work.

**Three programs**

| Program | What it does |
|---|---|
| kubeadm | builds the cluster, once |
| kubelet | runs on every machine and starts the containers |
| kubectl | the command you type to ask the cluster |

## Getting the machine ready

His first step was swap.

![This machine has swap.](images/kube-01-swap.png)

*This machine has swap.*

Here is why it matters.

> **The kubelet refuses to start while swap is on. That is the real reason for swapoff**  
> It is not that Kubernetes eats all memory. It can be told to tolerate swap, and even then pods get none by default.

So we turn it off.

![Swap is off, until the next restart.](images/kube-02-swapoff.png)

*Swap is off, until the next restart.*

Next, the container runtime.

> **His class configured Docker for Kubernetes. Since version 1.24 Kubernetes talks to containerd directly**  
> The piece that let the kubelet talk to Docker was removed. Docker images still run, because they are standard images.

containerd, with systemd managing its cgroups.

![containerd and the kubelet both use systemd for cgroups. Running, and the machine forwards packets.](images/kube-03-containerd.png)

*containerd and the kubelet both use systemd for cgroups. Running, and the machine forwards packets.*

And packet forwarding switched on. Then the Kubernetes packages.

![The packages come from pkgs.k8s.io, signed by their own key.](images/kube-04-repo.png)

*The packages come from pkgs.k8s.io, signed by their own key.*

The source of those packages has changed.

> **His notes used Google's old package site and apt-key. Both are gone**  
> Each Kubernetes version now has its own repository on pkgs.k8s.io, and the key goes in /etc/apt/keyrings, as in lesson 5.3.

Install all three, and hold them.

![Held, so a routine upgrade cannot change the cluster's version.](images/kube-05-hold.png)

*Held, so a routine upgrade cannot change the cluster's version.*

## The cluster comes up

The command kubeadm init builds the control plane.

![The control plane is up.](images/kube-06-init.png)

*The control plane is up.*

It also prints something you must protect.

> **kubeadm init prints a join command with a token. Treat it like a password**  
> Anyone holding it can add a machine to your cluster. It expires after 24 hours by default. We kept it off the screen.

And it writes the key to the whole cluster.

![admin.conf, and the copy kubectl reads.](images/kube-07-admin.png)

*admin.conf, and the copy kubectl reads.*

Guard that file.

> **That file is full control of the cluster. Only its owner may read it**  
> A copied admin.conf works from any machine that can reach the cluster. If one leaks, the cluster's certificates have to change.

The node is not ready yet.

![NotReady, as there is no pod network yet.](images/kube-08-notready.png)

*NotReady, as there is no pod network yet.*

Add flannel, and wait.

![flannel added, and the node is Ready. flannel runs as a pod itself.](images/kube-09-ready.png)

*flannel added, and the node is Ready. flannel runs as a pod itself.*

flannel itself runs inside the cluster.

## A service you can reach

Now a web server, and a service to reach it.

![A web server, and a service in front of it.](images/kube-10-svc.png)

*A web server, and a service in front of it.*

We give the service the type NodePort, so it opens a port on each node.

> **A NodePort opens the same port on every machine of the cluster**  
> The port comes from 30000 to 32767 unless you choose one. Every open port is a door, as in lesson 8.5.

Find its port, and open the page.

![The port it was given, and the page behind it.](images/kube-11-nodeport.png)

*The port it was given, and the page behind it.*

## What the cluster remembers

A cluster keeps its own record.

![The cluster's own record of what happened.](images/kube-12-events.png)

*The cluster's own record of what happened.*

And each pod writes logs on the node.

![Pod logs sit on the node, under /var/log/pods.](images/kube-13-podlogs.png)

*Pod logs sit on the node, under /var/log/pods.*

For an investigation, timing matters.

> **When a pod is evicted from its node, its logs go with it. Collect them first**  
> A restarted container keeps only its last run's logs, and events are kept for one hour by default. Copy both before anyone restarts or deletes anything.

In our lab, we reset it all.

![Cluster reset, packages gone, swap back; forwarding still on.](images/kube-14-clean.png)

*Cluster reset, packages gone, swap back; forwarding still on.*

A cluster has more doors than a single machine. Next, closing the doors.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Build a one-machine cluster with kubeadm and flannel, with 2 processors and 2 GB or more.
2. Run nginx behind a NodePort and open it from the machine.
3. Save the events and the pod's logs to a file, then reset the cluster.

## Check yourself

1. Why do we turn swap off for kubeadm?

   - Kubernetes eats all memory
   - the kubelet refuses to start with swap on
   - swap is slower than disk
   - flannel needs it

   <details><summary>Answer</summary>the kubelet refuses to start with swap on. Unless told to tolerate swap, the kubelet will not start.</details>

2. Who should see the kubeadm join token?

   - everyone in the class
   - only the people adding machines, and only for a short time
   - nobody needs it
   - anyone with SSH

   <details><summary>Answer</summary>only the people adding machines, and only for a short time. It lets a machine into the cluster. It expires after 24 hours by default.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [A floating address, and machines that fetch their own settings](../reading/failover-and-pull-automation.md) (reading)

## Sources

- Kubernetes documentation 1.38: Installing kubeadm, Creating a cluster with kubeadm, Container runtimes, Swap memory management, Service, kubeadm token, kubeadm reset, Logging architecture
- Kubernetes blog, 17 February 2022: Dockershim removal FAQ
- flannel README, github.com/flannel-io/flannel

---

Previous: [8.3 Finding faults in a calm order](../../module-8-containers-automation-cluster/8-03-finding-faults-in-a-calm-order/) · Next: [8.5 Closing the doors](../../module-8-containers-automation-cluster/8-05-closing-the-doors/)
