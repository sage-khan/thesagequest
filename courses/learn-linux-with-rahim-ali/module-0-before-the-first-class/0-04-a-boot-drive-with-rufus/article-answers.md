# 0.4 A boot drive with Rufus, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. The Windows prompt should read "Verified publisher: Akeo Consulting". Any other name, or "Unknown", means the file did not come from the Rufus site; delete it and download again from rufus.ie.
2. Under Device pick the stick by name and size. Under Boot selection choose SELECT and the Ubuntu image you checked in lesson 0.2.
3. For the Ubuntu image Rufus normally proposes MBR and "BIOS or UEFI". Keep that. GPT with "UEFI (non CSM)" is the choice only when a newer machine refuses the stick.
4. Rufus reports that the image is an ISOHybrid image and offers ISO Image mode, which it recommends, or DD Image mode. Keep ISO Image mode. After the warning that everything on the stick will be destroyed, the bar fills and turns green with READY.
5. File Explorer shows the files of the image, folders such as `boot`, `casper` and `EFI`. In ISO Image mode Rufus makes a FAT32 file system Windows can read, which is why you can still open it. A stick written in DD mode looks empty or unreadable to Windows.
