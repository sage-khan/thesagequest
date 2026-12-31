# The Join Token Is a Password

*An article to go with lesson 8.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

On his seventh day Rahim built a real cluster with his class. One machine became the control plane and the others joined it, with kubeadm and the flannel network. His notes kept every step, from Docker and the docker group through swapoff and a Google package source to kubeadm init and join. We built the same thing on our lab machine, Ubuntu 26.04.1, as a cluster of one, so that a single virtual machine is enough to follow. Four steps of his notes have changed since 2022, and the cluster added a few doors a single server does not have.

## Three Programs

| Program | What it does |
|---|---|
| kubeadm | builds the cluster, once |
| kubelet | runs on every machine and starts the containers |
| kubectl | the command you type to ask the cluster |

Kubernetes asks for "2 GB or more of RAM per machine" and "2 CPUs or more for control plane machines" (Kubernetes, Installing kubeadm) [1]. Our machine had six cores and 5.3 GiB.

## Why Swap Goes Off

```
swapon --show; free -h | head -2
sudo swapoff -a
```

The machine had a 4 GB swap file, /swap.img, and after swapoff the list was empty. His reason was that Kubernetes uses up all memory and swap, and that on Linux the kernel treats the two as one. The documentation gives another. "The default behavior of a kubelet is to fail to start if swap memory is detected on a node" (Kubernetes, Installing kubeadm) [1]. The kubelet can be told to tolerate swap with `failSwapOn: false`, and even then its default behaviour, NoSwap, means "your workloads don't use any swap" (Kubernetes, Swap memory management) [2]. swapoff -a lasts until the next restart. To keep it off, the same page says to disable swap "in config files like /etc/fstab" [1].

## containerd, Not Docker

His class installed Docker and wrote /etc/docker/daemon.json for Kubernetes. That step has gone. The Kubernetes 1.24 release "actually removed the dockershim" (Kubernetes, Dockershim Removal FAQ) [3], the piece that let the kubelet talk to Docker. The kubelet now talks to containerd or CRI-O directly. Images built with Docker still run, since they are standard images.

```
grep -n 'SystemdCgroup' /etc/containerd/config.toml
systemctl is-active containerd
sysctl net.ipv4.ip_forward
```

The lab showed `SystemdCgroup = true` on line 109, containerd active, and packet forwarding on. Both settings come from the guide on container runtimes, which sets SystemdCgroup for runc and asks for net.ipv4.ip_forward set to 1. It also warns that "if you use cgroup v2, use the systemd cgroup driver instead of cgroupfs" (Kubernetes, Container Runtimes) [4]. Our lab machine runs cgroup v2, as the memory.max file in lesson 8.1 showed, so systemd it is, on both sides.

## A New Package Source

His notes added Google's package site with apt-key. Both are gone. The old repositories were frozen in September 2023, and every Kubernetes version now has its own repository on pkgs.k8s.io (Kubernetes, Legacy Package Repositories) [5]. The key goes in /etc/apt/keyrings, as in lesson 5.3.

```
deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.38/deb/ /
```

His notes also fetched files with `curl -o URL file`, which has the arguments the wrong way round. curl's `-o` takes the file, as in `curl -o file URL` (curl, curl(1)) [6].

```
sudo apt install kubeadm kubelet kubectl
sudo apt-mark hold kubeadm kubelet kubectl
```

apt-mark showhold then listed all three, and kubeadm said v1.38.0. Held, a routine upgrade cannot change the cluster's version behind your back.

## The Cluster Comes Up

```
sudo kubeadm init --pod-network-cidr=10.244.0.0/16
```

The log ended with "Your Kubernetes control-plane has initialized successfully!" It also printed a join command for other machines, with a token in it. We kept that line off the screen, and so should you. A bootstrap token has the form abcdef.0123456789abcdef, and while the first part is public, "the second part is the 'Token Secret' and should only be shared with trusted parties" (Kubernetes, Authenticating with Bootstrap Tokens) [7]. Anyone holding it can add a machine to your cluster. "kubeadm init creates an initial token with a 24-hour TTL" (Kubernetes, kubeadm token) [8], so treat it like a password with a short life.

init wrote one more file worth guarding. /etc/kubernetes/admin.conf was 5,633 bytes, mode -rw-------, owned by root, and we copied it to ~/.kube/config for kubectl. The kubeadm guide explains what it holds. Its certificate is in a group "bound to the built-in cluster-admin ClusterRole," and the guide says "Do not share the admin.conf file with anyone" (Kubernetes, Creating a cluster with kubeadm) [9]. A copy of that file is full control of the cluster from any machine that can reach it.

```
kubectl get nodes
kubectl apply -f https://github.com/flannel-io/flannel/releases/latest/download/kube-flannel.yml
kubectl get nodes; kubectl get pods -n kube-flannel
```

The node said NotReady at first, since no pod network existed yet. flannel's README gives the manifest from its latest release and the default pod network 10.244.0.0/16 (flannel, README) [10]. Within a minute its pod was Running, 42 seconds old, and the node was Ready. flannel itself runs inside the cluster it connects.

## A Service You Can Reach

```
kubectl create deployment web --image=nginx:alpine
kubectl expose deployment web --type=NodePort --port=80
kubectl get svc web
```

The service got the type NodePort and the port 32246. The documentation explains both numbers. The control plane allocates a port "from a range specified by --service-node-port-range flag (default: 30000-32767)," and "each node proxies that port (the same port number on every Node) into your Service" (Kubernetes, Service) [11]. So a NodePort opens a door on every machine of the cluster at once. A wget to the machine's own address on 32246 brought back "Welcome to nginx!"

## What the Cluster Remembers

```
kubectl get events --sort-by=.lastTimestamp | tail -6
sudo ls /var/log/pods
kubectl logs deploy/web --tail=2
```

In order, the events told the pod's short life, Scheduled, SuccessfulCreate, Pulling, Pulled, Created, Started. Pod logs sat on the node under /var/log/pods, one folder per pod, and the last line showed our wget, from 10.244.0.1, the node's own address on the pod network.

For an investigation, timing matters here more than anywhere. The API server keeps events for one hour by default, `--event-ttl duration Default: 1h0m0s` (Kubernetes, kube-apiserver) [12]. Logs last a little longer, though not much. "If a container restarts, the kubelet keeps one terminated container with its logs. If a pod is evicted from the node, all corresponding containers are also evicted, along with their logs" (Kubernetes, Logging Architecture) [13]. Copy events and logs to a file before anyone restarts or deletes anything.

When we were done, we ran kubeadm reset, removed the packages and ~/.kube, turned swap back on and locked sudo. Two traces stayed, and the final screen shows them. /etc/kubernetes still held its pki folder, and packet forwarding was still on. kubeadm's own page warns that reset "does not clean any iptables, nftables or IPVS rules," nor /etc/cni/net.d, nor $HOME/.kube (Kubernetes, kubeadm reset) [14]. On a machine you mean to reuse, clean those by hand and set net.ipv4.ip_forward back to 0.

## Exercises

Allow an hour, in a virtual machine with 2 processors and 2 GB of memory or more.

1. Turn swap off, set up containerd with the systemd cgroup driver, and install kubeadm, kubelet and kubectl from pkgs.k8s.io.
2. Run kubeadm init, apply flannel, and wait for the node to be Ready.
3. Run nginx behind a NodePort and open it from the machine.
4. Save the events and the pod's logs to a file, then reset the cluster and clean what reset leaves.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why do we turn swap off for kubeadm?
   <details><summary>Answer</summary>Unless told to tolerate swap, the kubelet refuses to start while swap is on.</details>
2. Who should see the kubeadm join token?
   <details><summary>Answer</summary>Only the people adding machines, and only for a short time. It expires after 24 hours by default.</details>
3. A pod was evicted an hour ago. Where are its logs?
   <details><summary>Answer</summary>Gone with it, and its events have most likely expired too. That is why you collect them first.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His cluster day still has the right shape, swap, runtime, packages, init, network, join, with four of its steps updated for today. A cluster has more doors than a single machine, the join token, admin.conf and every NodePort among them. In the next lesson we close the doors.

## References

1. Kubernetes, "Installing kubeadm," Kubernetes Documentation, https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/install-kubeadm/. Accessed 22 December 2026.
2. Kubernetes, "Swap memory management," Kubernetes Documentation, https://kubernetes.io/docs/concepts/cluster-administration/swap-memory-management/. Accessed 22 December 2026.
3. Kubernetes, 17 February 2022, "Updated: Dockershim Removal FAQ," Kubernetes Blog, https://kubernetes.io/blog/2022/02/17/dockershim-faq/. Accessed 22 December 2026.
4. Kubernetes, "Container Runtimes," Kubernetes Documentation, https://kubernetes.io/docs/setup/production-environment/container-runtimes/. Accessed 22 December 2026.
5. Kubernetes, 31 August 2023, "Kubernetes Legacy Package Repositories Will Be Frozen On September 13, 2023," Kubernetes Blog, https://kubernetes.io/blog/2023/08/31/legacy-package-repository-deprecation/. Accessed 22 December 2026.
6. curl project, "curl(1): transfer a URL," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/curl.1.html. Accessed 22 December 2026.
7. Kubernetes, "Authenticating with Bootstrap Tokens," Kubernetes Documentation, https://kubernetes.io/docs/reference/access-authn-authz/bootstrap-tokens/. Accessed 22 December 2026.
8. Kubernetes, "kubeadm token," Kubernetes Documentation, https://kubernetes.io/docs/reference/setup-tools/kubeadm/kubeadm-token/. Accessed 22 December 2026.
9. Kubernetes, "Creating a cluster with kubeadm," Kubernetes Documentation, https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/create-cluster-kubeadm/. Accessed 22 December 2026.
10. flannel project, "flannel README," GitHub, https://github.com/flannel-io/flannel. Accessed 22 December 2026.
11. Kubernetes, "Service," Kubernetes Documentation, https://kubernetes.io/docs/concepts/services-networking/service/. Accessed 22 December 2026.
12. Kubernetes, "kube-apiserver," Kubernetes Documentation, https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver/. Accessed 22 December 2026.
13. Kubernetes, "Logging Architecture," Kubernetes Documentation, https://kubernetes.io/docs/concepts/cluster-administration/logging/. Accessed 22 December 2026.
14. Kubernetes, "kubeadm reset," Kubernetes Documentation, https://kubernetes.io/docs/reference/setup-tools/kubeadm/kubeadm-reset/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
