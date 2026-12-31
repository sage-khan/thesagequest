# 0.1 Three ways to try Linux, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These tasks are about your own computer, so there is no single right number. Here is what a good answer looks like.

1. Settings, System, About lists "Installed RAM", for instance 16.0 GB. File Explorer, This PC, shows the free space under drive C. On Linux, `free -h` gives the memory in the line `Mem:`, column `total`, and `df -h` gives the free space of each file system in the column `Avail`; the line that ends in `/` is the system disk.
2. A sound answer names the reason in your situation. "Stick, because this laptop is my only computer and I want to try Linux before I change anything." "Virtual machine, because I have 16 GB of memory and want to break things safely." "Install, because this is a spare laptop with nothing on it."
3. Check the size printed on the stick or shown in File Explorer, and copy anything you still need off it now. A stick sold as 8 GB shows about 7.4 GB, because makers count a gigabyte as a thousand million bytes and Windows counts in powers of 1024.
4. "Virtualization: Enabled" means a virtual machine can use the processor's support for it. If it says Disabled, the setting is in the firmware, often called Intel VT-x, Intel Virtualization Technology, AMD-V or SVM, and lesson 0.6 shows how to reach the firmware.
5. Any honest sentence is right, as long as it is specific enough to check later. "Run my own web server at home" can be checked; "learn Linux" cannot.
