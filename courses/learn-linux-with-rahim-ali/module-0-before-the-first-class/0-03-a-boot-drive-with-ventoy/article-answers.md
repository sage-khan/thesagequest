# 0.3 A boot drive with Ventoy, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These tasks happen on your own stick and computer, so the answers say what you should see.

1. In `lsblk` the stick is the line whose size matches the stick, usually `sdb` or `sdc` with `RM` set to 1, which marks a removable disk. In Disk Management it is the disk marked Removable. Never trust the letter alone, since it can change from one start to the next.
2. On Windows, `Ventoy2Disk.exe` shows the stick with its size; on Linux, `sudo sh Ventoy2Disk.sh -i /dev/sdX` prints name, model and size and asks twice. If the size you read aloud is not the stick's, stop with `n`.
3. Copy the `.iso` file onto the large partition labelled `Ventoy`, as you would copy any file. Wait until the copy has finished, then use "Safely Remove" on Windows or the eject button in Files on Ubuntu, because the system may still be writing.
4. The Ventoy menu lists the image by its file name. Choosing nothing and switching off is fine; nothing was written to the computer.
5. On a computer with Secure Boot, the blue "Verification failed" screen appears the first time. Choose to enrol the key from the stick, `ENROLL_THIS_KEY_IN_MOKMANAGER.cer`, confirm and reboot. Note the date and the computer, because the key stays in that computer's list until you remove it.
