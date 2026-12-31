# Module 4 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 4.1

1. **b**, containers share the host's kernel. Only the files and programs are the container's own.

2. **c**, virt-manager guests on Linux. The other three each bring a hypervisor of their own.

## Lesson 4.2

3. **b**, Operation not permitted. Changing the kernel needs root. Even with sudo, rmmod only unloads, the file stays.

4. **b**, it loads the modules a module needs. insmod takes one file. modprobe looks up what that module depends on and loads it too.

## Lesson 4.3

5. **b**, the kernel. The kernel starts, unpacks the initramfs, and runs the small init inside it.

6. **b**, Operation not permitted. dmesg_restrict is 1. Use sudo dmesg, or journalctl -k if you are in the adm group.

## Lesson 4.4

7. **b**, sudo update-grub. GRUB reads grub.cfg, not the settings file. update-grub writes grub.cfg from them.

8. **b**, /etc/grub.d/40_custom. grub.cfg is written again by every update-grub. 40_custom is copied into it each time.

## Lesson 4.5

9. **c**, 2 GiB. 4,194,304 times 512 is 2,147,483,648 bytes. Divide by 1024 three times and you get 2 GiB.

10. **c**, nothing. fdisk keeps changes in memory. Only w writes them.

## Lesson 4.6

11. **c**, KILL. KILL, and STOP, go straight to the kernel. The program never gets a say.

12. **b**, 4.1 Gi. available includes the cache Linux will hand back.

## Lesson 4.7

13. **b**, only if it is enabled. start is for now. enable is for every boot.

14. **b**, /var/log/auth.log. auth.log, or the journal. Ubuntu has no messages file.

## Lesson 4.8

15. **c**, nothing, it stays in UTC. The zone only changes how the time is shown.

16. **b**, four weeks. One new copy a week, four kept.
