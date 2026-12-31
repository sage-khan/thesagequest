# 0.3 A boot drive with Ventoy

*One USB stick that starts many systems*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The idea

You have downloaded Ubuntu. It is one file, about six gigabytes, and its name ends in ISO. Now the computer has to start from it. Many people do the obvious thing first. They copy the file onto the USB stick, restart, and nothing happens.

> **Copying an ISO file onto a stick does not make the stick start**  
> The computer looks for boot files on the stick itself. It does not look inside one big file that lies there.

The reason is simple. When a computer starts, it looks for boot files on the stick itself. It does not open a big file and search inside it. So we need a tool that prepares the stick. There are two well known tools. Rufus writes one image onto the stick, and the stick becomes that one system.

**Two ways to make the stick**

|   | Rufus | Ventoy |
|---|---|---|
| What it does | writes one image onto the stick | puts a small boot program on the stick |
| Next system | write the stick again | copy one more ISO file |
| Runs on | Windows | Windows and Linux |
| Good for | one stick, one install | trying several systems |

Ventoy works in another way. It puts a small boot program on the stick, and this program finds your image files and starts them. You want one more system? Then copy one more file.

![ventoy](images/ventoy-3.png)

After the installation the stick has two parts. The big one is for your images. The small one holds the boot program. You will see it in some windows, and you leave it alone.

## Before you begin

You need three things. A stick of eight gigabytes or more, and everything on it will be erased.

**Before you begin**

1. A stick of 8 GB or more, with nothing on it that you need.
2. The Ubuntu image, downloaded and checked as in lesson 0.2.
3. Ventoy from ventoy.net, the newest version. We use 1.1.19.

The Ubuntu image, checked the way we did it in the last lesson. And Ventoy itself, from its own website. Ubuntu still warns about some versions of it. Version one point one point nineteen worked in our lab. If your stick does not start, write the image with Rufus, as in the next lesson.

## On Windows

On Windows you unpack the zip file and start the program called Ventoy2Disk.

**On Windows**

1. Unpack the zip file.
2. Start Ventoy2Disk.exe.
3. Choose your stick under Device, and read its name and size twice.
4. Press Install. Everything on the stick is erased.
5. Copy the ISO file onto the drive called Ventoy.

Choose your stick. Read the name and the size twice. The program shows only USB drives, and it is good to leave it that way. Press install. The stick is erased and prepared. After that you copy the image onto it, as you copy any other file.

## On Linux

On Linux we do the same in the terminal, and we see a little more of what happens. First we ask which disks there are. The command is lsblk, list block devices.

![lsblk lists every disk that the computer sees. The disk inside the computer. It is the one we must not touch. Our empty stick, 16 GB, connected by USB. Its name here is sdc.](images/ventoy-01-lsblk-before.png)

*lsblk lists every disk that the computer sees. The disk inside the computer. It is the one we must not touch. Our empty stick, 16 GB, connected by USB. Its name here is sdc.*

Here is the disk inside the computer. This one we must never choose. And here is our stick. Sixteen gigabytes, connected by USB, and empty. On this computer it is called sdc. On yours it can have another name, so always look. Now we run the install script as administrator. The letter I means install, and the last word is the name of the stick.

![The letter i stands for install. The last word is the name of the stick. Ventoy shows what it found. Compare the size with the one on your stick. From here on there is no way back.](images/ventoy-05-first-question.png)

*The letter i stands for install. The last word is the name of the stick. Ventoy shows what it found. Compare the size with the one on your stick. From here on there is no way back.*

Ventoy first shows what it has found. Read it. Is this the size of your stick? Then it asks twice, because all data on this disk will be lost. If you are not sure, the answer is N, and you look again. After a few seconds it has made two partitions, formatted them, and written its boot program.

![It makes two partitions, formats them and writes the boot program.](images/ventoy-07-installed.png)

*It makes two partitions, formats them and writes the boot program.*

Let us look at the stick again. The big partition is called Ventoy.

![The big partition for your images. The small one with the boot program.](images/ventoy-08-partitions.png)

*The big partition for your images. The small one with the boot program.*

The small one has thirty two megabytes. These are the two parts from our drawing. Now copy the image onto the big partition, and wait until the copy is really finished. Then eject the stick properly, because the system may still be writing.

![One ISO file on the stick. A second one would simply lie beside it.](images/ventoy-09-iso-copied.png)

*One ISO file on the stick. A second one would simply lie beside it.*

## The first start

Restart the computer and choose the stick in the boot menu. Ventoy greets you with a list of everything it has found.

![Every image on the stick becomes one line in this menu.](images/ventoy-10-menu.png)

*Every image on the stick becomes one line in this menu.*

Press Enter on the image. Then it asks how to start it. Normal mode is right in nearly every case.

![Take normal mode. GRUB 2 mode is for images that do not start this way.](images/ventoy-11-boot-mode.png)

*Take normal mode. GRUB 2 mode is for images that do not start this way.*

## Secure Boot

On many computers you will see this blue screen first. It says security violation, and it looks worse than it is. Secure Boot is switched on, and it does not know Ventoy yet.

![Secure Boot does not know Ventoy yet. Nothing is broken.](images/ventoy-20-secureboot-first.png)

*Secure Boot does not know Ventoy yet. Nothing is broken.*

Press Enter, then any key, and you come to this menu. Choose enroll key from disk, and then the disk with the name of the small partition.

![Choose Enroll key from disk, then the disk called VTOYEFI.](images/ventoy-22-mok-menu.png)

*Choose Enroll key from disk, then the disk called VTOYEFI.*

Take the file that says, enroll this key.

![The file tells you its purpose in its name.](images/ventoy-24-pick-file.png)

*The file tells you its purpose in its name.*

Continue, say yes, and restart. You do this once on each computer, and once more when a new Ventoy brings a new key.

![Continue, then Yes, then Reboot.](images/ventoy-26-enroll-yes-no.png)

*Continue, then Yes, then Reboot.*

And here is the same stick again, this time with Secure Boot switched on.

![The same stick, now with Secure Boot switched on.](images/ventoy-28-menu-with-secureboot.png)

*The same stick, now with Secure Boot switched on.*

But understand what you have just done. Secure Boot normally checks what it starts. Ventoy, as it comes, starts an image without this check. So the checking is now your job.

> **With this key, the stick may start anything**  
> By default Ventoy starts an image without checking its signature. So check your download yourself, as in lesson 0.2.

## An open question

There is one more thing you should know. Ventoy is open source, but its source folder also contains files that somebody had already built.

**An open question you should know about**

1. Ventoy is open source, but its source folder also holds some files that were already built.
2. In 2024 many users asked the author to remove them, since nobody can easily check what is inside.
3. The author published a list that says where each file comes from. The discussion is still open.
4. If this worries you, use Rufus, or the Disks program of Ubuntu.

In twenty twenty-four many users asked for these files to be removed, because it is hard to check what is inside them. The author has published a list that says where each file comes from, and the discussion is still open. The pages we read for this lesson show no harmful code. They show that it is hard to check. If you do not like open questions on a boot drive, use Rufus, or the program called Disks, which is already in Ubuntu.

## A stick in the kit

A stick like this also belongs in the kit of an incident responder. The big partition has room for more than images. It can carry the tools for a first look at a computer that was broken into.

**What Ventoy makes of your stick**

| Disk | Parts, from the start of the disk |
|---|---|
| USB stick | Ventoy (almost everything, exFAT); VTOYEFI (32 MB) |

- Your ISO files go here, like any other file. You may keep other files here as well.
- The boot program lives here. Leave this part alone.

The tools then run from the stick. Nothing has to be installed on that computer, and nobody has to trust its own programs, which an intruder may have replaced.

> **A responder runs the tools from the stick, not from the suspect computer**  
> The programs on a computer that was broken into may have been replaced. Tools that run from your own stick disturb it the least.

Install Ventoy once, and from then on you just copy files. In the next lesson we do the same job with Rufus.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Put an empty stick into your computer and find its name and its size.
2. Install Ventoy on it.
3. Copy the Ubuntu image onto the big partition.
4. Restart the computer from the stick, until you see the Ventoy menu.

## Check yourself

1. You have a Ventoy stick and want a second system on it. What do you do?

   - Install Ventoy again
   - Copy the second ISO file onto the stick
   - Format the small partition
   - Unpack the ISO file onto the stick

   <details><summary>Answer</summary>Copy the second ISO file onto the stick. The menu finds every image on the big partition. Installing again would erase the stick.</details>

2. What is the most dangerous moment in this lesson?

   - Copying the ISO file
   - Enrolling the key
   - Choosing the disk for the install
   - Starting from the stick

   <details><summary>Answer</summary>Choosing the disk for the install. A wrong name at this point erases the wrong disk. Look at the size, and unplug other drives first.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ventoy: Get started, Disk layout in MBR, About Secure Boot (ventoy.net)
- Ventoy issues 2795 and 3224 (github.com/ventoy/Ventoy)
- Ubuntu documentation: Create a bootable USB stick
- NIST SP 800-86, section 5.2.1.1

---

Previous: [0.2 Download Ubuntu and check it](../../module-0-before-the-first-class/0-02-download-and-check/) · Next: [0.4 A boot drive with Rufus](../../module-0-before-the-first-class/0-04-a-boot-drive-with-rufus/)
