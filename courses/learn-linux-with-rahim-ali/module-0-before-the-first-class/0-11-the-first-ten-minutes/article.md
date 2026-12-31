# Ten Minutes That Save a Weekend

*An article to go with lesson 0.11 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

The install has finished, the stick is out, and an empty desktop is waiting. Everybody wants to start playing at this point, and I understand the itch. Rahim asks for ten minutes first, spent on four things.

1. The updates.
2. A first look at the machine.
3. The drivers, if something is missing.
4. A backup, and the key on paper.

None of them is exciting. Each one prevents a specific bad afternoon later.

## Why Is a New System Already Old?

The image on your stick was built weeks or months ago. Since then, faults have been found and repaired, many of them security faults. So a freshly installed system is, almost by definition, behind.

Our lab showed how far behind. The installer normally fetches security updates near the end when it has internet. On our test machine that step was cut short, and the new system then offered 428 updates, 312 of them for security. Your number will differ. It will not be zero.

## Ask the Shop, Then Buy

There are two commands, and the lesson's picture for them is a good one. The first asks the shop what is new. The second actually brings the new things home.

```
sudo apt update
sudo apt upgrade
```

The `apt` manual says the same in its own words. `update` "is used to download package information from all configured sources", and `upgrade` "is used to install available upgrades of all packages currently installed on the system" (APT team, manpages.ubuntu.com) [1]. So after `update` alone, your programs are exactly as old as before. Only the list is new.

If you prefer windows to a terminal, Ubuntu's own guide points to the Software Updater app, which checks for updates and applies them (Canonical, ubuntu.com, 2026) [2]. Both roads lead to the same place.

## What sudo Asks For

In front of both commands stands `sudo`. It means do this one thing as the administrator. It then asks for your own password, the one you chose in the installer.

On Ubuntu 26.04 you will see a star appear for each letter you type. Since Ubuntu 25.10 the default `sudo` is a rewrite called sudo-rs, and the original program has been renamed `sudo.ws` (Canonical, documentation.ubuntu.com, 2026) [3]. On our lab machine, sudo-rs showed the stars. Many other Linux systems show nothing at all while you type, and that is normal too. The password is hidden so nobody behind you can count its letters.

## A First Look Around

Now meet the machine. Three short commands tell you most of what you need.

```
cat /etc/os-release
df -h
free -h
```

The first prints a small file that names the system. Its manual says `/etc/os-release` holds "operating system identification data" (systemd project, manpages.ubuntu.com) [4]. On your new machine it should say Ubuntu 26.04.

The second is `df`, short for disk free, which reports file system space usage (GNU coreutils, Linux manual page) [5]. The `-h` option prints sizes "in powers of 1024", in units such as G and M that a human can read at a glance [5]. Look at the line for `/`, your root partition.

The third is `free`, which reports memory. Here the lesson points at the column that confuses everybody. The column called `free` is small, and people panic. The column to read is `available`, which the manual defines as an "estimation of how much memory is available for starting new applications, without swapping" (procps-ng, Linux manual page) [6]. The gap between the two is mostly cache. Linux uses otherwise empty memory to keep recently read files ready, and gives it back the moment a program needs it.

Our practice machine runs on a large server, so its numbers in the video are far bigger than yours will be. Write down your own two numbers, free space on `/` and available memory. They are your baseline.

## When the Screen Is Slow or the Wi-Fi Is Gone

If the picture stutters, the screen resolution is wrong, or Wi-Fi is missing altogether, a driver may be absent. Ubuntu's documentation gives two commands (Canonical, ubuntu.com, 2026) [7].

```
sudo ubuntu-drivers list
sudo ubuntu-drivers install
```

The first lists the drivers that fit your hardware. The second installs the one Ubuntu considers the best match [7]. Restart afterwards. If you prefer to click, the "Additional Drivers" window does the same job.

## The Backup You Do on Day One

Rahim's advice is to make the backup today, while there is almost nothing to copy. That sounds backwards until you think about it. A backup set up on day one is a habit. A backup set up after the first disaster is a regret.

Use another disk, copy your home folder, and then open one file from the copy to see that it works. If you encrypted the disk in lesson 0.9, this is also the moment to check that the passphrase or recovery key is on paper, away from the computer.

## Exercises

Allow fifteen minutes.

1. Run `sudo apt update`, then `sudo apt upgrade`. Note how many packages were upgraded.
2. Run `cat /etc/os-release` and find the line with the version.
3. Run `df -h` and `free -h`. Note the free space on `/` and the available memory.
4. Run `sudo ubuntu-drivers list`. If it lists a recommended driver and something is not working, install it and restart.
5. Copy a folder to another disk and open one file from the copy.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You ran `sudo apt update`. Are your programs new now?
   <details><summary>Answer</summary>No. Only the list of packages is new. `sudo apt upgrade` installs the newer versions.</details>
2. On another Linux you type your password for sudo and nothing appears. What is wrong?
   <details><summary>Answer</summary>Nothing. The password is hidden on purpose, so nobody behind you can count the letters. Ubuntu 26.04 shows a star per letter; many systems show nothing.</details>
3. `free -h` shows very little in the column `free`. Is your computer out of memory?
   <details><summary>Answer</summary>Almost certainly not. Read the column `available`. Linux uses empty memory as a cache for files and frees it when programs need it.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. First you update, then you look around, then you back up, and only then you begin. The next lesson is for the bad day when the computer will not start.

## References

1. APT team, "apt(8): command-line interface," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man8/apt.8.html. Accessed 22 December 2026.
2. Canonical, 15 October 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.
3. Canonical, 2026, "Ubuntu 26.04 LTS summary," Ubuntu release notes, https://documentation.ubuntu.com/release-notes/26.04/summary-for-lts-users/. Accessed 20 December 2026.
4. systemd project, "os-release(5): operating system identification," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man5/os-release.5.html. Accessed 22 December 2026.
5. GNU coreutils, "df(1): report file system space usage," Linux manual page, as installed with Ubuntu. Accessed 20 December 2026.
6. procps-ng, "free(1): display amount of free and used memory in the system," Linux manual page, as installed with Ubuntu. Accessed 20 December 2026.
7. Canonical, 2026, "Install NVIDIA drivers," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/how-to/graphics/install-nvidia-drivers/. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
