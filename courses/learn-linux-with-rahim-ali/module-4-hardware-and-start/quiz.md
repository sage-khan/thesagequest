# Module 4 quiz

Questions from the lessons of [Module 4](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 4.1

1. Inside a container, uname -r shows the host's kernel. Why?

   - a) it copies the kernel
   - b) containers share the host's kernel
   - c) uname is broken
   - d) it is a VM after all

2. Which of these is built on KVM?

   - a) Hyper-V
   - b) VMware ESXi
   - c) virt-manager guests on Linux
   - d) VirtualBox

## Lesson 4.2

3. An ordinary user types this. What happens?

   ```
   rmmod usbhid
   ```

   - a) the keyboard stops at once
   - b) Operation not permitted
   - c) the module file is deleted
   - d) it asks to reboot

4. Why use modprobe rather than insmod?

   - a) it is faster
   - b) it loads the modules a module needs
   - c) it works without root
   - d) it compiles the module

## Lesson 4.3

5. GRUB has loaded the kernel and the initramfs. Which one runs first?

   - a) the initramfs
   - b) the kernel
   - c) systemd
   - d) the firmware again

6. An ordinary user on Ubuntu types this. What happens?

   ```
   dmesg
   ```

   - a) the kernel's messages appear
   - b) Operation not permitted
   - c) it asks for a password
   - d) nothing at all

## Lesson 4.4

7. You set GRUB_TIMEOUT=5 and restarted. No menu. What did you forget?

   - a) a new kernel
   - b) sudo update-grub
   - c) to edit grub.cfg by hand
   - d) to press Ctrl-x

8. Where does your own menu entry belong?

   - a) /boot/grub/grub.cfg
   - b) /etc/grub.d/40_custom
   - c) /boot/efi
   - d) /etc/fstab

## Lesson 4.5

9. A disk has 4,194,304 sectors of 512 bytes. How big is it?

   - a) 512 MiB
   - b) 1 GiB
   - c) 2 GiB
   - d) 4 GiB

10. You typed n, t and a in fdisk, then pressed q. What changed on the disk?

   - a) everything
   - b) only the type
   - c) nothing
   - d) only the boot flag

## Lesson 4.6

11. Which signal can a program not catch or ignore?

   - a) TERM
   - b) INT
   - c) KILL
   - d) HUP

12. free shows 2.7 Gi free and 4.1 Gi available. About how much can new programs use?

   - a) 2.7 Gi
   - b) 4.1 Gi
   - c) 5.3 Gi
   - d) 1.2 Gi

## Lesson 4.7

13. You started a service with systemctl start. Will it run after the next restart?

   - a) always
   - b) only if it is enabled
   - c) never
   - d) only if it is active

14. Where would you look for sudo attempts on Ubuntu?

   - a) /var/log/messages
   - b) /var/log/auth.log
   - c) /var/log/kern.log
   - d) /boot

## Lesson 4.8

15. You change the time zone. What happens to the clock underneath?

   - a) it moves forward
   - b) it moves back
   - c) nothing, it stays in UTC
   - d) it stops

16. rotate 4 and weekly. How long do old syslog copies stay?

   - a) four days
   - b) four weeks
   - c) four months
   - d) for ever
