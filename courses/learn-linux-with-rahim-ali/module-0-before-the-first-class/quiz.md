# Module 0 quiz

Questions from the lessons of [Module 0](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 0.1

1. You start Ubuntu from a stick, write a letter, and restart without the stick. Where is the letter?

   - a) On the stick
   - b) On the disk, in Documents
   - c) Gone, unless you saved it on another drive

2. You want to learn what happens when you delete a system folder. Where do you try it?

   - a) On the computer you work with
   - b) In a virtual machine, after saving its state
   - c) On the stick of a friend

## Lesson 0.2

3. The check says FAILED. What do you do?

   - a) Install anyway, it is only a number
   - b) Delete the file and download it again
   - c) Rename the file
   - d) Change the number in the list

4. A stranger gives you an image together with a list that matches it. Is it safe?

   - a) Yes, the fingerprint matches
   - b) No, the stranger may have made both
   - c) Yes, if the file is large

## Lesson 0.3

5. You have a Ventoy stick and want a second system on it. What do you do?

   - a) Install Ventoy again
   - b) Copy the second ISO file onto the stick
   - c) Format the small partition
   - d) Unpack the ISO file onto the stick

6. What is the most dangerous moment in this lesson?

   - a) Copying the ISO file
   - b) Enrolling the key
   - c) Choosing the disk for the install
   - d) Starting from the stick

## Lesson 0.4

7. Your new laptop does not start from the stick. What do you change first in Rufus?

   - a) The volume label
   - b) The cluster size
   - c) The partition scheme, to GPT
   - d) The persistent partition, to 4 GB

8. Which mode does Ubuntu's own guide tell you to confirm?

   - a) DD Image mode
   - b) ISO Image mode
   - c) Either, it makes no difference

## Lesson 0.5

9. Why do you need the BitLocker key, if you turn BitLocker off anyway?

   - a) The installer asks for it
   - b) Windows may ask for it if something goes wrong on the way
   - c) It makes the disk faster

10. The installer shows no disk at all. What is a likely reason?

   - a) The disk is full
   - b) The disk runs in RAID or RST mode
   - c) Ubuntu needs a second disk

## Lesson 0.6

11. You started from the stick with the boot menu. What happens tomorrow, without the stick?

   - a) The computer looks for the stick and stops
   - b) It starts from the disk as always
   - c) It asks for the key again

12. Must you switch Secure Boot off for Ubuntu?

   - a) Yes, always
   - b) No, Ubuntu's boot program is signed
   - c) Only on laptops

## Lesson 0.7

13. From which moment on is your disk changed?

   - a) When the installer starts
   - b) On the page Disk setup
   - c) When you choose a file system
   - d) When you press Install on the last page

14. Why do you test the keyboard before you choose a password?

   - a) To see that no key is broken
   - b) Because signs lie in other places on another layout
   - c) Because the installer needs a word

## Lesson 0.8

15. What is a mount point?

   - a) The first sector of a disk
   - b) The folder where a partition appears
   - c) The button in the installer
   - d) The name of the disk

16. You want to reinstall the system and keep your files. What helps?

   - a) A larger swap
   - b) A second EFI partition
   - c) A separate partition for /home, not formatted
   - d) MBR instead of GPT

## Lesson 0.9

17. Your laptop is encrypted. It is switched on and you are logged in. A thief takes it out of your hands. Are your files protected?

   - a) Yes, they are encrypted
   - b) No, the disk is open while you work
   - c) Only the folder /home

18. You have one disk with ZFS. It reports a damaged file. Can it repair the file?

   - a) Yes, always
   - b) Yes, from the snapshot
   - c) Normally not, because there is no second copy

## Lesson 0.10

19. You reinstall and want to keep the files in /home. What do you do with that partition?

   - a) Delete it and make it again
   - b) Set the mount point /home, and leave Format empty
   - c) Set the mount point /home, and tick Format
   - d) Nothing, the installer knows it

20. The list shows sda with 32 GB and nvme0n1 with 500 GB. Your laptop has 500 GB. What is sda?

   - a) The laptop's disk
   - b) A copy of the disk
   - c) Most likely your USB stick
   - d) The memory

## Lesson 0.11

21. You ran sudo apt update. Are your programs new now?

   - a) Yes, all of them
   - b) No, only the list is new
   - c) Only the browser

22. On another Linux, you type your password after sudo and nothing appears. What is wrong?

   - a) The keyboard is broken
   - b) You have no right to use sudo
   - c) Nothing. It is hidden on purpose

## Lesson 0.12

23. After an update the system hangs at the start. What do you try first?

   - a) Install Ubuntu again
   - b) Start the older kernel from Advanced options
   - c) Delete the EFI partition

24. The laptop says "No bootable device". What does this tell you about your files?

   - a) They are deleted
   - b) Nothing. Only the way to start was not found
   - c) They are encrypted

## Lesson 0.13

25. Where should your course files live in WSL?

   - a) on C:
   - b) in your Linux home folder
   - c) on the desktop
   - d) anywhere

26. What does a snapshot give you?

   - a) a faster machine
   - b) a way back to an earlier state
   - c) more memory
   - d) a backup of Windows
