# Watching the Disks, and Logs in a Window

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 4](../README.md). Goes with lessons [4.6](../4-06-processes/) and [4.7](../4-07-services-and-logs/).

Lesson 4.6 watched processes and memory with `ps`, `top` and `free`. Two tools from Rahim's material complete the picture.

## Who Is Using the Disk

When a machine is slow and `top` shows the processor mostly idle, the disk is often the reason, and `top` shows it only as a
high `wa` (time spent waiting for input and output). `iotop` lists the processes by how much they read and write, like `top`
for the disk. It needs root and a package:

```
sudo apt install iotop-c
sudo iotop-c -o
```

`-o` shows only the processes that are reading or writing right now. Ubuntu packages two versions, the original `iotop` written
in Python and `iotop-c`, a rewrite in C; either does the job. Without installing anything, `vmstat 2` prints a line every two
seconds, with the blocks read and written in the `bi` and `bo` columns and the waiting time in `wa`, and `cat /proc/PID/io`
gives the bytes read and written by one process.

## Logs in a Window

On a desktop, the same journal that `journalctl` reads (lesson 4.7) can be read in a window. GNOME's Logs application,
`gnome-logs`, sorts the entries into groups such as important, system, security and hardware, and has a search box. System
Monitor, `gnome-system-monitor`, does the work of `top` and `df` with graphs. They are handy on a desktop and missing on a
server, so learn the commands first and use the windows when they are there.

## Sources

- `iotop(8)`, `vmstat(8)` and `proc(5)`, Linux manual pages; packages.ubuntu.com for iotop and iotop-c.
- GNOME Logs and GNOME System Monitor documentation.
