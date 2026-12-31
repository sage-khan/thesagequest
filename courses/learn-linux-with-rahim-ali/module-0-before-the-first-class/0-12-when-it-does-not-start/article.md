# Keep Calm and Read the Screen

*An article to go with lesson 0.12 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

One morning you press the power button and Linux does not come up. Everyone who uses computers long enough meets that morning. Rahim's advice was to rehearse it on a quiet day, while nothing is broken, so that the bad day finds you with a plan instead of a racing pulse.

His first point is the one people forget in the moment. A computer that does not start has not lost your files. Most of the time one small part on the way to them is missing, and reinstalling would only bury the evidence of which part it was.

## How Far Does It Come?

Rahim treated the start as a chain with three links, and the useful question is which link broke.

1. The firmware looks for a system on the disk. If it finds none, you get a firmware message and nothing else.
2. GRUB, the boot menu, picks a kernel. If the newest kernel is the problem, the start hangs after the menu.
3. The kernel brings up the screen. If the graphics driver is the problem, the machine runs but the picture stays black or broken.

So watch how far the computer gets. That one observation tells you where to look.

## The Menu Nobody Sees

On a normal start the GRUB menu stays hidden. On our test machine, one press of Escape while the maker's logo was on screen opened it, and at eight seconds after power on it was already too late. Press it once. Pressing it again and again dropped us at a bare `grub>` prompt, and typing `normal`, then Enter, then Escape once brought the menu back.

The menu holds a line called Advanced options. Behind it sits the older kernel, which Ubuntu keeps after an update. If the trouble began right after an update, start that one. It changes nothing on the disk, so it costs you nothing to try.

Beside every kernel there is a recovery mode. Ubuntu's wiki describes it as a mode that "just loads some basic services and drops you into command line mode", where you are "logged in as root" (Ubuntu Wiki, wiki.ubuntu.com, 2026) [1]. On our machine its menu offered resume, clean, dpkg, fsck, grub, network, root and system-summary. The wiki warns that the root partition is mounted read-only and gives `mount -o remount,rw /` to make it writable [1]. In our test it was already writable, and the command does no harm.

One detail from the lab deserves a second look. The root entry gave us an administrator shell after a single Enter, and it asked for no password. Anyone with a hand on the keyboard can do the same, unless the disk is encrypted. Keep that in mind the next time a laptop is left unattended in an office.

## A Black Screen

If the computer starts but the screen stays dark, the graphics driver is the usual suspect. Open the GRUB menu, press `e` on the first entry, go to the line that begins with `linux`, and type a space and the word `nomodeset` at its end. GRUB's manual gives Ctrl+X to boot the edited entry (GNU GRUB manual) [3], and on our machine F10 did the same.

The kernel documentation explains what that word does. Most firmware "sets up a display mode and provides framebuffer memory for output", and with `nomodeset` the graphics drivers "will not load" if they could displace that picture (Linux kernel documentation, docs.kernel.org) [2]. The picture is slow and plain, but you can see. On our machine `cat /proc/cmdline` showed the word at the end of the line, and the start after that was exactly as before. Use the window you have bought yourself to install the right driver, as in lesson 0.11.

## When the Firmware Finds Nothing

Now the bad case. We took a copy of our test computer and hid its boot loader on purpose. The firmware found nothing to start and opened its own shell. A laptop usually words it differently, something like "No bootable device".

The files were all still there. Only the way to them was missing, and the repair runs from the Ubuntu stick in five steps.

1. Start the stick and choose Try Ubuntu.
2. Find the two partitions of your system.
3. Mount them into the tree under `/mnt`.
4. Step inside your own system with `chroot`.
5. Put the boot loader back and restart without the stick.

First you look. `lsblk` lists the block devices, and on our machine `sda` was the stick and `nvme0n1` the computer, with a small vfat partition for starting and a large ext4 one for the system. Your names may differ, so read your own list and write the names down. Then the commands follow, with your own names put in.

```
sudo mount /dev/nvme0n1p2 /mnt
sudo mount /dev/nvme0n1p1 /mnt/boot/efi
for d in dev proc sys run; do sudo mount --rbind /$d /mnt/$d; done
sudo chroot /mnt
grub-install
update-grub
exit
```

The order matters. The large partition goes in first, because the small one hangs inside it at `/mnt/boot/efi`. The loop then lends the system four folders of the running stick, and `chroot` moves you inside, so every command after it works on the computer's own system and leaves the stick alone.

After all that preparation, the repair itself is one command. Its manual page describes `grub-install` in five words, "install GRUB to a device" (GRUB project, grub-install(8)) [4]. On our machine it needed no options and answered "Installation finished. No error reported." `update-grub` wrote the menu again, `exit` brought us out, and after a power off without the stick the copy came back to its login screen.

Even so, the recipe has a limit, and the lesson states it plainly. It fits the plain installation only. An encrypted disk has to be unlocked first, and ZFS needs its pools imported. We tried neither, so treat those as unknown ground.

## The Disk That Is Dying

Our repair worked because the disk was healthy. If the disk clicks, or the screen fills with read errors, stop there. Do not repair it, and do not run a file system check on it.

The GNU ddrescue manual puts the warning plainly. "Never try to repair a file system on a drive with I/O errors; you will probably lose even more data" (GNU Project, gnu.org) [5]. So you copy the disk first, from the stick, onto a good one. ddrescue tries "to rescue the good parts first" and leaves the slow, damaged areas for later, while its mapfile records what was read so the rescue can stop and resume [5]. Then you repair the copy.

Investigators work the same way, and for the same reason. NIST's forensic guide says that "all subsequent analysis should be performed using the copied media to ensure that the original media is not modified" (Kent et al. 2006) [6]. Whether the original is evidence or simply your only copy of ten years of photos, it is handled once and left alone.

## Exercises

Allow twenty minutes, on a computer that starts normally.

1. Restart, and press Escape once while the maker's logo is on the screen.
2. Open Advanced options and find the older kernel. Go back and start normally.
3. Open a terminal and run `lsblk`. Find your small starting partition and your large system partition.
4. Write the names of those two partitions on the paper that lies beside your passphrase.
5. If you ever land at a `grub>` prompt, type `normal`, press Enter, then Escape once.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. After an update the system hangs at the start. What do you try first?
   <details><summary>Answer</summary>The older kernel, from Advanced options. It is still on the disk, and trying it changes nothing.</details>
2. The laptop says "No bootable device". What does that tell you about your files?
   <details><summary>Answer</summary>Nothing yet. Only the way to start was not found. Start from the stick and look; if the disk is listed, the files are most likely still there.</details>
3. Your disk makes clicking noises and shows read errors. Do you run `fsck` on it?
   <details><summary>Answer</summary>No. Copy it first with ddrescue onto a healthy disk, then repair the copy.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Look first, repair one thing, and try again. The next lesson is for those who cannot install Linux at all, and it shows two ways to run it inside Windows.

## References

1. Ubuntu Wiki, 24 September 2026, "Recovery mode," https://wiki.ubuntu.com/Recovery_mode. Accessed 20 December 2026.
2. The Linux kernel documentation, "The kernel's command-line parameters," https://docs.kernel.org/admin-guide/kernel-parameters.html. Accessed 20 December 2026.
3. GNU GRUB manual, "Editing a menu entry," source file docs/grub.texi, https://github.com/rhboot/grub2. Accessed 21 December 2026.
4. GRUB project, "grub-install(8): install GRUB to a device," Linux manual page, as installed with Ubuntu. Accessed 20 December 2026.
5. GNU Project, "GNU ddrescue manual," https://www.gnu.org/software/ddrescue/manual/ddrescue_manual.html. Accessed 22 December 2026.
6. Kent, K., Chevalier, S., Grance, T. and Dang, H., August 2006, "Guide to Integrating Forensic Techniques into Incident Response," NIST Special Publication 800-86, section 4.2.1, https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-86.pdf. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
