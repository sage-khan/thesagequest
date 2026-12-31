# 10.9 Memory, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps need a virtual machine and its host, so we did not run them on our laptop. They describe what the lesson showed.

1. In the VM, `python3 -c "import time; note = 'locker code ' + str(4700 + 11); time.sleep(1800)" &` holds the text "locker code 4711" only in memory, since the command line itself says 4700 + 11. `grep -r 'locker code 4711' ~ /tmp` finds nothing.
2. On the host, `virsh qemu-monitor-command <vm> --hmp 'dump-guest-memory /tmp/lab.elf'`, or the same command in the QEMU monitor, writes an ELF file the size of the VM's memory. `sha256sum /tmp/lab.elf` at once, before any tool reads it.
3. `vol -q -f lab.elf banners.Banners` prints one or more lines beginning "Linux version", with the exact kernel version and build, for instance an Ubuntu kernel ending in `-generic`.
4. Volatility needs a symbol table made for exactly that kernel. Without one, `linux.pslist.PsList` says the image is valid and then that "A symbol table requirement was not fulfilled". Look for a matching table, or build one with dwarf2json from the kernel's debug symbols, before you plan the case around it.
5. `grep -obUa 'locker code 4711' lab.elf` prints one or more byte offsets. Note each one. Several hits are normal, since the text can sit in the program's memory and in copies the system made.
