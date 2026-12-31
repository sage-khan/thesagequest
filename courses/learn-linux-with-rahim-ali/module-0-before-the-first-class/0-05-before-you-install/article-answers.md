# 0.5 Before you install, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. The test is whether the three files open from the external disk with the computer's own disk out of the picture, for instance on another computer. A document that opens and shows its last page is proof; a file name in a folder is not.
2. Sign in at account.microsoft.com/devicerecoverykey. Each key is 48 digits in eight groups, listed under the name of the computer. If no key is listed and BitLocker is on, run `manage-bde -protectors -get C:` in an administrator terminal, which prints the recovery password. Paper, away from the laptop, because a key kept on the encrypted disk is lost with it.
3. Control Panel, Power Options, "Choose what the power buttons do". The tick is called "Turn on fast startup (recommended)". If the options are greyed out, press "Change settings that are currently unavailable" first. For the install, untick it and shut down completely.
4. File Explorer, This PC, shows the free space of drive C. With less than 50 GB free, either clear space or plan to install on a second disk. Ubuntu's minimum is 25 GB, which fills quickly.
5. In Windows, Device Manager lists the controller under "Storage controllers"; a name with "RST", "RAID" or "VMD" means RST is in use, and "Standard SATA AHCI Controller" or a plain NVMe controller means AHCI. The firmware shows the same setting, often called SATA Operation. Change nothing, because switching it without preparing Windows ends in INACCESSIBLE BOOT DEVICE.
