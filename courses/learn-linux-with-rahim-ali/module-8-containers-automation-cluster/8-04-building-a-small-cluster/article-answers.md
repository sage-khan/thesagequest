# 8.4 Building a small cluster, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps build a cluster in a virtual machine, so we did not run them on our laptop. They describe what the lesson's machine showed.

1. `sudo swapoff -a` and the swap line commented out in `/etc/fstab`; containerd's `config.toml` with `SystemdCgroup = true`; the Kubernetes key and source from `pkgs.k8s.io` for one minor version, then `sudo apt install kubeadm kubelet kubectl` and `sudo apt-mark hold` on all three, so an upgrade does not move them by itself.
2. `sudo kubeadm init --pod-network-cidr=10.244.0.0/16`, copy `admin.conf` to `~/.kube/config`, apply the flannel manifest, then `kubectl get nodes -w` until the node shows Ready. On one node, remove the control-plane taint so pods may run there.
3. `kubectl create deployment web --image=nginx`, `kubectl expose deployment web --port=80 --type=NodePort`, then `kubectl get svc web` shows a port between 30000 and 32767, and `curl http://localhost:<port>` returns the nginx page.
4. `kubectl get events --sort-by=.metadata.creationTimestamp > case.txt` and `kubectl logs deploy/web >> case.txt`, soon, since events last one hour by default. Then `sudo kubeadm reset`. It leaves `/etc/cni/net.d`, the firewall rules, `~/.kube` and packet forwarding switched on; remove the folders by hand and set `net.ipv4.ip_forward` back to 0.
