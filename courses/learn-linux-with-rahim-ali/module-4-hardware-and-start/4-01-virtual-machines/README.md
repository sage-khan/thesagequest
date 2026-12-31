# 4.1 Virtual machines

*A whole computer inside your computer, and why the kernel matters*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 4](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cd
```

## Getting the image

Before a virtual machine, you need an image of the system to install. Rahim downloaded his with wget. You give it the link, and the file arrives in the folder you are in.

> **Give wget the link, and the file lands in this folder**  
> Faster than the browser for a direct link. Only from sites you trust, and check the checksum afterwards, as in the lesson on downloading Ubuntu.

## The words

He gave the class a few words first. The real machine is the host. The virtual machine running on it is the guest.

**His words for it**

| Word | Meaning |
|---|---|
| host | the real machine, the box on your desk |
| guest | the virtual machine that runs on it |
| hypervisor | the program that shares the host among the guests |
| KVM | the hypervisor inside the Linux kernel |
| QEMU | makes the guest's disks, screen and network cards |
| libvirt, virt-manager | the library that manages it all, and its window |

Between them sits the hypervisor. On Linux that is KVM, inside the kernel itself. QEMU builds the guest's devices, while libvirt and virt manager run the whole setup.

## Can your processor do it

The first check he asked for was the processor. Hardware virtualization shows as a flag, v m x on Intel, s v m on AMD.

```bash
grep -cE 'vmx|svm' /proc/cpuinfo
grep -m1 -oE 'vmx|svm' /proc/cpuinfo
```

Forty eight threads, all with s v m. This is an AMD processor. A count of zero means it is switched off in the firmware, or missing.

**Can this processor do it?**

| Flag | Means |
|---|---|
| vmx | Intel VT-x |
| svm | AMD-V |
| count 0 | switched off in the firmware, or not there |

And the kernel has KVM loaded, with its AMD part.

```bash
grep -o '^kvm[a-z_]*' /proc/modules
```

## KVM and the others

In class he said KVM felt closest to the bare machine, and that fits its design. It is part of the kernel. Some of his comparisons need correcting. VMware and Hyper-V each have a hypervisor of their own, so they are not built on KVM. VirtualBox has needed the same processor flag since twenty nineteen.

**Four hypervisors, four makers**

| Product | What it is |
|---|---|
| KVM | part of the Linux kernel since 2.6.20 |
| VirtualBox | Oracle's own. Needs the processor's virtualization since 2019 |
| VMware ESXi | VMware's own, with a kernel of its own |
| Hyper-V | Microsoft's own, built into Windows |

## Containers

Above virtual machines he placed containers, Docker and the like, working at the level of processes. Here is a fact that shows the difference. The desk you are watching is a container.

```bash
grep PRETTY /etc/os-release
uname -r
```

The files say Ubuntu twenty six oh four. The kernel is six point eight, the kernel of the host underneath. A container shares the host's kernel.

![vmct](images/vmct-3.png)

Side by side. A virtual machine stacks a whole computer on the host, with its own kernel. A container keeps only its own files and programs, and borrows the host's kernel. That is why a container starts in a second, and why a virtual machine is the safer place for anything you do not trust.

> **A container shares the host's kernel. A VM brings its own**  
> That is why containers start in a second and use little memory, and why a VM is the safer place for anything you do not trust.

He also said containers cannot show a display, yet this desktop runs in a container. What a container lacks is hardware and a kernel of its own, so for malware, as he said, take a virtual machine.

## Many machines at once

His last point. Clicking through an installer forty times is no way to build forty machines. virt install takes everything as options, so a bash script with a loop can make them all.

**Many machines from one script**

| Option of virt-install | Sets |
|---|---|
| --name | the guest's name |
| --memory 2048 | memory in MiB |
| --vcpus 2 | processors |
| --disk size=20 | a new disk, in GiB |
| --cdrom ubuntu.iso | the installer to start from |

## Evidence from the outside

Virtual machines give investigators a gift. You can look at one without stepping inside.

> **A virtual machine can be captured from outside, memory and all**  
> The host can save the guest's memory with virsh dump --memory-only and copy its disk, without logging in to it. Nothing inside the guest changes, though it pauses while its memory is written unless --live is given.

Host, guest, and a kernel in between. Next, kernel modules and drivers.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Count the vmx or svm flags on your machine.
2. Look for kvm in /proc/modules.
3. Compare uname -r with the release in /etc/os-release, on your machine and in a container if you have one.
4. Install virt-manager and look at its first window.

## Check yourself

1. Inside a container, uname -r shows the host's kernel. Why?

   - it copies the kernel
   - containers share the host's kernel
   - uname is broken
   - it is a VM after all

   <details><summary>Answer</summary>containers share the host's kernel. Only the files and programs are the container's own.</details>

2. Which of these is built on KVM?

   - Hyper-V
   - VMware ESXi
   - virt-manager guests on Linux
   - VirtualBox

   <details><summary>Answer</summary>virt-manager guests on Linux. The other three each bring a hypervisor of their own.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- Rahim's case study [Nextcloud server](../../rahim-ali/case-studies.md#nextcloud-server)

## Sources

- linux-kvm.org main page
- Microsoft Learn: Hyper-V overview
- VirtualBox 6.1 changelog
- Wikipedia: VMware ESXi (summary)
- man virt-install

---

Previous: [3.10 A case study with real data](../../module-3-software-and-scripts/3-10-a-case-study-with-real-data/) · Next: [4.2 Kernel modules and drivers](../../module-4-hardware-and-start/4-02-kernel-modules-and-drivers/)
