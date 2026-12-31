# 0.11 The first ten minutes

*Updates, drivers and a backup on a fresh system*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
rm -rf ~/demo ~/shop
```

## The idea

The system is installed, the stick is out, and you see an empty desktop. Before you begin to play, take ten minutes for four things. The updates, the drivers, a backup, and the key on paper.

**Four things on the first day**

1. Install the updates.
2. Look whether a driver is missing.
3. Make a backup, and open one file from it.
4. Put the passphrase or the recovery key on paper, away from the computer.

## Updates

The image on your stick was made some weeks or months ago. Since then, faults have been repaired. So we fetch the updates. There are two commands. The first one fetches only the list. It is like asking the shop what is new.

**Two commands for the updates**

| Command | What it does |
|---|---|
| sudo apt update | Fetches the new list of packages. It installs nothing. |
| sudo apt upgrade | Installs the newer versions. It asks before it begins. |

The second one installs the newer versions. In front of both stands sudo. It means, do this one thing as the administrator. Then it wants your own password. On Ubuntu 26.04 a star appears for each letter you type. Many other systems show nothing at all, and that is normal too.

> **sudo means: do this one thing as the administrator**  
> It asks for your own password. On Ubuntu 26.04 a star appears for each letter. Many other systems show nothing. Both are normal.

## A look at the machine

Now let us look at the machine. Which system is this? This file tells us.

```bash
head -3 /etc/os-release
```

How much space is left? The command is df, disk free. With -h the numbers are made for humans. Our practice machine runs on a big server, so your numbers will be much smaller.

```bash
df -h /
```

And how much memory do we have? The command is called free.

```bash
free -h
```

Look at the column available. This is what your programs can still get. The column called free is smaller, because Linux uses empty memory to keep files ready.

![memory](images/memory-4.png)

## Drivers

If the screen is slow or the Wi-Fi is missing, a driver may be absent. The first command shows what fits your hardware.

**When a driver is missing**

| Command | What it does |
|---|---|
| sudo ubuntu-drivers list | Shows the drivers that fit your hardware |
| sudo ubuntu-drivers install | Installs the recommended one. Then restart |

The second one installs the recommended driver. After that, restart the computer.

## Backup

And the backup? Do it today, as long as there is little to copy. Use another disk, and open one file from it, to see that it works.

## A record of the clean system

One more thing is worth keeping from the first day, a record of the system while it is clean. First the list of every installed package goes into a file.

```bash
dpkg -l > ~/base-pkgs.txt
wc -l ~/base-pkgs.txt
```

Then the fingerprint of every program in the main folder of programs. It is the same fingerprint we made in the second lesson.

```bash
sha256sum /usr/bin/* > ~/base-bin.sha256 2> /dev/null
```

Months later, one command compares every program with this list. With quiet, it names only those that changed, so no answer means that nothing has changed.

```bash
sha256sum --quiet -c ~/base-bin.sha256
```

After a break-in, a list like this shows at once which programs someone replaced. Keep a copy on your backup disk.

> **A record of the clean system makes every later change visible**  
> Keep base-pkgs.txt and base-bin.sha256 on your backup disk as well, where an intruder cannot change them.

So first you update, then you look around, then you back up, and only then you begin. In the next part, you get to know the computer itself, and you type your first commands.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Run sudo apt update. How many packages can be upgraded?
2. Run sudo apt upgrade, and read the question before you answer it.
3. Find out with df -h how much space is left on the slash.
4. Find out with free -h how much memory you have.
5. Copy one folder to another disk, and open a file there.

## Check yourself

1. You ran sudo apt update. Are your programs new now?

   - Yes, all of them
   - No, only the list is new
   - Only the browser

   <details><summary>Answer</summary>No, only the list is new. update fetches the list, upgrade installs the programs.</details>

2. On another Linux, you type your password after sudo and nothing appears. What is wrong?

   - The keyboard is broken
   - You have no right to use sudo
   - Nothing. It is hidden on purpose

   <details><summary>Answer</summary>Nothing. It is hidden on purpose. Then nobody behind you can count the letters. Ubuntu 26.04 shows a star for each one instead.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu documentation: Install Ubuntu Desktop, Nvidia drivers
- man apt, man df, man free
- man dpkg
- man sha256sum

---

Previous: [0.10 Dividing the disk by hand](../../module-0-before-the-first-class/0-10-dividing-the-disk-by-hand/) · Next: [0.12 When it does not start](../../module-0-before-the-first-class/0-12-when-it-does-not-start/)
