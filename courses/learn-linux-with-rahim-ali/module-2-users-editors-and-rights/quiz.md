# Module 2 quiz

Questions from the lessons of [Module 2](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 2.1

1. Which user id does root have?

   - a) 1
   - b) 0
   - c) 1000
   - d) 65535

2. A system user has /usr/sbin/nologin as its shell. What does that mean?

   - a) it has no password
   - b) nobody can log in as this user
   - c) it is deleted
   - d) it is root

## Lesson 2.2

3. You open a file in vi and type a word. Strange things happen. Why?

   - a) the file is read-only
   - b) vi starts in Normal mode, where keys are commands
   - c) vi needs sudo
   - d) the keyboard is wrong

4. Which command writes the file and leaves vi?

   - a) :qw
   - b) :q!
   - c) :wq
   - d) Ctrl+X

## Lesson 2.3

5. How do you rename notes.txt to plan.txt?

   - a) rename notes.txt
   - b) cp -r notes.txt plan.txt
   - c) mv notes.txt plan.txt
   - d) rm notes.txt plan.txt

6. A folder holds a.txt, README and .bashrc. What does rm *.* remove?

   - a) all three
   - b) a.txt only
   - c) a.txt and README
   - d) nothing

## Lesson 2.4

7. type cd says it is a shell builtin. Where does cd live?

   - a) in your home folder
   - b) in /usr/bin
   - c) inside the bash program
   - d) in /etc

8. man cd says there is no manual entry. What do you try?

   - a) help cd
   - b) which cd
   - c) info bash cd
   - d) sudo man cd

## Lesson 2.5

9. The second field of a line in /etc/passwd is x. What does it mean?

   - a) no password
   - b) the password is x
   - c) the hash is in /etc/shadow
   - d) the account is locked

10. Where do Documents and Pictures in a new home come from on Ubuntu?

   - a) /etc/skel
   - b) useradd -m
   - c) xdg-user-dirs, at the first desktop login
   - d) /etc/default/useradd

## Lesson 2.6

11. This prints an empty line. Why?

   ```
   echo $shell
   ```

   - a) the shell is broken
   - b) names are case-sensitive, and shell in small letters is not set
   - c) echo needs sudo
   - d) you must use bash -c

12. You type this. Where does bash look for the program?

   ```
   ls
   ```

   - a) in your home folder
   - b) in every folder of the disk
   - c) in the folders listed in PATH
   - d) in /etc

## Lesson 2.7

13. trainee is in the sudo group. You run this. What happens?

   ```
   sudo usermod -G cybersecurity trainee
   ```

   - a) trainee is now in both groups
   - b) trainee is in cybersecurity only, and lost sudo
   - c) nothing, -a is assumed
   - d) an error

14. After this, who owns the files inside Videos?

   ```
   chown trainee:cybersecurity Videos
   ```

   - a) trainee
   - b) the same owner as before
   - c) root
   - d) nobody

## Lesson 2.8

15. What does chmod 640 give?

   - a) owner rw-, group r--, others nothing
   - b) owner r--, group rw-, others nothing
   - c) owner rwx, group r--, others nothing
   - d) everyone rw-

16. A script has mode 711. Can other users run it?

   - a) yes, they have x
   - b) no, the shell must read the script first
   - c) only with sudo
   - d) only the group

## Lesson 2.9

17. notes.txt holds ten lines. You run this. What is in it now?

   ```
   echo hi > notes.txt
   ```

   - a) eleven lines
   - b) one line, hi
   - c) nothing
   - d) an error

18. Which line saves only the error messages of a command?

   - a) cmd > err.txt
   - b) cmd >> err.txt
   - c) cmd 2> err.txt
   - d) cmd &>2 err.txt

## Lesson 2.10

19. Why can you change your own password, when /etc/shadow belongs to root?

   - a) shadow is readable by everyone
   - b) passwd has the setuid bit and runs as root
   - c) your password is in /etc/passwd
   - d) the sticky bit on /etc

20. Everyone may write into /tmp. What stops them deleting your files there?

   - a) nothing
   - b) the setuid bit
   - c) the sticky bit, the t
   - d) an access list
