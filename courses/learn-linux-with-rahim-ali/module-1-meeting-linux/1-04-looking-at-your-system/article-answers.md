# 1.4 Looking at your own system, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. Compare the three load averages of `uptime` with the number from `nproc`. On our laptop `nproc` printed 16, so a load below 16 means the cores were not all kept busy. A load near or above the number of cores for the 15-minute value means a busy machine.
2. `uname -r` gives the kernel version, and `lsb_release -a` prints Distributor ID, Description, Release and Codename. Ours said `noble` for 24.04; 26.04 is `resolute`.
3. In `free -h`, read the column `available`. In `df -h`, the line ending in `/` gives the used percentage under `Use%`.
4. `sleep 100` holds the prompt. Ctrl+C sends it the interrupt signal and the prompt returns at once.
5. If `history` shows `42  uptime`, then `!42` prints the command and runs it. Check the number first, since `!` runs without asking.
6. `sudo dmidecode -t system` prints the "System Information" section, with lines `Manufacturer:` and `Product Name:`, for instance LENOVO and a model number. In a virtual machine the manufacturer is the program, such as innotek GmbH for VirtualBox or QEMU.
