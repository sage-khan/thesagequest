# Try Linux today and keep Windows 

*An article to go with lesson 0.1 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim Ali taught me Linux, and much of what I know about running servers. He has passed away, and this course is my way of keeping his lessons in circulation. The videos carry his teaching. These articles are my own notes beside them, with what I took from each lesson, the facts behind it, and the exercises I would hand you if we were sitting in the same room.

The first lesson begins before Linux even starts. It begins with a fear.

## The Windows Addiction

Most people I meet who want to learn Linux have been "about to try it" for years. When I ask what holds them back, the answer is nearly always the same. They have one computer, it has their work on it, and they are afraid that installing something new will wipe it.

That fear is reasonable, but it mixes up two different things. Trying Linux and installing Linux are not the same act. You can run a full Linux desktop for an afternoon, open the browser, play music, use the terminal, and then switch the computer off and have Windows back exactly as it was. The difference between trying and installing comes down to one button in the installer, and the lesson shows you which one.

## Paths to Linux Installation

There are three ways to put Linux in front of you, and each has its own trade.

| Way | What you get | What you give up |
|---|---|---|
| From a USB stick | Real speed, your real Wi-Fi and screen. The disk inside the computer is not touched | Everything you do is gone after a restart, unless you save it somewhere else |
| In a virtual machine | Linux in a window beside your normal work, which you are free to break | It is slower, and it takes memory away from your main system |
| Installed on the disk | Full speed, and everything stays | A wrong click in the installer can erase files |

The stick is the gentlest start. When a computer starts from a USB stick, the whole system runs from the stick and from memory. Ubuntu calls this "Try Ubuntu Desktop", and its own install guide suggests it as the way to check that your hardware works before you commit to anything (Canonical, ubuntu.com, 2026) [2]. Close the session and the memory is emptied. That is the good news and the bad news at once. Nothing reaches your disk, but nothing you made survives either.

The virtual machine is where I want you to spend most of this course. The installed system comes last, once Linux no longer feels foreign.

## Machines Virtualized?

A virtual machine is a program that plays the part of a computer. Inside it, Linux boots, finds a processor, memory, a disk and a network card, and believes all of it belongs to it alone. In fact, the processor and memory are borrowed from your real machine, and the disk is one large file sitting in a folder on your own drive.

That last detail changes how you should feel about mistakes. If you delete the file, the whole "computer" is gone, and yours is untouched. Better still, most virtual machine programs let you save the state of the machine (a snapshot), do something reckless, and roll back to the moment before. In this course we will delete system folders on purpose, lock ourselves out, and break the start-up. You would never do that on the laptop that holds your thesis. In a virtual machine it costs you a minute.

There is one hardware condition. Modern virtual machines lean on a feature of the processor itself. On Linux, the built-in hypervisor KVM (Kernel-based Virtual Machine) needs Intel VT or AMD-V, and it has been part of the mainline kernel since version 2.6.20 (KVM project, linux-kvm.org) [3]. VirtualBox made the same demand in version 6.1, released in December 2019, when it dropped its old software fallback; since then its machines need "a CPU supporting hardware virtualization" (Oracle, virtualbox.org, 2019) [4]. Most current processors have the feature, but on many laptops it arrives switched off in the firmware settings. That is the first thing to check when a virtual machine refuses to start.

## The Requirements?

Ubuntu's own guide asks for at least 25 GB of storage and a USB stick of 8 GB or more (Canonical, ubuntu.com, 2026) [2]. Memory is the figure people forget. A virtual machine takes its share from your main system while both run, so the machine that feels fine with 8 GB on its own will crawl when it also hosts a second computer.

| | Stick | Virtual machine | Installed |
|---|---|---|---|
| Space | a stick of 8 GB | 25 GB free or more | 25 GB, better 50 |
| Memory | 6 GB | 12 GB, better 16 | 6 GB |
| Risk to your files | very small | very small | real, so back up first |

The memory figures in that table are our own working numbers from the lab, not an official minimum. They are what we found comfortable for a desktop session with a browser open.

The version we use throughout is Ubuntu 26.04 LTS. "LTS" stands for long-term support, and Canonical promises security updates and critical fixes for five years, until April 2031 (Canonical, documentation.ubuntu.com, April 2026) [1]. That is long enough that everything you learn here will still match the screen in front of you for the rest of the decade.

## The Orders

This is the path the course takes, and it is the one I would take again.

1. This week, start from a stick and simply look around. Open things. Nothing you do can hurt the computer.
2. For the exercises, use a virtual machine. That is where you are allowed to be wrong.
3. When the terminal feels like home, install Linux on a disk, ideally a second disk or a spare computer.

Every system you learn properly, you break at least once. The virtual machine is where that costs nothing.

A stick-based session has one trap that catches nearly everyone once. You write something, close the laptop, and come back to an empty desktop. The letter was never on the disk. It lived in memory, and memory is cleared at every restart. The cure is simple. While you are on the stick, save anything you care about to a second USB drive or to an online folder. Treat the session as a borrowed room.

## Exercises

Do these before the next lesson. They take about twenty minutes.

1. On Windows, open Settings, System, About, and write down the installed memory. Then open File Explorer and note the free space on drive C. If you already have any Linux to hand, the commands `free -h` and `df -h` print the same two numbers in readable units (procps and GNU coreutils manuals) [5, 6].
2. Using the table above, pick stick, virtual machine or install. Write one line on why.
3. It must be 8 GB or larger, and it must hold nothing you need, because the next lessons will overwrite it.
4. On Windows, open Task Manager, Performance, CPU, and look for "Virtualization: Enabled". If it says Disabled, note the make of your computer; we will switch it on in the firmware later.
5. One sentence. What do you want to be able to do at the end of this course? Keep it somewhere safe. We will come back to it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You start Ubuntu from a stick, write a letter, and restart without the stick. Where is the letter?
   <details><summary>Answer</summary>Gone, unless you saved it on another drive. The system on the stick runs in memory, and memory is emptied at a restart.</details>
2. You want to see what happens when you delete a system folder. Where do you try it?
   <details><summary>Answer</summary>In a virtual machine, after saving its state. You go back to the saved state and nothing has happened.</details>
3. Your virtual machine program says the processor does not support hardware virtualization, yet your laptop is three years old. What is the most likely cause?
   <details><summary>Answer</summary>The feature is switched off in the firmware settings. Most recent processors have it, and many laptops ship with it disabled.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The next lesson downloads Ubuntu and proves that the file you got is the file Ubuntu published.

## References

1. Canonical, 23 April 2026, "Ubuntu 26.04 LTS release notes," Ubuntu documentation, https://documentation.ubuntu.com/release-notes/26.04/. Accessed 20 December 2026.
2. Canonical, 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.
3. KVM project, "Kernel Virtual Machine," linux-kvm.org, https://www.linux-kvm.org/page/Main_Page. Accessed 21 December 2026.
4. Oracle, 10 December 2019, "VirtualBox 6.1 changelog," virtualbox.org, https://www.virtualbox.org/wiki/Changelog-6.1. Accessed 21 December 2026.
5. procps-ng, "free(1)," Linux manual page.
6. GNU coreutils, "df(1)," Linux manual page.

*Dedicated to my late mentor Rahim Ali.*
