# Module 1 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 1.1

1. **b**, the kernel. Linux is the kernel. Ubuntu, Debian and Fedora are distributions built around it.

2. **c**, cat /etc/os-release. uname -r gives the version of the kernel. The file /etc/os-release names the distribution.

## Lesson 1.2

3. **b**, bash. The Terminal app and Konsole are windows. Bash is the program inside the window that reads your commands.

4. **b**, cd is part of bash itself. A builtin lives inside the shell. There is no separate program for it on the disk.

## Lesson 1.3

5. **b**, your own password. sudo asks for your own password, and only users it trusts may use it.

6. **c**, nothing. It only fetches the new lists. sudo apt upgrade installs the new versions.

## Lesson 1.4

7. **b**, the load is going down. The first number is the last minute, the last is the last 15 minutes. The recent load is lower.

8. **b**, df -h. free shows memory. df shows the disks, by the folder where each is mounted.

## Lesson 1.5

9. **b**, /home/student. Two dots are the folder above the one you are in.

10. **b**, ls -a. The letter a stands for all. A dot at the start of the name only hides the file from the usual list. It does not protect it.
