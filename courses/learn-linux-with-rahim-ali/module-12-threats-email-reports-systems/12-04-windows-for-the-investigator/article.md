# The Stick That Left Its Name

*An article to go with lesson 12.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Many of the computers an investigator is handed run Windows, and Linux reads their evidence well. Rahim's own slides for this session were never finished, yet his skills assessment asked about the registry hives and about the history of USB sticks, so the topic is his. The facts below come from Microsoft's documentation. We have no Windows disk image that we may publish, so the lab half of the lesson asks the same USB question of Linux, on our lab machine, Ubuntu 26.04.1. Work on a copy of the disk, mounted read-only, as in lessons 10.3 and 10.7.

## Where Windows Keeps Its Records

| Folder or file | Holds |
|---|---|
| `Users\<name>` | each user's files, and their own registry file |
| `Windows\System32\config` | the system's registry files |
| `Windows\System32\winevt\Logs` | the event logs, lesson 11.4 |
| `Windows\inf\setupapi.dev.log` | the devices installed, with times |
| hiberfil.sys, pagefile.sys | memory written to disk, lesson 10.9 |

## The Registry, in a Few Files

The registry is Windows' settings database, and it lives in a handful of files called hives. Microsoft says that "most of the supporting files for the hives are in the %SystemRoot%\System32\Config directory," and that each time a new user logs on "a new hive is created for that user with a separate file for the user profile" (Microsoft Learn, Registry Hives) [1].

| Hive | File | Look for |
|---|---|---|
| SAM | `config\SAM` | local accounts |
| SECURITY | `config\SECURITY` | security policy |
| SOFTWARE | `config\SOFTWARE` | installed programs |
| SYSTEM | `config\SYSTEM` | services, hardware, USB devices |
| the user's | `Users\<name>\NTUSER.DAT` | what that person opened and ran |

Copy each hive together with its .log file. Microsoft describes the .log as "a transaction log of changes to the keys and value entries in the hive" [1], so a hive copied without it may be missing its latest changes.

On Linux, two tools read hives. hivexsh, from libhivex, opens a hive like a folder tree. You cd into keys, ls lists the subkeys and lsval lists "the (key, value) pairs of the current hive Registry key" (libhivex, hivexsh(1)) [2]. RegRipper goes further and can "automatically run all applicable plugins against the hive," writing a report (Carvey, RegRipper 3.0) [3].

## Which Sticks Were Used?

That question comes up again and again. Windows answers it in two places. The SetupAPI device log, SetupAPI.dev.log, sits by default in "the %SystemRoot%\inf directory," and "the Plug and Play (PnP) manager and SetupAPI write entries" to it (Microsoft Learn, SetupAPI Text Logs) [4]. The devices themselves are recorded in the SYSTEM hive, under CurrentControlSet\Enum. Microsoft reserves that tree "for use by operating system components" and warns that "its layout is subject to change" (Microsoft Learn, Enum Registry Tree) [5], so read it with a tool that knows the version of Windows in front of you.

A USB device names itself in parts, and Windows builds its ID from them as `USB\VID_v(4)&PID_d(4)&REV_r(4)` (Microsoft Learn, Standard USB Identifiers) [6].

| Part | Meaning |
|---|---|
| VID | "the vendor code that the USB committee assigns to the vendor" [6] |
| PID | "the product code that the vendor assigns to the device" [6] |
| REV | the revision code |
| serial | a string the maker may give each stick, which can tie one device to one computer |

Microsoft adds that the hub driver takes these codes from the idVendor, idProduct and bcdDevice fields of the device descriptor [6]. Those are the very names the Linux kernel prints, as the lab shows.

## The Same Story on Linux

We plugged a virtual USB stick, with the serial number STICK7731, into the lab machine through QEMU's monitor, and then pulled it out. First, the disks before it went in.

```
lsblk -d -e7 -o NAME,SIZE,TRAN,SERIAL,MODEL
```

There were two, sr0, a 1024M QEMU DVD-ROM on sata, and nvme0n1, the machine's own 60G disk. Then the kernel log since a time we had saved in /tmp/u0 just before.

```
sudo journalctl -k -S @$(cat /tmp/u0) --no-pager -o short-iso | grep -i 'usb\|sd[a-z]' | cut -c1-120 | head -14
```

At 2026-12-22T17:19:38+05:00 the kernel reported "new full-speed USB device number 12 using xhci_hcd," then "idVendor=46f4, idProduct=0001," then the strings "Product: QEMU USB HARDDRIVE," "Manufacturer: QEMU" and "SerialNumber: STICK7731." A second later usb-storage had made it a disk, sda, of 65536 512-byte logical blocks, 32.0 MiB, with write protect off. Vendor, product and serial, all with a time.

```
lsblk -d -e7 -o NAME,SIZE,TRAN,SERIAL,MODEL; ls -l /dev/disk/by-id/ | grep -i usb | cut -c40-
```

The disk list now held sda, 32M, on usb, serial STICK7731, and /dev/disk/by-id had a link usb-QEMU_QEMU_HARDDISK_STICK7731-0:0 pointing to it. udev keeps the same details for the running system.

```
udevadm info --query=property --name=/dev/$(lsblk -dno NAME,TRAN | awk '$2=="usb"{print $1}' | head -1) | grep -E '^ID_(VENDOR|MODEL|SERIAL)='
```

It gave ID_VENDOR=QEMU, ID_MODEL=QEMU_HARDDISK and ID_SERIAL=QEMU_QEMU_HARDDISK_STICK7731-0:0. The model name differs from the kernel's Product line. udev reads it from the disk's own answer to the SCSI inquiry, the kernel from the USB descriptor, and a report should give both as found.

## Pulled Out, Still on Record

```
lsblk -d -e7 -o NAME,SIZE,TRAN,SERIAL,MODEL; sudo journalctl -k -S @$(cat /tmp/u0) --no-pager -o short-iso | grep -i disconnect | cut -c1-120
```

sda was gone from the list, and the log held "usb 1-3.8: USB disconnect, device number 12" at 17:21:26. In and out, a little under two minutes apart.

```
sudo journalctl -k --no-pager -o short-iso | grep -i 'SerialNumber' | cut -c1-120 | tail -6
```

Three sticks appeared, EVIDENCE-01 from lesson 10.3 at 00:21:20, LAB0001 from a first run of this lab at 14:21:31, and STICK7731 at 17:19:38. LAB0001 is a reminder that serials are only labels, since the machine's own NVMe disk carries the same one. One limit is worth knowing before you rely on this. -k "implies -b" (systemd, journalctl(1)) [7], which means the current boot only. Add -b all for every boot the journal still holds, and remember that a journal can be rotated, trimmed or kept in memory only, so the absence of a line proves less than its presence.

Then we cleaned up. The saved time file was gone and sudo was locked again.

## Two Systems, Four Questions

| Question | Windows | Linux |
|---|---|---|
| which devices? | setupapi.dev.log, SYSTEM hive | kernel log, journal |
| what happened? | event logs | journal, auth.log |
| what did the user do? | NTUSER.DAT | shell history, recent files |
| how is it set up? | the registry | text files in /etc |

## Exercises

Allow thirty minutes, in a virtual machine.

1. Note the time, then attach a USB stick, real or virtual, to a Linux machine.
2. Find its vendor, product and serial number in the kernel log, in lsblk and in udev.
3. Remove it, and find the disconnect line.
4. List every serial the journal holds, first with -k alone, then with -k -b all, and compare.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which hive is kept once for each user?
   <details><summary>Answer</summary>NTUSER.DAT, in the user's own folder.</details>
2. Where does Linux record that a USB stick was plugged in?
   <details><summary>Answer</summary>In the kernel log, kept in the journal, with vendor, product and serial number.</details>
3. Why might journalctl -k miss a stick plugged in last week?
   <details><summary>Answer</summary>-k shows the current boot only. Add -b all, and check that the journal is kept on disk.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Windows and Linux record the same events and keep them in different places. In the next lesson Linux gets the same treatment, all its places of evidence on one page.

## References

1. Microsoft Learn, "Registry Hives," https://learn.microsoft.com/en-us/windows/win32/sysinfo/registry-hives. Accessed 22 December 2026.
2. libhivex, "hivexsh(1)," Debian manual page, bookworm, https://manpages.debian.org/bookworm/libhivex-bin/hivexsh.1.en.html. Accessed 22 December 2026.
3. Carvey, "RegRipper 3.0," README, GitHub, https://github.com/keydet89/RegRipper3.0. Accessed 22 December 2026.
4. Microsoft Learn, "SetupAPI Text Logs," https://learn.microsoft.com/en-us/windows-hardware/drivers/install/setupapi-text-logs. Accessed 22 December 2026.
5. Microsoft Learn, "HKLM\SYSTEM\CurrentControlSet\Enum Registry Tree," https://learn.microsoft.com/en-us/windows-hardware/drivers/install/hklm-system-currentcontrolset-enum-registry-tree. Accessed 28 December 2026.
6. Microsoft Learn, "Standard USB Identifiers," https://learn.microsoft.com/en-us/windows-hardware/drivers/install/standard-usb-identifiers. Accessed 22 December 2026.
7. systemd, "journalctl(1): print log entries from the systemd journal," Linux manual page, Ubuntu 24.04, https://manpages.ubuntu.com/manpages/noble/man1/journalctl.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
