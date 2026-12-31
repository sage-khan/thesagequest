# 0.9 Normal, LVM, encrypted or ZFS, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

1. An honest answer for most laptops without encryption is "everything", the documents, the browser's saved sessions and the email, because anybody who takes the disk out can read it on another computer. The login password does not protect a disk that is read elsewhere.
2. The page offers no encryption, encryption with a passphrase, hardware-backed encryption, LVM, and ZFS with and without a passphrase.
3. Without encryption the summary shows the EFI partition and one large ext4 partition for `/`. With a passphrase it shows the EFI partition, a separate `/boot` of about 2 GB, and a large encrypted partition that holds LVM, with `/` inside it.
4. The page warns that if you lose the passphrase, your data is lost, and it offers no recovery key for this choice. Write the warning down as it is shown on your screen, since its wording changes between versions.
5. A reasoned answer names the risk. "Passphrase, because this laptop travels with me." "No encryption on the desktop at home that never leaves the room, with backups on another disk." "Hardware-backed, if the computer meets its conditions and I keep the recovery key on paper."
