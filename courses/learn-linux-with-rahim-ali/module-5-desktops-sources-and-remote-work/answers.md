# Module 5 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 5.1

1. **b**, GDM. GDM, the display manager. GNOME starts after you log in.

2. **c**, a protocol between programs and the compositor. The compositor speaks it. On GNOME, that is gnome-shell.

## Lesson 5.2

3. **b**, sudo dnf install htop. dnf, the package manager of the Fedora family. yum points to it too.

4. **b**, to leave memory and processor for the work. And they are managed over the network anyway.

## Lesson 5.3

5. **b**, fetches the package lists from every source. apt upgrade then installs what those lists offer.

6. **b**, the file is opened by tee, running as root. With > the file would be opened by our own shell, without root.

## Lesson 5.4

7. **b**, 30 2 * * *. Minute first, then hour.

8. **b**, the minute. %m is the month, %h its name, %s the seconds since 1970.

## Lesson 5.5

9. **b**, check the fingerprint on the server by another way. Only remove the old entry once you know why the key changed.

10. **b**, its host key. New hardware keeps it, new host keys change it.

## Lesson 5.6

11. **b**, id_ed25519.pub. The public key. The private one never leaves your machine.

12. **b**, a stolen key file is then hard to use. And with ssh-add you type it only once per session.

## Lesson 5.7

13. **b**, -r. -r, small r, copies the folder and all inside it.

14. **b**, only what changed. That is why rsync is the tool for backups.

## Lesson 5.8

15. **b**, names can change between starts. The UUID stays with the file system.

16. **b**, findmnt --verify and mount -a. A mistake found now is not a machine that will not start.

## Lesson 5.9

17. **b**, lvextend -r. Minus r calls resize2fs for ext4.

18. **b**, it is still there. A mirror of N disks survives N minus 1 failing.

## Lesson 5.10

19. **b**, 53. UDP and TCP port 53.

20. **b**, a DHCP server. It is lent for a time, then renewed.
