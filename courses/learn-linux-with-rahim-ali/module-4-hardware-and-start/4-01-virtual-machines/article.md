# A Computer Inside Your Computer

*An article to go with lesson 4.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Part four goes below the shell, into the kernel, the boot and the disks. Rahim opened it with virtual machines, and the order makes sense. Everything that follows in this part is easier to learn on a machine you can break and throw away. He had a second reason too, one that only an investigator would think of first. A virtual machine can be looked at from the outside.

## Fetch It with wget

Before any virtual machine there is an image of the system to install. Rahim downloaded his with wget. You give it a link, and the file lands in the folder you are in.

```
wget https://releases.ubuntu.com/26.04.1/SHA256SUMS
```

For a direct link it is quicker than a browser, and it works on a server that has no browser at all. The same care applies as on the day we first downloaded Ubuntu. Take files only from sites you trust, and compare the checksum before you use what arrived.

## Host, Guest and the Layer Between

He gave the class a few words first, and they are worth learning as a set.

| Word | Meaning |
|---|---|
| host | the real machine, the box on your desk |
| guest | the virtual machine that runs on it |
| hypervisor | the program that shares the host among its guests |
| KVM | the hypervisor inside the Linux kernel |
| QEMU | builds the guest's disks, screen and network cards |
| libvirt, virt-manager | the library that manages it all, and its window |

The KVM project describes itself in one line. "KVM (for Kernel-based Virtual Machine) is a full virtualization solution for Linux on x86 hardware containing virtualization extensions (Intel VT or AMD-V)" (KVM project, linux-kvm.org) [1]. The same page says its kernel part has been in mainline Linux "as of 2.6.20", and that it consists of `kvm.ko` plus a module for the processor, `kvm-intel.ko` or `kvm-amd.ko` [1]. The other half lives in QEMU, which the page names as the home of KVM's userspace component [1].

## Ask the Processor

That definition holds a condition. The processor has to offer the extensions, and the kernel can tell you whether it does.

```
grep -cE 'vmx|svm' /proc/cpuinfo
grep -m1 -oE 'vmx|svm' /proc/cpuinfo
grep -o '^kvm[a-z_]*' /proc/modules
```

`vmx` is Intel's flag, `svm` is AMD's. Our filming desk counted 48 processor threads, every one with `svm`, so it is an AMD machine. A count of zero means the feature is switched off in the firmware or missing altogether. The last line found `kvm` and `kvm_amd` loaded, the two modules the KVM page describes.

## Four Hypervisors, Four Makers

In class Rahim said KVM felt closest to the bare machine. That fits its design, since it is part of the kernel that already runs the machine. Some of his other comparisons have not aged well, and they need putting right.

VMware ESXi is not built on KVM. Even the encyclopaedia summary, which is a secondary source, describes it as a type-1 hypervisor that includes "vital OS components, such as a kernel" of its own (Wikipedia, VMware ESX) [2]. Hyper-V is Microsoft's own as well, "Microsoft's enterprise-grade hypervisor technology built into Windows Server and Windows" (Microsoft Learn, learn.microsoft.com) [3].

VirtualBox is the one people most often get wrong. It used to run guests partly in software, and many still think of it that way. Oracle's changelog for version 6.1.0, released on 10 December 2019, says it plainly. "Drop recompiler, i.e. running VMs now needs a CPU supporting hardware virtualization" (Oracle, VirtualBox changelog) [4]. So VirtualBox needs the very same `vmx` or `svm` flag. It is still a hypervisor of its own, separate from KVM.

## The Desk Is a Container

Above virtual machines he placed containers, Docker and its relatives, which work at the level of processes. The desk you see in the film happens to be one, and two commands prove the difference.

```
grep PRETTY /etc/os-release
uname -r
```

The files say Ubuntu 26.04. The kernel says 6.8, which is the kernel of the server underneath. A container brings its own files and programs and borrows the host's kernel. A virtual machine brings a whole computer, kernel included. That is why a container starts in about a second, and why the virtual machine is the safer place for anything you do not trust.

He also told the class that containers cannot show a display. This desktop runs inside one, so that part was wrong. What a container lacks is a kernel and hardware of its own. For malware, as he said, take a virtual machine.

## Forty Machines from One Script

Clicking through an installer forty times is no way to build a lab. His last point was that `virt-install` takes everything as options, so a short bash loop can make the lot.

```
for n in 1 2 3; do
  virt-install --name lab$n --memory 2048 --vcpus 2 \
    --disk size=20 --cdrom ubuntu.iso --osinfo detect=on,require=on --noautoconsole
done
```

The manual gives the units. `--memory` is "in MiB", and `size` under `--disk` is "size (in GiB) to use if creating new storage" (virt-manager project, virt-install(1)) [5]. `--noautoconsole` stops it from opening a console for each guest, so the loop carries on.

The `--osinfo` part is missing from the film, and the manual explains why it belongs there. virt-install tries to detect the system on the install media, and "if no OS is detected, we will fail in most common cases. This fatal error was added in 2022" [5]. With `detect=on,require=on` the script says so out loud. If detection fails on your image, `virt-install --osinfo list` gives the names your version accepts [5].

## Looking In from Outside

This is the gift to investigators. The host can save a guest's memory without anyone logging in to the guest.

```
sudo virsh dump --memory-only lab1 lab1-memory.elf
```

The virsh manual says that with `--memory-only` "the file is elf file, and will only include domain's memory and cpu common register value" (libvirt, virsh(1)) [6]. No program runs inside the guest to do it, which matters when the guest may be hostile. The film says nothing inside the guest is touched, and one detail belongs next to that. Unless you add `--live`, the guest is paused while the dump is written, since `--live` means "the domain continues to run until the core dump is complete, rather than pausing up front" [6]. Pausing is often what you want with a machine under suspicion. Note it in your record either way.

## Exercises

Allow twenty minutes.

1. Count the `vmx` or `svm` flags in `/proc/cpuinfo` on your machine.
2. Look for `kvm` in `/proc/modules`.
3. Compare `uname -r` with the release in `/etc/os-release`, on your machine and inside a container if you have one.
4. Install virt-manager with `sudo apt install virt-manager` and look at its first window.
5. Run `virt-install --osinfo list | grep -i ubuntu` and find the newest name it knows.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Inside a container, `uname -r` shows the host's kernel. Why?
   <details><summary>Answer</summary>A container shares the kernel of its host. Only the files and programs are its own.</details>
2. Which of these runs on KVM, Hyper-V, VMware ESXi, VirtualBox, or the guests of virt-manager on Linux?
   <details><summary>Answer</summary>The guests of virt-manager. The other three each bring a hypervisor of their own.</details>
3. You run `virsh dump --memory-only` without `--live`. What happens to the guest?
   <details><summary>Answer</summary>It is paused while its memory is written to the file, and nobody has to log in to it.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Host, guest, and a kernel in between. In the next lesson we open the kernel and look at its modules.

## References

1. KVM project, "Main Page," https://www.linux-kvm.org/page/Main_Page. Accessed 21 December 2026.
2. Wikipedia, "VMware ESX," page summary, revision of 14 December 2026, https://en.wikipedia.org/wiki/VMware_ESX. Accessed 21 December 2026.
3. Microsoft Learn, "Hyper-V overview," https://learn.microsoft.com/en-us/windows-server/virtualization/hyper-v/hyper-v-overview. Accessed 21 December 2026.
4. Oracle, "VirtualBox 6.1 Changelog," https://www.virtualbox.org/wiki/Changelog-6.1. Accessed 21 December 2026.
5. virt-manager project, "virt-install(1): provision new virtual machines," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/virt-install.1.html. Accessed 21 December 2026.
6. libvirt, "virsh(1): management user interface," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/virsh.1.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
