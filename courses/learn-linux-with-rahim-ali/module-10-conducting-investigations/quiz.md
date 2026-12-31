# Module 10 quiz

Questions from the lessons of [Module 10](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 10.1

1. A phone is found. What comes first?

   - a) take out the SIM
   - b) isolate it from radio networks
   - c) charge it
   - d) reset it

2. Which phase comes after collection?

   - a) reporting
   - b) analysis
   - c) examination
   - d) attribution

## Lesson 10.2

3. Which goes first?

   - a) the disk
   - b) the ARP cache
   - c) archive tapes
   - d) photos of the network layout

4. After the memory is captured, the machine is...

   - a) shut down from the menu
   - b) rebooted
   - c) unplugged
   - d) left for a week

## Lesson 10.3

5. How do you prove the image is identical to the original?

   - a) same size
   - b) same file names
   - c) same hash before and after
   - d) it mounts

6. Which tool copies the good parts of a failing disk first?

   - a) cp
   - b) tar
   - c) ddrescue
   - d) rsync

## Lesson 10.4

7. What is static analysis?

   - a) running it and watching
   - b) reading it without running it
   - c) deleting it
   - d) sending it to a friend

8. Where did our sample hide to start again at login?

   - a) /etc/passwd
   - b) ~/.config/autostart
   - c) /tmp
   - d) the trash

## Lesson 10.5

9. Why not just overwrite an SSD to clean it?

   - a) it is too slow
   - b) spare cells and wear levelling hide old copies
   - c) SSDs cannot be written
   - d) it voids the warranty

10. After recovery, why log more closely for a while?

   - a) to fill the disk
   - b) systems attacked once are often attacked again
   - c) the law says so
   - d) to test the logs

## Lesson 10.6

11. Which two bytes end a valid MBR?

   - a) 00 00
   - b) EE FF
   - c) 55 AA
   - d) 80 83

12. In an MBR entry, the bytes 00 08 00 00 at bytes 8 to 11 mean:

   - a) sector 8
   - b) sector 2048
   - c) 8 MB
   - d) partition 8

## Lesson 10.7

13. What does FAT do to a file's name when it is deleted?

   - a) erases the whole entry
   - b) replaces the first byte with E5
   - c) moves it to a recycle list
   - d) nothing

14. The partition table is gone. How did we find the partition?

   - a) by guessing
   - b) from the FAT32 signature in its boot sector
   - c) from the file names
   - d) it cannot be found

## Lesson 10.8

15. How do you prove a byte range holds the whole book?

   - a) it starts with the title
   - b) the hash of those bytes matches the book's hash
   - c) the file size
   - d) it ends with a full stop

16. A note was changed in the image. What shows it?

   - a) its modification time
   - b) its name
   - c) a hash of the image taken before
   - d) nothing

## Lesson 10.9

17. Why did the process list fail?

   - a) the capture was damaged
   - b) no symbol table for that exact kernel
   - c) Volatility cannot read Linux
   - d) the VM was off

18. Where can memory survive on a machine that is already off?

   - a) nowhere
   - b) in the hibernation image, swap and crash dumps
   - c) only in the BIOS
   - d) in the screen
