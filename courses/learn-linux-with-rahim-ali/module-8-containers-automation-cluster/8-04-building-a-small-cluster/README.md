# 8.4 Building a small cluster

*kubeadm, flannel and a service you can reach*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The parts of a cluster

In class, Rahim built a real cluster with his students.

Several machines, working as one.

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

So we turn it off.

![Swap is off, until the next restart.](images/kube-02-swapoff.png)

*Swap is off, until the next restart.*

Next, the container runtime.

containerd, with systemd managing its cgroups.

![containerd and the kubelet both use systemd for cgroups. Running, and the machine forwards packets.](images/kube-03-containerd.png)

*containerd and the kubelet both use systemd for cgroups. Running, and the machine forwards packets.*

And packet forwarding switched on. Then the Kubernetes packages.

![The packages come from pkgs.k8s.io, signed by their own key.](images/kube-04-repo.png)

*The packages come from pkgs.k8s.io, signed by their own key.*

The source of those packages has changed.

Install all three, and hold them.

![Held, so a routine upgrade cannot change the cluster's version.](images/kube-05-hold.png)

*Held, so a routine upgrade cannot change the cluster's version.*

## The cluster comes up

The command kubeadm init builds the control plane.

![The control plane is up.](images/kube-06-init.png)

*The control plane is up.*

It also prints something you must protect.

And it writes the key to the whole cluster.

![admin.conf, and the copy kubectl reads.](images/kube-07-admin.png)

*admin.conf, and the copy kubectl reads.*

Guard that file.

The node is not ready yet.

![NotReady: no pod network yet.](images/kube-08-notready.png)

*NotReady: no pod network yet.*

Add flannel, and wait.

![flannel added, and the node is Ready. flannel runs as a pod itself.](images/kube-09-ready.png)

*flannel added, and the node is Ready. flannel runs as a pod itself.*

flannel itself runs inside the cluster.

## A service you can reach

Now a web server, and a service to reach it.

![A web server, and a service in front of it.](images/kube-10-svc.png)

*A web server, and a service in front of it.*

We give the service the type NodePort, so it opens a port on each node.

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

In our lab, we reset it all.

![Cluster reset, packages gone, swap back; forwarding still on.](images/kube-14-clean.png)

*Cluster reset, packages gone, swap back; forwarding still on.*

## Your turn

Now build one of your own.

A short check. Why do we turn swap off for kubeadm?

By default the kubelet refuses to start while swap is on. Who should see the join token?

Only the people adding machines, and only for a short time. A cluster has more doors than a single machine. Next, closing the doors.

## Your turn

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

## Sources

- Kubernetes documentation 1.38: Installing kubeadm, Creating a cluster with kubeadm, Container runtimes, Swap memory management, Service, kubeadm token, kubeadm reset, Logging architecture
- Kubernetes blog, 17 February 2022: Dockershim removal FAQ
- flannel README, github.com/flannel-io/flannel
