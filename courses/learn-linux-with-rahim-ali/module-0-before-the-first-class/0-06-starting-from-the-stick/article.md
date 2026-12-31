# The First Five Seconds

*An article to go with lesson 0.6 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

The stick is written and the files are backed up. Now the computer has to start from the stick instead of its own disk, and this is where many first attempts quietly fail. The laptop boots Windows as always, and the owner decides Linux "does not work here".

Rahim's lesson starts one step earlier than most guides. Before it tells you which key to press, it explains what the computer is doing in those first seconds. Once you can picture that, the key, the menu and the odd blue screens all make sense.

## What Happens After the Button?

You press the power button, and a small program on the main board wakes up. It is called the firmware. It tests the memory, the keyboard and the other parts, which is the power-on self-test. Then it goes from drive to drive looking for something it can start, and it starts the first one that fits.

On your laptop, the first one that fits is the internal disk with Windows. So the job of this lesson is to tell the firmware, just once, to take the stick.

## The Boot Menu

The gentlest way is the boot menu. It is a choice for one start only. Tomorrow the computer goes back to its own disk, and nothing in the settings has changed.

Every maker picks a different key. Ubuntu's install guide says F12 is the most common one on PCs, with Escape, F2 and F10 as common alternatives, and adds that a brief message on the first screen often names the right key (Canonical, ubuntu.com, 2026) [1].

| Key | Where you often find it |
|---|---|
| F12 | the most common boot menu key |
| Escape, F10, F2 | common alternatives |
| the first screen | often prints the right key for a moment |
| the maker's manual | decides, when the screen says nothing |

The moment is short, so the lesson is precise about it.

1. Shut the computer down completely and put the stick in.
2. Press the power button.
3. Start pressing the key at once. Ubuntu's guide says to hold it; Rahim taps it again and again. Either way, you want to be pressing in the first second.
4. In the menu, choose the line with your stick. If it appears twice, take the one marked UEFI.

## Who Asked for a Signature?

That last step raises the question of what UEFI is. The older firmware, BIOS, looked only at the very beginning of the disk for a small piece of start-up code. The newer kind, UEFI, looks for a boot file on a small partition of its own. Microsoft's hardware guide calls it the EFI System Partition and says simply, "The device boots to this partition" (Microsoft, learn.microsoft.com, 2022) [2]. You will meet that partition again when we divide the disk in lesson 0.8.

UEFI can do one more thing. It can ask every boot program for a signature before it lets it run. That is Secure Boot, and Microsoft's own description is short. "When the PC starts, the firmware checks the signature of each piece of boot software" (Microsoft, learn.microsoft.com, March 2026) [3]. If the signatures are valid, the start goes on. If not, it stops.

Ubuntu passes that check as it comes. Its security documentation explains how. The first piece Ubuntu boots, a small program called shim, is signed by Microsoft, and the GRUB boot loader after it is signed by Canonical. Since Ubuntu 18.04, Secure Boot verifies the boot loader, the kernel and the kernel modules (Canonical, documentation.ubuntu.com, 2026) [4]. So the lesson's advice is simple. Leave Secure Boot on.

A side note for the curious. Those signatures rest on certificates, and certificates expire. Microsoft is replacing the Secure Boot certificates it first issued in 2011, which began expiring in June 2026 (Microsoft, learn.microsoft.com, March 2026) [3]. If an older machine asks for a firmware update this year, that may well be the reason.

## The Blue Page From Ventoy

If you made the stick with Ventoy, the first start on each computer may show a blue page about a security violation. Ventoy's key is unknown to the firmware. You enrol it once per computer, and once more after a Ventoy version that brings a new key (Ventoy, ventoy.net) [5]. We went through those pages in lesson 0.3. After that, Ventoy's menu appears and you choose the Ubuntu image.

## When It Does Not Work

The lesson closes the theory with a short table of what to try, in the order to try it.

| What you see | What to try |
|---|---|
| Windows starts as always | you were too late, or it is another key. Shut down and press earlier |
| The stick is not in the menu | another USB port, then write the stick again |
| A message about security or a signature | with Ventoy, enrol its key. Or write the stick with Rufus |
| A black screen after the Ubuntu menu | start again and choose the entry with safe graphics |

Notice what is missing from that table. Switching Secure Boot off is not on it. That is a last resort for odd hardware, and you would turn it back on afterwards.

## Try Before You Buy

Once the stick has started, the installer offers to try Ubuntu first. Take that offer, and take your time. Nothing on the computer changes while you try.

Test the things you use every day.

- Wi-Fi, and whether it finds your own network
- sound from the speakers and from headphones
- the touchpad, including scrolling with two fingers
- the camera and the microphone, if you use video calls
- an external screen, if you have one

Anything that fails here will fail after the install too. Much of it can be fixed, often with a driver in lesson 0.11, but it is far better to know now than to find out on Monday morning.

## Exercises

Do these before the next lesson. Allow twenty minutes.

1. Look up the boot menu key for your computer model, or watch the first screen closely.
2. Use the boot menu, choose the UEFI line, and reach the Ubuntu desktop.
3. Wi-Fi, sound, touchpad, camera and screen. Write down anything that fails.
4. In the firmware settings or in Windows System Information, note whether Secure Boot is on. Leave it on.
5. Restart without the stick. Windows must start exactly as before.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You used the boot menu today. What happens tomorrow, without the stick?
   <details><summary>Answer</summary>The computer starts from its own disk as always. The boot menu counts for one start only.</details>
2. Must you switch Secure Boot off to run Ubuntu?
   <details><summary>Answer</summary>No. Ubuntu's first-stage boot program is signed by Microsoft and its boot loader by Canonical, so leave Secure Boot on.</details>
3. The stick appears twice in the boot menu. Which line do you pick?
   <details><summary>Answer</summary>The one marked UEFI. The other starts the stick in the old BIOS way.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Try it first, install it later. The next lesson goes through the installer, screen by screen.

## References

1. Canonical, 15 October 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.
2. Microsoft, 1 July 2022, "UEFI/GPT-based hard drive partitions," Microsoft Learn, https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/configure-uefigpt-based-hard-drive-partitions?view=windows-11. Accessed 20 December 2026.
3. Microsoft, 10 March 2026, "Secure boot," Microsoft Learn, https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/oem-secure-boot. Accessed 20 December 2026.
4. Canonical, 2026, "UEFI Secure Boot," Ubuntu security documentation, https://documentation.ubuntu.com/security/security-features/platform-protections/secure-boot/. Accessed 20 December 2026.
5. Ventoy, "About Secure Boot in UEFI mode," ventoy.net, https://www.ventoy.net/en/doc_secure.html. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
