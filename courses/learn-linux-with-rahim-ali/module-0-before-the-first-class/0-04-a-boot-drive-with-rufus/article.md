# Rufus, the Small Tool With Big Buttons

*An article to go with lesson 0.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Ask ten Windows users how they made their first Linux stick and most will name Rufus. It is small, it is free, and it has been around long enough that many people know no other way. The last lesson used Ventoy, which can carry many systems on one stick. This one does the same job with Rufus, which writes exactly one image onto exactly one stick.

Rahim's point in this lesson is that the window looks crowded and you touch almost none of it. Two or three choices matter. The rest is already right.

## Take It From the Maker

Rufus runs on Windows 8 or later, and it needs no installation; once downloaded, the program is ready to use (Akeo Consulting, rufus.ie, 2026) [1]. The current version when we prepared the lesson was 4.16, released on 17 November 2026 [1]. Take it from rufus.ie and from nowhere else.

There is a second check, and it costs nothing. When you start Rufus, Windows asks for permission to let it make changes. That prompt names the publisher. The Rufus FAQ says the one thing worth verifying is that it reads "Verified publisher: Akeo Consulting", because somebody else could build an unofficial copy and sign it under another name (Batard, github.com, 2026) [2]. If the name is different, close the window and delete the file.

## The Window, Top to Bottom

Here is the order in which the lesson walks through the window, and what to do with each part.

| Field | What you do |
|---|---|
| Device | choose your stick. Read the name and the size |
| Boot selection | press SELECT and pick the Ubuntu image you checked |
| Persistent partition size | leave it at zero, since we are going to install |
| Partition scheme | keep what Rufus suggests. Change to GPT only if the stick will not start |
| Target system | follows the partition scheme |
| Format options | leave them as they are |

Ubuntu's own steps for Rufus say the same in fewer words. Choose the stick under Device, press SELECT and choose the image, leave the other options, and press START (Canonical, ubuntu.com, 2026) [3].

## MBR or GPT?

The partition scheme and the target system belong together, and they decide which computers will start from the stick. I will come back to the meaning of MBR and GPT in lesson 0.8, where we divide a real disk. For now one rule is enough.

Most images like Ubuntu's are built to start on both older and newer machines, and they use MBR for that reason (Batard, github.com, 2026) [2]. GPT with the target "UEFI (non CSM)" makes a stick that starts only on newer machines, the ones with UEFI firmware. Ubuntu's guide gives the order. Begin with the defaults, and if the stick fails to boot, change the partition scheme to GPT, check that the target is UEFI (non CSM), and write it again (Canonical, ubuntu.com, 2026) [3].

Rufus cannot know which computer you will plug the stick into. You know it, so the choice is yours.

## Two Questions and a Warning

After START, Rufus asks a question that sounds technical. It reports that the Ubuntu image is an ISOHybrid image. That only means the same file can serve as the source for a DVD and for a USB stick (Canonical, ubuntu.com, 2026) [3]. Keep the first answer, "Write in ISO Image mode".

The difference between the two modes is worth a paragraph, because it explains a panic that catches many people.

- ISO mode unpacks the files from the image onto a normal stick. Windows can still read the stick afterwards, and you can add files to it.
- DD mode copies the image bit by bit. That works too, yet Windows cannot read the Linux partition that results.

The author of Rufus is blunt about it in the FAQ. Windows being unable to mount that partition is, in his words, "EXCEEDINGLY CONFUSING FOR MANY USERS", and DD mode also leaves no room for extra content or a persistent partition (Batard, github.com, 2026) [2]. After a DD write, Windows may show the stick as tiny or broken. People throw such sticks away. They are fine.

Rufus may then ask to download a small extra file. Say yes, as Ubuntu's guide advises [3].

Then comes the last warning. All data on the device will be destroyed. Rufus deletes every partition on the stick, including ones Windows never showed you. The FAQ explains that starting from a clean slate is the surest way to get a stick that boots (Batard, github.com, 2026) [2]. Read the device name once more, and only then press OK.

Wait until the bar turns green and says READY. On a slow stick that can take ten minutes. Close Rufus, and eject the stick properly.

## When the Stick Will Not Start

The lesson gives a short order of things to try, and I would keep to it.

1. Check that you really chose the stick in the boot menu. That menu comes in lesson 0.6, and it is the most common cause.
2. Write the stick again with GPT and UEFI (non CSM).
3. Check the image again with `sha256sum`, as in lesson 0.2.
4. Try a different stick. A faulty stick is possible, and a second one settles the question in minutes.

## Getting Your Stick Back

When you no longer need the Ubuntu stick, Rufus can return it to an ordinary data stick. In the Boot selection list choose "Non bootable", pick a file system, and press START (Batard, github.com, 2026) [2]. This also rescues a stick that Windows reports as much smaller than it really is after a DD write.

## Rufus or Ventoy?

Both write a working stick. I reach for Ventoy when I carry several images and want to add more without rewriting anything. I reach for Rufus when one image is the whole job, or when the open question around Ventoy's ready-made binary files, discussed in the last lesson, sits badly with me. Rufus itself is free software under the GNU GPL, version 3 or later (Akeo Consulting, rufus.ie, 2026) [1].

## Exercises

Do these before the next lesson. Allow twenty minutes, mostly waiting.

1. Start Rufus and read the publisher in the Windows prompt. Write it down.
2. Select your stick and the checked Ubuntu image.
3. Write down the partition scheme and target system Rufus proposes.
4. Press START, keep ISO Image mode, confirm the warning, and wait for READY.
5. Open the stick in File Explorer and note that you can still read it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Your new laptop does not start from the stick. What do you change first?
   <details><summary>Answer</summary>The partition scheme, to GPT, with the target UEFI (non CSM). The volume label and the cluster size have nothing to do with it.</details>
2. Which mode do you confirm when Rufus reports an ISOHybrid image?
   <details><summary>Answer</summary>Write in ISO Image mode. The stick stays readable in Windows.</details>
3. After a write, Windows shows your 16 GB stick as a few megabytes. Is it broken?
   <details><summary>Answer</summary>No. Windows cannot read the Linux partition. Choose "Non bootable" in Rufus and press START to get the full size back.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Choose the right device and the right image, and the rest is already right. The next lesson goes through five checks to make before anything is installed.

## References

1. Akeo Consulting, 17 November 2026, "Rufus: Create bootable USB drives the easy way," rufus.ie, https://rufus.ie/en/. Accessed 20 December 2026.
2. Batard, P., 2026, "FAQ," Rufus wiki on GitHub, https://github.com/pbatard/rufus/wiki/FAQ. Accessed 20 December 2026.
3. Canonical, 13 October 2026, "Create a bootable USB stick," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/how-to/create-a-bootable-usb-stick/. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
