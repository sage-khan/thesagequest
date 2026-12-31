# The Kitchen Table

*An article to go with lesson 10.9 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim had a simple picture for memory. RAM is the computer's kitchen table, and everything in use is laid out on it. The disk is the cupboard. The cupboard tells you what the household owns, and the table tells you what was being done when you walked in. His memory practicals used captures of real malware, which this course does not use. Here we capture our own lab machine, Ubuntu 26.04.1, from outside, and read the capture with Volatility 3 and with plain grep. One part of it fails, and that failure is a lesson of its own.

## What Lies on the Table

A memory capture can hold a great deal that no disk ever sees.

- Running programs and the data they hold.
- Commands that were typed.
- Passwords, and the keys of encrypted volumes that are open.
- Network connections.
- Malware, including code that was never written to disk.

NIST's forensic guide gives the same warning about passwords, that after a user ran encryption tools "the computer's RAM might contain password hashes, which could be used to determine the passwords" (Kent et al. 2006) [1].

There is a cost. Rahim told his class that collecting RAM changes the evidence. NIST says it more strongly. "Every action performed on the system, whether initiated by a person or by the OS itself, will almost certainly alter the volatile OS data in some way" [1]. No two captures of a running machine are the same. So you write down what you ran and when, and you run as little as you can. Lesson 10.2 put memory first in the order of collection for the same reason.

## Pages, Addresses and Modes

Memory is handed out in pages, 4 KiB each on a normal PC. Programs see virtual addresses, and a capture holds physical ones. A tool that reads the capture has to translate one into the other, which is why it must know the exact system it is reading.

The processor runs in two modes.

| Mode | Who runs in it |
|---|---|
| kernel mode | the operating system, trusted, sees everything |
| user mode | programs, which ask the kernel for anything through system calls, as strace showed in lesson 10.4 |

## When the Machine Is Already Off

Memory can outlive the power in a few files.

| Windows | Linux | Holds |
|---|---|---|
| hiberfil.sys | the hibernation image, in swap | memory saved for hibernation |
| pagefile.sys, swapfile.sys | the swap partition or file | pages moved out of memory |
| memory.dmp | /var/crash, with kdump | memory at a crash |

Rahim's slide spelled it hiberfill.sys, and the name is hiberfil.sys. Microsoft puts the file "in the root folder of the drive where the operating system is installed," and its size "is approximately equal to how much random access memory (RAM) is installed on the computer" (Microsoft, hibernation) [2]. On Linux, the kernel "saves the state of the machine into active swaps," compressed unless the boot option hibernate=nocompress is given, and the image is "limited to around 2/5 of available RAM by default" (Linux kernel, swsusp) [3]. So a Linux hibernation image is a large part of memory, often less than all of it. Crash dumps on Ubuntu need the kdump-tools package, and they land in /var/crash, the value of KDUMP_COREDIR (Ubuntu Server documentation, kernel crash dump) [4]. NIST adds that swap files "may contain a broad range of OS and application information, such as usernames, password hashes, and contact information" [1].

## Ways to Capture

1. A virtual machine is captured from the hypervisor, without touching the guest at all.
2. A real Linux machine needs a small capture tool run from your own drive.
3. The capture goes to your drive, never to the suspect's disk.
4. Hash it, and note the time in UTC.

Two tools are common for real Linux machines. AVML is "a Linux userland volatile memory acquisition tool," built as a static binary, that "can be used to acquire memory without knowing the target OS distribution or kernel a priori" (Microsoft, AVML README) [5]. LiME is "a Loadable Kernel Module (LKM) for volatile memory acquisition," loaded with insmod as lime-$(uname -r).ko (504ensicsLabs, LiME README) [6]. That file name is the catch. A kernel module must be built for the exact running kernel, while AVML needs no such build. NIST's advice for any tool kit fits both, use statically linked binaries and compute "the message digest of each tool" before the day [1].

## A Capture of Our Own

On the lab machine, a small Python program held a note in memory. The full text was put together while it ran, so it was never typed anywhere.

```
ps -o pid,etime,cmd -C python3 | grep -E 'PID|4700' | cut -c1-120
```

ps showed process 222617, running for 18 seconds, with this command line.

```
python3 -c import time; note = 'locker code ' + str(4700 + 11); time.sleep(1800)
```

The note it builds is "locker code 4711," and those words appear in no file.

```
grep -rIl 'locker code 47[1]1' ~ /tmp 2>/dev/null | head -3; echo searched home and /tmp
```

grep found nothing in the home folder or /tmp. Then, on a separate analysis machine, we took the capture from the hypervisor with QEMU's dump-guest-memory command. Its documentation says "without -z|-l|-s|-w, the dump format is ELF" (QEMU, monitor commands) [7].

```
ls -lh lab.elf | cut -d' ' -f5-; file lab.elf | cut -c1-90; sha256sum lab.elf
```

The file was 6.1G, about the size of the VM's memory, and file called it "ELF 64-bit LSB core file, x86-64." Its hash, taken first, was db6617c7b6bc865f2f54e61e5d4dcae9094386acae3460ca50435780584b27b6.

## Volatility, and Its Limit

Volatility 3 reads memory captures. Its banners plugin needs no help, and it finds which kernel was running.

```
vol -q -f lab.elf banners.Banners
```

It found the banner three times, at offsets such as 0x1296000e0, each reading "Linux version 7.0.0-48-generic" with the compiler, GCC 15.2.0. The process list was another story.

```
vol -q -f lab.elf linux.pslist.PsList
```

It answered that "the file is a valid memory image and was acquired cleanly," and then "A symbol table requirement was not fulfilled," with a list of things to check. The documentation explains why. Linux symbol tables are built with dwarf2json from a kernel with debugging symbols, and "Volatility 3 requires that the banners in the JSON file match the banners found in the image exactly, not just the version number" (Volatility Foundation, symbol tables) [8]. It also warns that a distribution "may not keep all old versions of the debugging symbols, and therefore it may not be possible to find the right symbols." On the day we checked, 22 December 2026, Ubuntu's debug-symbol archive had kernels only up to 7.0.0-44, and our lab ran 7.0.0-48. The project's Linux tutorial suggests looking first in its volatility3-symbols repository of ready-made tables (Volatility Foundation, Linux tutorial) [9].

So check that you can get the symbols before you depend on the tool. With them, Volatility lists processes, bash history and network connections from the capture, through plugins such as linux.pslist, linux.bash and linux.sockstat [10]. Without them, you still have the bytes.

## The Bytes Are Enough for This

```
grep -c -a 'locker code 4711' lab.elf; grep -obUa 'locker code 4711' lab.elf | head -3
```

grep counted 2, at offsets 4761033200 and 5084301032. The note is in the capture.

Building this lab taught me a warning I had not expected. Our first run searched the suspect machine with the note's own words, and the capture found exactly that, our own search command, sitting in memory. What you type on the suspect machine is laid out on the table too. So on the lab machine we searched with 47[1]1, a pattern that matches 4711 while the typed command never contains those four digits in a row. On the analysis machine, where the capture is only a file, the plain words are safe.

Then we stopped the program.

```
pkill -f '4700 [+] 11'; sleep 1; pgrep -fc '4700 [+] 11'; echo copies of our program left
```

pgrep counted 0. The note is gone from the machine, and only the capture still holds it. The brackets around the plus sign matter, since pkill reads its pattern as a regular expression, where a bare + means "one or more" and would match nothing here.

## Exercises

Allow forty-five minutes, with a virtual machine and its host.

1. In the VM, start a program that holds a text only in memory, and confirm with grep that no file contains it.
2. Capture the VM's memory from the host, with QEMU's dump-guest-memory, and hash the capture.
3. Run Volatility's banners plugin and write down the exact kernel.
4. Look for a matching symbol table before you try linux.pslist.
5. Find your text in the capture with grep -obUa, and note its offsets.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why did the process list fail?
   <details><summary>Answer</summary>No symbol table existed for that exact kernel, and Volatility needs an exact banner match.</details>
2. Where can memory survive on a machine that is already off?
   <details><summary>Answer</summary>In the hibernation image, in swap or page files, and in crash dumps.</details>
3. Why search the suspect machine with 47[1]1 and not 4711?
   <details><summary>Answer</summary>The typed command sits in memory too, and the pattern cannot match itself.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's table is a good picture to keep. Capture it first, hash the capture, and know your tool's limits before the day you need it. That ends Part 10. Part 11 begins with first-line response, played as a role play with seven characters.

## References

1. Kent et al. 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST SP 800-86, August 2006, sections 5.1 and 5.2, https://doi.org/10.6028/NIST.SP.800-86. Accessed 22 December 2026.
2. Microsoft, "How to disable and re-enable hibernation on a computer that is running Windows," Microsoft Learn, https://learn.microsoft.com/en-us/troubleshoot/windows-client/setup-upgrade-and-drivers/disable-and-re-enable-hibernation. Accessed 22 December 2026.
3. Linux kernel, "Swap suspend," kernel documentation, https://docs.kernel.org/power/swsusp.html. Accessed 22 December 2026.
4. Canonical, "Kernel crash dump," Ubuntu Server documentation, https://ubuntu.com/server/docs/how-to/software/kernel-crash-dump/. Accessed 22 December 2026.
5. Microsoft, "AVML (Acquire Volatile Memory for Linux)," README, https://github.com/microsoft/avml. Accessed 28 December 2026.
6. 504ensicsLabs, "LiME, Linux Memory Extractor," README, https://github.com/504ensicsLabs/LiME. Accessed 28 December 2026.
7. QEMU, "QEMU Monitor," QEMU documentation, https://www.qemu.org/docs/master/system/monitor.html. Accessed 28 December 2026.
8. Volatility Foundation, "Symbol Tables," Volatility 3 documentation, https://volatility3.readthedocs.io/en/latest/symbol-tables.html. Accessed 21 December 2026.
9. Volatility Foundation, "Linux Tutorial," Volatility 3 documentation, https://volatility3.readthedocs.io/en/latest/getting-started-linux-tutorial.html. Accessed 28 December 2026.
10. Volatility Foundation, "volatility3.plugins.linux package," Volatility 3 documentation, https://volatility3.readthedocs.io/en/latest/volatility3.plugins.linux.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
