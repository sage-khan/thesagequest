# 13.2 Autopsy, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps run Autopsy in a virtual machine, so we did not run them on our laptop. They describe what the lesson showed.

1. `sudo snap install autopsy`, then New Case, with a case name, a number and the examiner's name. Autopsy keeps the case in its own folder, separate from the image.
2. On the practice disk, put a document renamed to `.jpg`, a note deleted after writing it, and a text holding a keyword such as "invoice". Image it with ewfacquire as in lesson 13.1.
3. Add Data Source, choose the E01, and leave the box to ignore orphan files in FAT cleared, because an orphan may be what you look for. The time zone setting changes how every time is shown, so choose UTC or write down which zone you chose. Run the file type, extension mismatch, keyword search and recent activity modules.
4. The renamed document shows under extension mismatch, the deleted note under deleted files with a red cross, and the keyword under keyword hits with the line around it. Right-click each to tag it, then Generate Report, HTML.
5. FAT keeps local time without a zone, so the times depend on the machine that wrote them. Write one file at a moment you know, find it in Autopsy, and compare. In the lesson, Linux wrote UTC onto FAT and Autopsy showed it as Pakistan time, five hours early.
