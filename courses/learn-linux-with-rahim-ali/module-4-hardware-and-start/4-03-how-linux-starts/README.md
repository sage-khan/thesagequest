# 4.3 How Linux starts

*From the first sector of the disk to systemd*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 4](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Before Linux

Rahim opened this class with a question. What happens between the power button and the login screen? The firmware comes first. It checks the hardware and looks for something to start.

![boot](images/boot-4.png)

He told the class where it looks.

> **On an old BIOS machine, the first 512 bytes of the disk say where to go next**  
> That sector is the MBR. A UEFI machine reads a small FAT partition instead and runs a program from it.

Our lab machine uses UEFI. You can check yours the same way.

![This folder only exists on a machine started by UEFI. The EFI partition, FAT, mounted on /boot/efi.](images/boot-02-uefi.png)

*This folder only exists on a machine started by UEFI. The EFI partition, FAT, mounted on /boot/efi.*

And there is the partition the firmware reads. Inside it, Ubuntu's two loaders.

![shimx64.efi runs first and checks what it starts. Then grubx64.efi, the menu.](images/boot-11-efi.png)

*shimx64.efi runs first and checks what it starts. Then grubx64.efi, the menu.*

## Kernel and initramfs

The boot loader's job is to put two files in memory. Both are in slash boot.

![The kernels are 17 MB each, one new and one old. The initramfs files take 41 MB each, more than the kernel. The short names are links, to the newest and to the one before.](images/boot-01-boot.png)

*The kernels are 17 MB each, one new and one old. The initramfs files take 41 MB each, more than the kernel. The short names are links, to the newest and to the one before.*

Next to each kernel sits its initramfs. And Rahim pointed out the links. When a new kernel arrives, only the link moves. He also explained the name of that file.

> **vmlinuz is the kernel, compressed**  
> vm comes from vmunix, a Unix kernel with virtual memory. The z at the end means compressed.

GRUB also tells the kernel where to find the rest.

![This is what GRUB handed the kernel, namely which file, which root partition, and read-only at first.](images/boot-04-cmdline.png)

*This is what GRUB handed the kernel, namely which file, which root partition, and read-only at first.*

So which of the two runs first? His notes say the initramfs. In fact it is the other way round.

> **GRUB puts both in memory. The kernel runs first**  
> It unpacks the initramfs into memory and runs the small init inside it. That init finds the real root and hands over.

The kernel unpacks the initramfs, and its small init mounts the real disk.

## Process number one

Then one program takes over, and everything else starts from it. Ask for process number one.

![Process number 1 is systemd.](images/boot-03-pid1.png)

*Process number 1 is systemd.*

On older systems it was called init. The name still works.

![The old name still works. It points to systemd.](images/boot-12-init.png)

*The old name still works. It points to systemd.*

The difference he stressed was speed.

> **The old init started services one after another. systemd starts them side by side**  
> Each service says what it needs first. Whatever does not wait for something else starts at once.

The command pstree shows the family tree.

![Every program on the machine hangs under systemd.](images/boot-09-pstree.png)

*Every program on the machine hangs under systemd.*

And systemd-analyze shows how long each part took.

![3 seconds in the kernel, 8 in the initramfs, 48 for the services. Our lab machine is slow, because its processor is emulated in software.](images/boot-07-analyze.png)

*3 seconds in the kernel, 8 in the initramfs, 48 for the services. Our lab machine is slow, because its processor is emulated in software.*

## The kernel's messages

In class, Rahim saved the kernel's messages to a file, to search them. He used sudo, and here is why.

![Ubuntu keeps the kernel's messages from ordinary users.](images/boot-05-dmesg.png)

*Ubuntu keeps the kernel's messages from ordinary users.*

A kernel setting decides it.

![1 means restricted. With sudo, dmesg works.](images/boot-13-restrict.png)

*1 means restricted. With sudo, dmesg works.*

There is a second way in.

![journalctl -k shows the same messages to members of the adm group. The first line names the Linux that is running.](images/boot-06-journal.png)

*journalctl -k shows the same messages to members of the adm group. The first line names the Linux that is running.*

These are the places to look.

**Where to look after a start**

| You type | It shows |
|---|---|
| ls -lh /boot | kernels and initramfs files |
| cat /proc/cmdline | what GRUB gave the kernel |
| ps -p 1 | the first program |
| systemd-analyze | how long each stage took |
| journalctl -k -b | the kernel's messages |
| sudo dmesg | the same, from the kernel |

And the last two.

## When did it start

The boot leaves a record, and an investigator reads it.

> **The journal remembers every start of the machine**  
> journalctl --list-boots lists them with the time of the first and last message. A restart at two in the morning that nobody planned is worth a question.

Firmware, boot loader, kernel, initramfs, systemd. Next, the boot menu itself.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find out if your machine started with UEFI or BIOS.
2. List /boot and find the newest kernel.
3. Read /proc/cmdline and find the root partition.
4. Run systemd-analyze. Which stage took longest?
5. Read the first ten kernel messages of this start.

## Check yourself

1. GRUB has loaded the kernel and the initramfs. Which one runs first?

   - the initramfs
   - the kernel
   - systemd
   - the firmware again

   <details><summary>Answer</summary>the kernel. The kernel starts, unpacks the initramfs, and runs the small init inside it.</details>

2. An ordinary user on Ubuntu types this. What happens?

   ```
   dmesg
   ```

   - the kernel's messages appear
   - Operation not permitted
   - it asks for a password
   - nothing at all

   <details><summary>Answer</summary>Operation not permitted. dmesg_restrict is 1. Use sudo dmesg, or journalctl -k if you are in the adm group.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man bootup, systemd-analyze, dmesg (Ubuntu manpages)
- docs.kernel.org: initramfs, initrd, sysctl kernel
- shim README (rhboot/shim)
- Wikipedia: vmlinux

---

Previous: [4.2 Kernel modules and drivers](../../module-4-hardware-and-start/4-02-kernel-modules-and-drivers/) · Next: [4.4 GRUB, the boot menu](../../module-4-hardware-and-start/4-04-grub-the-boot-menu/)
