# Nothing Happens Until You Press Install

*An article to go with lesson 0.7 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

A lot of people are afraid of the installer. They picture one wrong click wiping the computer, and so they either never start or they rush through every page to get the fear over with. Rahim opens this lesson with the fact that removes most of that fear.

Nothing is written to your disk until you press Install on the very last page. Before that, the installer only asks questions. You can go back as often as you like, and you can close it and walk away.

With that in mind, here is the installer of Ubuntu 26.04.1, page by page, as we saw it in our lab.

## Language and Accessibility

The first page asks for your language. Take the one you want to work in. One small surprise is worth knowing. The live session itself is not localised in 26.04, so the desktop around the installer stays in English, and installing in another language needs internet access to download the language packs (Canonical, documentation.ubuntu.com, 2026) [1].

The second page is for people who do not see, hear or type easily, with settings for larger text, zoom and more. If you need the screen reader and cannot reach that page without it, the release notes give a shortcut that turns it on at once, Super+Alt+S, where Super is usually the Windows key [1].

## The Keyboard, and Your Future Password

Then comes the keyboard layout. Choose the layout printed on your keys, and then use the test field below it.

This is the one page whose mistake shows up days later. If the layout is wrong, the special characters sit in other places. You type what you think is your password during setup, and you type something else every morning after. Type the symbols you plan to use in your password into that field now, and check that they come out as you expect.

## The Installer Updates Itself

After you connect to the internet, a page may say that an update is available for the installer. Take it. It downloads, you close the window, and you start the installer again from the dock. In our lab, after such an update, the page that offers to try Ubuntu did not appear again. That is normal.

## Try or Install, and What Kind

If that page does appear, it offers to try Ubuntu first. Trying runs everything from the stick and changes nothing on the computer. When you are ready, choose Install.

The next question sounds harder than it is. Choose Interactive. Ubuntu's guide calls it "the standard route for most users", while the automated options let advanced users define an installation beforehand to set up many systems the same way (Canonical, ubuntu.com, 2026) [2].

## Programs and Drivers

Which programs do you want? The guide describes the default selection as "the basic essentials", and says the extended selection adds office tools and utilities [2]. You can add or remove everything later, so this choice is harmless. The extended selection is handy on a computer with slow internet, since it saves downloading those programs afterwards.

The next page, "Optimise your computer", has two boxes that started empty in our lab.

- The first installs third-party drivers, for example for Nvidia graphics or a Wi-Fi chip.
- The second adds support for more media formats, such as MP3 and MP4.

Ubuntu's guide recommends enabling both [2]. The lesson's rule of thumb is to tick the first one at least if you have an Nvidia card, or if your Wi-Fi was dead when you tried Ubuntu from the stick.

## The Page Where People Lose Photos

Next is the disk page. This is where real mistakes happen. "Erase disk and install Ubuntu" means the whole disk. An old Ubuntu goes, Windows goes, and every photo on that disk goes with them. The page needs lessons of its own, and the next three are exactly that. For now, look at it and do not choose.

## Who Are You?

Then the installer asks about you. The first name is for people, and the user name is for the computer. Keep the user name short, in lower case and without spaces, because you will type it in commands for years.

Choose a password you can remember and others cannot guess. You will type it every day, and it is also the password that `sudo` asks for when you run a command as administrator.

Leave the box "Require my password to log in" ticked. Without it, anyone who opens the lid is inside. The option "Use Active Directory" is for company networks and can be ignored at home.

The time zone is guessed from your internet address. Look at it before you move on.

## The Last Page Is the Only One That Counts

This is the page to read slowly, and Rahim slows down for it. Scroll to the end, since the list does not fit on one screen. Every partition of every disk is listed, with a word beside it that says what will happen to it.

| Word on the page | What it means |
|---|---|
| Unchanged | the partition stays exactly as it is |
| Created and formatted | it is new and empty, and anything there before is gone |
| Resized | it was made smaller to make room, when installing beside another system |

If you have files somewhere, the word you want to see beside that partition is "Unchanged". Then look at the line that names the installation disk. Is it really the disk you meant? The stick can appear in that list too. If anything makes you hesitate, press Back. Back costs nothing at this point.

Only then press Install. The computer works for some minutes while a slide show runs. The small terminal sign at the bottom right shows what is being done, if you are curious. At the end it asks you to restart, to take out the stick, and to press Enter.

## Exercises

This one is safe, and it takes fifteen minutes. Do it in a virtual machine or from the stick.

1. Start the installer and go through every page up to the last one, without installing.
2. On the keyboard page, type the special characters of a password you might use. Check each one.
3. Scroll to the end. Find the word "Unchanged" and the line that names the installation disk.
4. Press Back three times and close the installer.
5. Note which drives the installer listed, with their sizes.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. From which moment on is your disk changed?
   <details><summary>Answer</summary>From the moment you press Install on the last page. Not one second earlier.</details>
2. Why did we test the keyboard?
   <details><summary>Answer</summary>On another layout the characters lie in other places, and then your password is not the one you think it is.</details>
3. The last page says "Created and formatted" beside the partition that holds your photos. What do you do?
   <details><summary>Answer</summary>Press Back. That partition would be emptied. Go back to the disk page and choose again.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Read the last page to its end, and then press Install. The next lesson opens the disk page we skipped and looks at how a disk is divided.

## References

1. Canonical, 13 October 2026, "Ubuntu 26.04 LTS changes since 25.10," Ubuntu release notes, https://documentation.ubuntu.com/release-notes/26.04/changes-since-previous-interim/. Accessed 20 December 2026.
2. Canonical, 15 October 2026, "Install Ubuntu Desktop," Ubuntu Desktop documentation, https://ubuntu.com/desktop/docs/en/26.04/tutorial/install-ubuntu-desktop/. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
