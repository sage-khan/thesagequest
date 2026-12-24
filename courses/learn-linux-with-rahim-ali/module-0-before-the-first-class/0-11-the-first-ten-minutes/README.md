# 0.11 The first ten minutes

*Updates, drivers and a backup on a fresh system*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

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

## A look at the machine

Now let us look at the machine. Which system is this? This file tells us. How much space is left? The command is df, disk free. With -h the numbers are made for humans. Our practice machine runs on a big server, so your numbers will be much smaller. And how much memory do we have? The command is called free. Look at the column available. This is what your programs can still get. The column called free is smaller, because Linux uses empty memory to keep files ready.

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

## Your turn

Now I want you to fetch the list, install the updates, and write down two numbers, the free space and the memory. Then copy one folder to another disk, and open a file there.

## Check yourself

You ran apt update. Are your programs new now?

No, not at all. Only the list is new. Upgrade installs the programs. On another Linux, you type your password, and nothing appears. What is wrong?

Nothing. It is hidden on purpose, so nobody behind you can count the letters. So first you update, then you look around, then you back up, and only then you begin. In the next part, you get to know the computer itself, and you type your first commands.

## Your turn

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

## Sources

- Ubuntu documentation: Install Ubuntu Desktop, Nvidia drivers
- man apt, man df, man free
