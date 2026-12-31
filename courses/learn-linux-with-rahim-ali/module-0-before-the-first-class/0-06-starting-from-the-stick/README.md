# 0.6 Starting from the stick

*The boot menu, UEFI and Secure Boot*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The button

The stick is ready, and your files are safe. Now the computer must start from the stick, and not from its own disk. For this we need to know what happens in the first seconds. You press the button, and a small program on the main board wakes up. It is called the firmware.

It tests the memory, the keyboard and the other parts. This is the power-on self-test.

![start](images/start-5.png)

Then it goes from drive to drive, and looks for something that it can start. And it starts the first one that fits. Normally this is the disk inside. So we must tell it to take the stick.

## The boot menu

The easiest way is the boot menu. It is a choice for this one time only. Tomorrow the computer starts from the disk again.

> **The boot menu lets you choose, for this one time**  
> Nothing is changed for tomorrow. The next start goes to the disk again.

Every maker uses another key. F12 is the most common.

**Which key?**

| Key | What it usually opens |
|---|---|
| F12 | the boot menu, on many computers |
| Esc, F10 or F2 | the boot menu, on some others |
| F2 or Delete | the settings of the firmware |

On others it is Escape, F10 or F2. Look at the first screen, it often tells you. The moment is short. Shut down completely, and put the stick in.

**How to catch the moment**

1. Shut the computer down completely.
2. Put the stick in.
3. Press the power button, and then tap the key again and again, about twice a second.
4. Choose the line with the name of your stick, with UEFI in front of it if there are two.

Press the power button, and then tap the key again and again. Do not hold it down. In the menu, choose the line with your stick. If it is there twice, take the one with UEFI.

## U E F I and Secure Boot

What is this UEFI? The old firmware was called BIOS. It looked only at the very beginning of the disk.

![biosuefi](images/biosuefi-3.png)

The newer kind looks for a file, on a small partition. You will meet this partition again when we divide the disk. And it can do one thing more. It can ask every boot program for a signature. This is Secure Boot. Ubuntu has a valid signature, so normally you can leave it on.

![secureboot](images/secureboot-4.png)

If you made the stick with Ventoy, a blue page may come the first time. It asks if you trust the key of Ventoy. We went through these pages in the lesson about Ventoy.

![With Ventoy you may see a blue page the first time. It asks whether you trust Ventoy's key. Afterwards the menu appears. Choose the Ubuntu image.](images/ventoy-21-shim.png)

*With Ventoy you may see a blue page the first time. It asks whether you trust Ventoy's key. Afterwards the menu appears. Choose the Ubuntu image.*

After that you see the menu, and you choose the Ubuntu image.

## When it does not work

Sometimes it does not work at once. If Windows starts as always, you were too late, or it is another key.

**The stick does not start**

| What you see | What to try |
|---|---|
| Windows starts as always | You were late, or it is another key. Shut down, tap earlier |
| The stick is not in the menu | Another USB port. Then write the stick again |
| A message about security or a signature | Ventoy: enrol the key. Or write the stick with Rufus |
| Black screen after the Ubuntu menu | Choose the entry with safe graphics |

If the stick is not in the menu, try another port. If that does not help, write the stick again. If there is a message about security, enrol the key, or use a stick made with Rufus. And if the screen stays black after the Ubuntu menu, start again and choose safe graphics.

## Try it

Now take your time. Choose try Ubuntu, and test everything that you need every day. Wi-Fi, sound, the touchpad, the camera. If something does not work here, it is better to know it before you install.

![Take Try Ubuntu first. Test Wi-Fi, sound, the touchpad and the camera.](images/inst-06.png)

*Take Try Ubuntu first. Test Wi-Fi, sound, the touchpad and the camera.*

## Before the system

On an installed Ubuntu, these are its boot programs, on the small EFI partition. The firmware starts them before Linux itself.

![The boot programs on the EFI partition of an installed Ubuntu. They run before Linux does.](images/boot-11-efi.png)

*The boot programs on the EFI partition of an installed Ubuntu. They run before Linux does.*

Malware can hide here too. It is called a bootkit, and it starts before the system, and before any virus scanner.

> **Malware that hides in the start runs before the system**  
> It is called a bootkit. Secure Boot refuses a boot program without a valid signature, one more reason to leave it on.

Secure Boot makes this harder, because it refuses a boot program without a valid signature. That is one more reason to leave it switched on.

Try it first, install it later. In the next lesson we go through the installer, screen by screen.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find the key for the boot menu of your computer. Often the first screen names it.
2. Start from the stick, and choose Try Ubuntu.
3. Test five things, namely Wi-Fi, sound, touchpad, camera and screen brightness.
4. Restart without the stick. Is everything as before?

## Check yourself

1. You started from the stick with the boot menu. What happens tomorrow, without the stick?

   - The computer looks for the stick and stops
   - It starts from the disk as always
   - It asks for the key again

   <details><summary>Answer</summary>It starts from the disk as always. The boot menu counts only for one start.</details>

2. Must you switch Secure Boot off for Ubuntu?

   - Yes, always
   - No, Ubuntu's boot program is signed
   - Only on laptops

   <details><summary>Answer</summary>No, Ubuntu's boot program is signed. Leave it on. With Ventoy you enrol its key once.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu documentation: Install Ubuntu Desktop
- Microsoft: Secure Boot
- Ventoy documentation: Secure Boot
- MITRE ATT&CK T1542.003 Bootkit

---

Previous: [0.5 Before you install](../../module-0-before-the-first-class/0-05-before-you-install/) · Next: [0.7 The installer, screen by screen](../../module-0-before-the-first-class/0-07-the-installer-screen-by-screen/)
