# 4.1 Virtual machines, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 3 on an Ubuntu 24.04 laptop with an Intel processor. virt-manager was not installed there, so answers 4 and 5 say what you should see.

1. `grep -c -wE 'vmx|svm' /proc/cpuinfo` counts lines, not processors, and on ours it printed 32 for 16 logical processors. Newer kernels add a second line, `vmx flags`, for every processor. `grep -wE 'vmx|svm' /proc/cpuinfo | grep -c ^flags` counts each processor once. `vmx` is Intel's flag, `svm` AMD's; no line at all means no support, or support switched off in the firmware.
2. `grep ^kvm /proc/modules` printed `kvm_intel` and `kvm`, with `kvm` used by `kvm_intel`. On AMD the second one is `kvm_amd`.
3. On a normal install, `uname -r` and the release in `/etc/os-release` belong together, for instance a 7.0 kernel on 24.04 with the hardware enablement kernel. In a container they need not match, since the container reads its own `/etc/os-release` and borrows the host's kernel; on the course desk the files said 26.04 and the kernel 6.8.
4. The first window lists the connection `QEMU/KVM` and no machines yet. If it says it cannot connect, log out and in again so that your account joins the group `libvirt`.
5. `virt-install --osinfo list | grep -i ubuntu` lists names such as `ubuntu24.04` and `ubuntu25.10`. If the newest release is missing, the osinfo database is older than the release; choose the newest name it knows or `--osinfo detect=on`.
