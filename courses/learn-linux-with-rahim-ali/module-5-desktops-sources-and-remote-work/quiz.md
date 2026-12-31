# Module 5 quiz

Questions from the lessons of [Module 5](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 5.1

1. Which program shows the login screen on Ubuntu?

   - a) GNOME Shell
   - b) GDM
   - c) Xwayland
   - d) systemd

2. What is Wayland?

   - a) a desktop
   - b) a display manager
   - c) a protocol between programs and the compositor
   - d) a toolkit

## Lesson 5.2

3. On Fedora, which command installs htop?

   - a) apt install htop
   - b) sudo dnf install htop
   - c) snap htop
   - d) rpm htop

4. Why do servers usually run without a desktop?

   - a) Linux servers cannot show one
   - b) to leave memory and processor for the work
   - c) SSH does not allow it
   - d) a desktop needs a licence

## Lesson 5.3

5. What does apt update do?

   - a) installs newer packages
   - b) fetches the package lists from every source
   - c) updates the kernel only
   - d) removes old keys

6. Why do we write the source line with sudo tee?

   - a) tee is faster than echo
   - b) the file is opened by tee, running as root
   - c) echo cannot write text
   - d) apt reads only files made by tee

## Lesson 5.4

7. Which line runs every day at 02:30?

   - a) 2 30 * * *
   - b) 30 2 * * *
   - c) * * 2 30 *
   - d) 30 * 2 * *

8. What does %M give in a date format?

   - a) the month
   - b) the minute
   - c) the month's name
   - d) seconds since 1970

## Lesson 5.5

9. SSH warns that the host key has changed. What do you do first?

   - a) remove the entry and log in
   - b) check the fingerprint on the server by another way
   - c) switch to telnet
   - d) reinstall SSH

10. What does a host's fingerprint come from?

   - a) its hardware
   - b) its host key
   - c) its IP address
   - d) its password

## Lesson 5.6

11. A cloud provider asks for your SSH key. Which file do you give?

   - a) id_ed25519
   - b) id_ed25519.pub
   - c) known_hosts
   - d) authorized_keys

12. Why put a passphrase on a key?

   - a) SSH refuses keys without one
   - b) a stolen key file is then hard to use
   - c) it makes logins faster
   - d) the server needs it

## Lesson 5.7

13. You copy a folder with scp and get "not a regular file". What is missing?

   - a) -R
   - b) -r
   - c) sudo
   - d) a slash

14. You run the same rsync twice. What travels the second time?

   - a) everything again
   - b) only what changed
   - c) nothing ever
   - d) only folders

## Lesson 5.8

15. Why does fstab name disks by UUID rather than sda or sdb?

   - a) UUIDs are shorter
   - b) names can change between starts
   - c) sda only works for USB
   - d) the kernel cannot read names

16. You added a line to fstab. What do you run before restarting?

   - a) nothing
   - b) findmnt --verify and mount -a
   - c) rm /etc/fstab.bak
   - d) mkfs on the disk again

## Lesson 5.9

17. Which command grows a logical volume and its file system together?

   - a) vgextend
   - b) lvextend -r
   - c) pvcreate
   - d) mkfs.ext4

18. A ZFS mirror of two disks loses one disk. What happens to the data?

   - a) it is all lost
   - b) it is still there
   - c) it becomes read-only forever
   - d) only the snapshots remain

## Lesson 5.10

19. On which port does plain DNS travel?

   - a) 22
   - b) 53
   - c) 67
   - d) 443

20. Your address line says dynamic. Who gave the address?

   - a) you typed it
   - b) a DHCP server
   - c) the DNS server
   - d) the kernel chose it
