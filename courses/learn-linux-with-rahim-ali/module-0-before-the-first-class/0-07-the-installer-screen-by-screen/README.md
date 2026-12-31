# 0.7 The installer, screen by screen

*Every question it asks, and a good answer*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 0](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## The idea

Many people are afraid of this step. They think that one wrong click will erase the computer. So let us begin with the good news. Nothing is written to your disk until you press install on the last page. Before that, the installer only asks questions, and you can go back as often as you like.

> **Nothing is written to your disk until you press Install on the last page**  
> Until then the Back button is free. Go back as often as you like.

## The first pages

The first page asks for your language. Take the one in which you want to work.

![The language of your new system.](images/inst-01-language.png)

*The language of your new system.*

The second page helps people who do not see, hear or type so well. If you need larger text, switch it on right here.

![Help for seeing, hearing, typing and pointing. It works during the installation too.](images/inst-02-accessibility.png)

*Help for seeing, hearing, typing and pointing. It works during the installation too.*

Then comes the keyboard. Choose the layout that is printed on your keys.

![The layout printed on your keyboard. Type here the special signs that you will use in your password.](images/inst-03-keyboard.png)

*The layout printed on your keyboard. Type here the special signs that you will use in your password.*

And please use this field. Type the special signs that you want in your password. If the layout is wrong, you will type a different password than you think, and the computer will not let you in. After the internet connection you may see this page. There is a newer installer. Take it. It downloads, you close the window, and you start the installer again.

![Update now fetches a newer installer. Then close it and start it again from the dock.](images/man-05-update.png)

*Update now fetches a newer installer. Then close it and start it again from the dock.*

## Try or install

Now you can try Ubuntu first. It runs from the stick, and nothing changes on the computer. Use it to see whether Wi-Fi, sound and screen work.

![Try Ubuntu changes nothing on this computer. Install Ubuntu goes on to the next question.](images/inst-06.png)

*Try Ubuntu changes nothing on this computer. Install Ubuntu goes on to the next question.*

When you are ready, choose install. The next question sounds difficult. Choose interactive. The other two are for companies that install many machines at once.

![Interactive. The other two are for people who install a hundred computers.](images/inst-07-type.png)

*Interactive. The other two are for people who install a hundred computers.*

Which programs do you want? The default selection is a browser and the basic tools.

![Default installs a browser and the basic tools. Extended adds office programs too. Good when your internet is slow.](images/inst-08-apps.png)

*Default installs a browser and the basic tools. Extended adds office programs too. Good when your internet is slow.*

The extended selection brings office programs too. You can add or remove everything later, so this choice is not dangerous. These two boxes are empty at the start. The first one brings drivers for graphics cards and Wi-Fi. If you have an Nvidia card, or your Wi-Fi was dead when you tried Ubuntu, tick it.

![Drivers for graphics and Wi-Fi. Tick it for an Nvidia card, or when Wi-Fi does not work. Music and film formats such as MP3 and MP4.](images/inst-09-optimise.png)

*Drivers for graphics and Wi-Fi. Tick it for an Nvidia card, or when Wi-Fi does not work. Music and film formats such as MP3 and MP4.*

The second one is for music and films.

## The disk

And here is the page where people make mistakes. Erase disk means the whole disk. Not only an old Ubuntu, but also Windows, and all your photos. This page needs its own lessons, and they come next.

![The most important page. Read the red word.](images/inst-10-disk.png)

*The most important page. Read the red word.*

## You and your password

Now the installer wants to know who you are. The first name is for people, and the user name is for the computer. Keep the user name short, in small letters, without a space.

![Your name, a name for the computer, and your user name in small letters. The password, twice. You will type it often, and nobody can look it up for you. Leave this ticked, above all on a laptop.](images/inst-20-account-filled.png)

*Your name, a name for the computer, and your user name in small letters. The password, twice. You will type it often, and nobody can look it up for you. Leave this ticked, above all on a laptop.*

Choose a password that you can remember and others cannot guess. You will type it every day. And leave this box ticked. Without it, anyone who opens the lid is inside. The time zone is only a guess, so look at it.

![The installer guesses the place from your internet address. Look whether it is right.](images/inst-21-timezone.png)

*The installer guesses the place from your internet address. Look whether it is right.*

## The last page

This is the last page, and it is the one you should read slowly.

![Ready to install. All your answers on one page. Unchanged means that nobody touches it. Created and formatted means that it will be new and empty.](images/inst-22-review.png)

*Ready to install. All your answers on one page. Unchanged means that nobody touches it. Created and formatted means that it will be new and empty.*

Scroll down. Every part of every disk is listed. Unchanged means that it stays as it is. If you have files there, this is the word you want to see. Created and formatted means new and empty. Is this really the disk that you want to use? If you have any doubt, press back. Only now press install. The computer works for some minutes, then it asks you to restart and to take out the stick.

![Now it works alone. Leave the stick in until it asks you to remove it.](images/inst-24-installing.png)

*Now it works alone. Leave the stick in until it asks you to remove it.*

## The clock

The time zone from the installer comes back much later in this course. Every line in every log takes its time from this clock.

> **Every log line takes its time from this clock**  
> A wrong time zone, or a clock that drifts, moves every event by minutes or hours. Investigators check the clock before they trust a timeline.

After the installation, timedatectl shows the same moment twice, as local time and as universal time.

![The same moment, as local time and as UTC. The time zone chosen in the installer.](images/time-01-tdc.png)

*The same moment, as local time and as UTC. The time zone chosen in the installer.*

Here is the zone you chose. When an investigator lines up events from several computers, a wrong zone shifts them by hours, so look at it once now.

So read the last page to its end, and then press install. In the next lesson we open the page that we have skipped, and look at how a disk is divided.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Start the installer, or a virtual machine with the Ubuntu image.
2. Go forward page by page, up to Ready to install.
3. Scroll to the end of that page and find a line that says Unchanged.
4. Press Back three times. Nothing has happened to your disk.

## Check yourself

1. From which moment on is your disk changed?

   - When the installer starts
   - On the page Disk setup
   - When you choose a file system
   - When you press Install on the last page

   <details><summary>Answer</summary>When you press Install on the last page. All pages before it only collect your answers.</details>

2. Why do you test the keyboard before you choose a password?

   - To see that no key is broken
   - Because signs lie in other places on another layout
   - Because the installer needs a word

   <details><summary>Answer</summary>Because signs lie in other places on another layout. If the layout is wrong, you type another password than you think, and you cannot log in.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Ubuntu documentation: Install Ubuntu Desktop
- Ubuntu 26.04 release notes
- the installer itself, version 26.04.1
- NIST SP 800-86, section 4.2.3
- man timedatectl

---

Previous: [0.6 Starting from the stick](../../module-0-before-the-first-class/0-06-starting-from-the-stick/) · Next: [0.8 How a disk is divided](../../module-0-before-the-first-class/0-08-how-a-disk-is-divided/)
