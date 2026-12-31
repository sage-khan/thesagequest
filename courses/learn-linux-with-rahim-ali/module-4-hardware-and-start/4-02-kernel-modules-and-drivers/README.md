# 4.2 Kernel modules and drivers

*Load a driver, remove it, and watch what happens*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 4](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cd
```

## The kernel's window

Rahim opened this class in slash proc. lscpu reads much of its answer from there. The time since start, in seconds. Then the processor, and the memory.

```bash
cat /proc/uptime
grep -m1 "model name" /proc/cpuinfo
head -2 /proc/meminfo
```

And the file is empty. Zero bytes. The kernel writes the answer at the moment you read it.

```bash
ls -l /proc/uptime
```

He made a point for investigators here.

> **/proc is the kernel talking, and it is gone at shutdown**  
> Nothing in it is stored on the disk. An investigator who switches the machine off first loses all of it.

## Drivers as modules

Then he turned to drivers. Rahim compared modules to plug-ins, each one calling the next.

> **In Linux, a driver is usually a module the kernel loads when a device needs it**  
> Modules are written in C, and since Linux 6.1 also in Rust. Windows passes requests down a stack of drivers too.

Our lab machine lists them with lsmod.

![Each loaded module, its size in bytes, and how many others use it. snd counts six users. Until they are gone, it cannot be removed.](images/mod-01-lsmod.png)

*Each loaded module, its size in bytes, and how many others use it. snd counts six users. Until they are gone, it cannot be removed.*

The last column says who depends on whom. Count them, and ask which kernel is running.

![56 lines, i.e. a header and 55 loaded modules, on kernel 7.0.](images/mod-02-count.png)

*56 lines, i.e. a header and 55 loaded modules, on kernel 7.0.*

His example was a keyboard. One module talks to the USB device.

![hid](images/hid-3.png)

Two more decide what a key press means. And the list of loaded modules shows the chain. Here it is on the machine.

![hid, used by usbhid and hid_generic.](images/mod-13-hid.png)

*hid, used by usbhid and hid_generic.*

## Where modules live

modinfo tells you about one module, and where its file is.

![The file behind the module. It ends in .ko.zst, which marks a compressed kernel object.](images/mod-03-usbhid.png)

*The file behind the module. It ends in .ko.zst, which marks a compressed kernel object.*

Rahim said a module file always ends in dot k o. On Ubuntu today it is compressed as well.

![usbhid, with two smaller drivers beside it, usbkbd and usbmouse.](images/mod-14-dir.png)

*usbhid, with two smaller drivers beside it, usbkbd and usbmouse.*

The folder holds every driver this kernel could need.

![6,903 module files on the disk. Only the ones in use are loaded.](images/mod-09-ko.png)

*6,903 module files on the disk. Only the ones in use are loaded.*

## Removing and loading

In class, someone tried to remove the USB driver.

![As in his class, it says "Operation not permitted". Only root may change the kernel.](images/mod-05-rmmod.png)

*As in his class, it says "Operation not permitted". Only root may change the kernel.*

With sudo it would work. Removing a module unloads it. The file stays on the disk. To load one, his manual uses insmod, and it fails without the full path. modprobe finds the file itself. Minus n tries it without doing it.

![modprobe found the file and its options, and shows the insmod it would run.](images/mod-07-dryrun.png)

*modprobe found the file and its options, and shows the insmod it would run.*

Here are the six commands side by side.

**Six commands for modules**

| You type | It does |
|---|---|
| lsmod | lists loaded modules, from /proc/modules |
| modinfo usbhid | file, licence, description, options |
| sudo modprobe dummy | loads it with everything it needs |
| sudo modprobe -r dummy | removes it and what it no longer needs |
| sudo insmod FILE | loads one file, nothing else |
| sudo rmmod dummy | removes one module, nothing else |

Prefer modprobe in both directions. It brings and takes away what a module depends on.

## Interrupts and devices

Rahim also showed how a device gets the processor's attention. It raises an interrupt.

![Interrupt 0, the timer, has interrupted the first processor 376 times since start. Each line gives the number, a count per processor, and who uses it.](images/mod-10-interrupts.png)

*Interrupt 0, the timer, has interrupted the first processor 376 times since start. Each line gives the number, a count per processor, and who uses it.*

The kernel counts them per processor. And lspci lists the hardware that drivers are loaded for.

![The hardware this machine sees. It is a virtual machine, so QEMU and Red Hat's virtual devices show up.](images/mod-11-lspci.png)

*The hardware this machine sees. It is a virtual machine, so QEMU and Red Hat's virtual devices show up.*

List with lsmod, read with modinfo, load with modprobe. Next, how Linux starts.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Count the loaded modules on your machine.
2. Find which modules use snd, or another busy one.
3. Run modinfo on a module and find its file.
4. Dry-run modprobe on dummy, then load it and remove it with sudo.
5. Read /proc/interrupts twice and see which counts grow.

## Check yourself

1. An ordinary user types this. What happens?

   ```
   rmmod usbhid
   ```

   - the keyboard stops at once
   - Operation not permitted
   - the module file is deleted
   - it asks to reboot

   <details><summary>Answer</summary>Operation not permitted. Changing the kernel needs root. Even with sudo, rmmod only unloads, the file stays.</details>

2. Why use modprobe rather than insmod?

   - it is faster
   - it loads the modules a module needs
   - it works without root
   - it compiles the module

   <details><summary>Answer</summary>it loads the modules a module needs. insmod takes one file. modprobe looks up what that module depends on and loads it too.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man lsmod, modprobe, modinfo, insmod, rmmod, depmod (Ubuntu manpages)
- docs.kernel.org: The /proc filesystem; Rust
- kernelnewbies: Linux 6.1
- Microsoft Learn: Driver stacks

---

Previous: [4.1 Virtual machines](../../module-4-hardware-and-start/4-01-virtual-machines/) · Next: [4.3 How Linux starts](../../module-4-hardware-and-start/4-03-how-linux-starts/)
