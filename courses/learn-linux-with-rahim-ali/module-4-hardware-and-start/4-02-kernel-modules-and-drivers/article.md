# The Kernel Takes Plug-ins

*An article to go with lesson 4.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim began this class in a folder that is not really there. From `/proc` he went on to drivers, the code that lets the kernel talk to a keyboard, a disk or a network card, and to the commands that load and remove them. Along the way he made a point for investigators that I have never forgotten, about what is lost the moment a machine is switched off.

## A Folder That Is Not on the Disk

`lscpu` reads much of its answer from `/proc`, and you can read the same files yourself.

```
cat /proc/uptime
grep -m1 "model name" /proc/cpuinfo
head -2 /proc/meminfo
ls -l /proc/uptime
```

The first line gives the seconds since the machine started. The next two give the processor and the memory. The last one is the surprise, since the file is zero bytes long. Nothing in it is stored anywhere. The kernel's documentation calls proc a file system that "acts as an interface to internal data structures in the kernel" (Linux kernel documentation, The /proc Filesystem) [1]. The kernel writes the answer at the moment you ask.

Hence Rahim's warning. An investigator who pulls the plug first loses all of it, the running processes, the open connections, the loaded modules. That list is worth capturing before anything else is done to a live machine.

## Drivers as Modules

He compared modules to plug-ins, each one able to call the next. On Linux most drivers come as modules that the kernel loads when a device needs them, and a few are built in. `lsmod` lists the loaded ones, and its manual is modest about what it does. It "is a trivial program which nicely formats the contents of the /proc/modules" (kmod, lsmod(8)) [2].

```
lsmod | head
lsmod | wc -l
uname -r
```

Each line gives a module, its size in bytes, how many others use it, and their names. On our lab machine `snd` had six users, and a module in use cannot be removed until they let go. The count came to 56 lines, a header and 55 modules, on kernel 7.0.

Two of his sentences need an update. His notes said modules could be written in Bash. They are written in C, and since Linux 6.1 also in Rust. The release notes for 6.1, which came out on 11 December 2022, say it "includes initial support for the Rust programming language" (Kernel Newbies, Linux 6.1) [3]. He also said layered drivers set Linux apart from Windows. Windows layers its drivers as well, and Microsoft's documentation calls the chain "the driver stack for the request" (Microsoft Learn, Driver stacks) [4].

## A Keyboard in Three Parts

His example was a USB keyboard, and the lab machine shows the chain.

```
lsmod | grep hid
```

`usbhid` talks to the USB device. `hid` and `hid_generic` turn its signals into key presses the rest of the system understands. In the list, `hid` shows `usbhid` and `hid_generic` among its users. His manual said `usbhid` is built into the kernel, and on this Ubuntu kernel it is a loadable module instead.

## Where Modules Live

`modinfo` describes one module and names its file.

```
modinfo usbhid | head -3
ls /lib/modules/$(uname -r)/kernel/drivers/hid/usbhid/
find /lib/modules/$(uname -r) -name '*.ko*' | wc -l
```

The modinfo manual says it "extracts information from the Linux Kernel modules given on the command line" (kmod, modinfo(8)) [5]. Rahim taught that a module file always ends in `.ko`, a kernel object. On Ubuntu today the file ends in `.ko.zst`, the same object compressed. Next to `usbhid` sit two smaller drivers, `usbkbd` and `usbmouse`. On the lab machine the count of module files came to 6,903. Only the few in use are loaded.

## Removing and Loading

In class a student tried to take the USB driver out.

```
rmmod usbhid
```

The answer was "Operation not permitted", and the lab machine says the same to an ordinary user. Changing the running kernel needs root. With sudo it would work, and the keyboard would stop. The file itself stays on the disk, because removing a module only unloads it.

For loading, his manual used `insmod`, which fails unless you give the full path of the file. The insmod manual itself steers you away. It is "a trivial program to insert a module into the kernel. Most users will want to use modprobe(8) instead" (kmod, insmod(8)) [6]. `modprobe` finds the file on its own and loads whatever the module depends on, and `-n` shows what it would do without doing it.

```
modprobe -n -v dummy
sudo modprobe dummy
lsmod | grep dummy
sudo modprobe -r dummy
```

The first line prints the `insmod` command modprobe would run, file path and all, and changes nothing. For removal the manual says that with `-r`, "if the modules it depends on are also unused, modprobe will try to remove them too" (kmod, modprobe(8)) [7]. So prefer modprobe in both directions. The rmmod manual gives the same advice, that most users will want `modprobe -r` "since it removes unused dependent modules as well" (kmod, rmmod(8)) [8].

| You type | It does |
|---|---|
| `lsmod` | lists loaded modules, from /proc/modules |
| `modinfo usbhid` | file, licence, description, options |
| `sudo modprobe dummy` | loads it with everything it needs |
| `sudo modprobe -r dummy` | removes it and what it no longer needs |
| `sudo insmod FILE` | loads one file, nothing else |
| `sudo rmmod dummy` | removes one module, nothing else |

## Who Rang the Bell

A device gets the processor's attention by raising an interrupt, and the kernel keeps count.

```
head -5 /proc/interrupts
lspci
```

Each line of `/proc/interrupts` gives the interrupt's number, a count for each processor and the driver that uses it. On the lab machine interrupt 0, the timer, had interrupted the first processor 376 times since start. Read it twice a few seconds apart and you can see which devices are busy. `lspci` lists the hardware the drivers are loaded for. Our lab machine is itself virtual, so QEMU and Red Hat's virtual devices show up in the list, a small reminder of the last lesson.

He stopped short of the mechanics of interrupts, which go beyond this course, and so do I.

## Exercises

Allow twenty minutes.

1. Count the loaded modules on your machine with `lsmod | wc -l`.
2. Find the module with the most users, and name them.
3. Run `modinfo` on `usbhid` or another module and find its file.
4. Dry-run `modprobe -n -v dummy`, then load it and remove it with sudo.
5. Read `/proc/interrupts` twice, a minute apart, and see which counts grew.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. An ordinary user types `rmmod usbhid`. What happens?
   <details><summary>Answer</summary>Operation not permitted. Changing the kernel needs root, and even with sudo rmmod only unloads, the file stays.</details>
2. Why use modprobe rather than insmod?
   <details><summary>Answer</summary>insmod takes one file. modprobe looks up what the module depends on and loads that too, and it removes unused dependencies on the way out.</details>
3. `ls -l /proc/uptime` shows a size of zero. Is the file empty?
   <details><summary>Answer</summary>No. Nothing in /proc is stored on a disk. The kernel writes the answer when you read it.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. List with lsmod, read with modinfo, load with modprobe. In the next lesson we follow a Linux machine from the power button to the login screen.

## References

1. Linux kernel documentation, "The /proc Filesystem," https://docs.kernel.org/filesystems/proc.html. Accessed 21 December 2026.
2. kmod, "lsmod(8): Show the status of modules in the Linux Kernel," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/lsmod.8.html. Accessed 21 December 2026.
3. Kernel Newbies, "Linux 6.1," https://kernelnewbies.org/Linux_6.1. Accessed 21 December 2026.
4. Microsoft Learn, "Driver stacks," https://learn.microsoft.com/en-us/windows-hardware/drivers/gettingstarted/driver-stacks. Accessed 21 December 2026.
5. kmod, "modinfo(8): Show information about a Linux Kernel module," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/modinfo.8.html. Accessed 21 December 2026.
6. kmod, "insmod(8): Simple program to insert a module into the Linux Kernel," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/insmod.8.html. Accessed 21 December 2026.
7. kmod, "modprobe(8): Add and remove modules from the Linux Kernel," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/modprobe.8.html. Accessed 21 December 2026.
8. kmod, "rmmod(8): Simple program to remove a module from the Linux Kernel," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man8/rmmod.8.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
