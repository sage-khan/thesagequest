# 0.4 A boot drive with Rufus

*Every field in its window, and the two that matter*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The idea

In the last lesson we made a stick with Ventoy. Today we do the same job with Rufus. It is small, it is free, and many people know only this one. Rufus writes one image onto one stick. It runs on Windows, and you do not have to install it. Please take it only from rufus.ie, its own website.

When you start it, Windows asks for permission and shows who made the program. It should say Akeo Consulting. If it says something else, stop there.

## The window

This is the window. It looks crowded, but you touch only two or three things.

At the top is the device, your stick. Read its name and its size. Below it is the boot selection. Press select, and choose the Ubuntu image that you have checked. The persistent partition keeps your changes when you only try Ubuntu from the stick. We want to install it, so this stays at zero. Now the partition scheme and the target system. They belong together, and they decide which computers can start from this stick. MBR works on old and new machines.

**Partition scheme**

| You choose | The stick starts on | Take it when |
|---|---|---|
| MBR | old machines with BIOS, and new ones with UEFI | you are not sure. It is the usual choice for Ubuntu |
| GPT | only machines with UEFI | the first stick did not start on a newer computer |

GPT is only for newer ones, those with UEFI. So begin with what Rufus suggests, and change it to GPT only if the stick does not start. The format options further down are already filled in. Leave them. And then press start.

## The questions

Rufus says that this is an ISO hybrid image. It only means that the same file works for a DVD and for a stick. Keep the first answer, write in ISO image mode.

**After START**

1. "ISOHybrid image detected". Keep "Write in ISO Image mode".
2. Rufus may ask to download a small file. Say yes.
3. The last warning: everything on the stick will be destroyed. Read the name of the stick once more.

What is the difference? In ISO mode the files are unpacked onto the stick, and Windows can still read it.

![isodd](images/isodd-2.png)

In DD mode the image is copied bit by bit. That works too, but afterwards Windows may show you a very small or a broken drive, and people think that the stick is dead. It is not. It may also ask to download a small file. Say yes. Then comes the last warning. Everything on the stick will be destroyed. Read the name once more, and only then press OK. Now you wait, perhaps ten minutes. When the bar is green and says ready, it has finished. Close Rufus and eject the stick.

## When it does not start

If the computer does not start from the stick, the first reason is usually the order. You have to choose the stick in the boot menu, and we do that in lesson six.

**If the computer does not start from it**

1. Open the boot menu and choose the stick there (lesson 0.6).
2. Write the stick again with GPT and UEFI (non CSM).
3. Check the ISO file once more, as in lesson 0.2.
4. Try another stick. Cheap ones do fail.

The second thing to try is GPT, as we have just seen. After that, check the image again, and then take another stick. And if you want your old stick back, Rufus does that as well. Choose non bootable, and press start.

## Your turn

Now start Rufus yourself, and look at the name of the maker. Choose the stick and the image. Write down the partition scheme. Then press start and wait for ready.

## Check yourself

Your new laptop does not start from the stick. What do you change first?

The partition scheme, to GPT. The label and the cluster size have nothing to do with it. And which mode do you confirm?

ISO image mode. So the stick stays readable in Windows. Choose the right device and the right image. The rest is already right. In the next lesson we go through five checks, before we install anything.

## Your turn

1. Start Rufus and read the name of the maker in the Windows question.
2. Choose your stick and the Ubuntu image.
3. Write down what stands under Partition scheme and Target system.
4. Press START, answer the questions, and wait for READY.

## Check yourself

1. Your new laptop does not start from the stick. What do you change first in Rufus?

   - The volume label
   - The cluster size
   - The partition scheme, to GPT
   - The persistent partition, to 4 GB

   <details><summary>Answer</summary>The partition scheme, to GPT. Newer computers often start only in UEFI mode. GPT makes a stick for exactly that.</details>

2. Which mode does Ubuntu's own guide tell you to confirm?

   - DD Image mode
   - ISO Image mode
   - Either, it makes no difference

   <details><summary>Answer</summary>ISO Image mode. The stick can then still be read by Windows, and files can be added to it.</details>

## Sources

- Rufus: home page and FAQ (rufus.ie)
- Ubuntu documentation: Create a bootable USB stick
