# 0.13 WSL 2 and a virtual machine, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. For WSL 2, `wsl --install` in an administrator terminal installs Ubuntu by default and asks for a user name and password at the first start. For a virtual machine, give it at least 4 GB of memory, two processors and 30 GB of disk.
2. In WSL the answer ends in `microsoft-standard-WSL2`, for instance `6.6.87.2-microsoft-standard-WSL2`, a real Linux kernel built by Microsoft. In a virtual machine with Ubuntu you see Ubuntu's own kernel, such as one ending in `-generic`.
3. `touch hello.txt` in your home folder. In File Explorer, type `\\wsl$` into the address bar, open the Ubuntu folder, then `home` and your user name. Newer Windows versions also show Linux in the left pane. From a virtual machine the file is not visible in Windows at all, unless you set up a shared folder.
4. In VirtualBox the snapshot is under Machine, Take Snapshot; in Virtual Machine Manager under the camera symbol. A name such as "clean install 2026-12-31" tells you later what state it holds.
