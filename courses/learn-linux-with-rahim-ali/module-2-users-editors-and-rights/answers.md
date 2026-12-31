# Module 2 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 2.1

1. **b**, 0. Root is always 0. The first person on the machine gets 1000.

2. **b**, nobody can log in as this user. It can still run a service, but it cannot open a session.

## Lesson 2.2

3. **b**, vi starts in Normal mode, where keys are commands. Press i first. Then your keys are text.

4. **c**, :wq. :wq, or :x. :q! leaves without saving, and Ctrl+X belongs to nano.

## Lesson 2.3

5. **c**, mv notes.txt plan.txt. mv moves the file to a new name. That is a rename.

6. **b**, a.txt only. Only names with a dot inside them. Names that start with a dot are skipped.

## Lesson 2.4

7. **c**, inside the bash program. That is why which cd finds nothing, and help cd works where man cd does not.

8. **a**, help cd. help explains the commands built into bash.

## Lesson 2.5

9. **c**, the hash is in /etc/shadow. Once, the hash stood there. Now it lives in /etc/shadow, which only root reads.

10. **c**, xdg-user-dirs, at the first desktop login. /etc/skel gives the hidden files and anything you add.

## Lesson 2.6

11. **b**, names are case-sensitive, and shell in small letters is not set. $SHELL in capitals holds the value. $shell is another name.

12. **c**, in the folders listed in PATH. In order, until it finds one.

## Lesson 2.7

13. **b**, trainee is in cybersecurity only, and lost sudo. Without -a, -G replaces the list. Always -aG.

14. **b**, the same owner as before. chown changes only what you name. -R goes inside.

## Lesson 2.8

15. **a**, owner rw-, group r--, others nothing. 6 is 4 and 2, read and write. 4 is read. 0 is nothing.

16. **b**, no, the shell must read the script first. Execute alone works for compiled programs, not for scripts.

## Lesson 2.9

17. **b**, one line, hi. One sign overwrites. Two signs add.

18. **c**, cmd 2> err.txt. 2 is the number of the error stream.

## Lesson 2.10

19. **b**, passwd has the setuid bit and runs as root. The s in -rwsr-xr-x.

20. **c**, the sticky bit, the t. On a folder with t, only the file's owner, the folder's owner and root may delete it.
