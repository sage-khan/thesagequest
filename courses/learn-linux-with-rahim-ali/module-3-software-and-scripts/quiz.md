# Module 3 quiz

Questions from the lessons of [Module 3](README.md). Write down a letter for each, then open [answers.md](answers.md).

## Lesson 3.1

1. Which file would you install on Fedora?

   - a) tree.deb
   - b) tree.rpm
   - c) tree.pkg.tar.zst
   - d) tree.exe

2. You downloaded this file into the folder you are in. How do you install it?

   ```
   tree_2.3.1-1_amd64.deb
   ```

   - a) sudo apt install tree_2.3.1-1
   - b) sudo apt install ./tree_2.3.1-1_amd64.deb
   - c) sudo dpkg tree
   - d) apt install tree.deb

## Lesson 3.2

3. What does the second line print?

   ```
   var='mustansar hussain tarar'; echo ${var::9}
   ```

   - a) mustansar
   - b) ustansar h
   - c) hussain
   - d) nothing

4. What does this print?

   ```
   list=(5 6 7); echo ${list}
   ```

   - a) 5 6 7
   - b) 567
   - c) 5
   - d) an error

## Lesson 3.3

5. [[ 10 < 9 ]] is true. Why?

   - a) bash cannot count
   - b) < compares text, and 1 comes before 9
   - c) 10 is less than 9 in octal
   - d) it is a bug

6. x holds the word hello. Which test is true?

   - a) [[ -z $x ]]
   - b) [[ -n $x ]]
   - c) [[ -d $x ]]
   - d) [[ -e $x ]]

## Lesson 3.4

7. n is 5. How many times does this loop run its body?

   ```
   until [[ $n -gt 3 ]]
   ```

   - a) 5
   - b) 3
   - c) none
   - d) forever

8. A function should hand back the word ready. What works?

   - a) return ready
   - b) echo ready, caught with $( )
   - c) local ready
   - d) exit ready

## Lesson 3.5

9. After sudo cp, the copy shows this. You are not root. Can you run it?

   ```
   -rwxr--r-- root root
   ```

   - a) yes, x is there
   - b) no, x is for the owner only
   - c) only with ./
   - d) only from your home

10. You run this line twice in a row. What do you see?

   ```
   RANDOM=42; echo $RANDOM
   ```

   - a) two different numbers
   - b) the same number twice
   - c) 42 twice
   - d) an error

## Lesson 3.6

11. A folder holds report.zip and notes-zip.txt. Which names does this print?

   ```
   ls | grep .zip
   ```

   - a) report.zip only
   - b) both
   - c) none
   - d) an error

12. Why does one shell show up several times?

   ```
   cut -d: -f7 /etc/passwd | uniq -c
   ```

   - a) uniq is broken
   - b) uniq merges only neighbouring lines
   - c) cut took the wrong field
   - d) -c means copy

## Lesson 3.7

13. What do you see?

   ```
   ls /nosuch && echo found
   ```

   - a) found
   - b) the error, then found
   - c) only the error
   - d) nothing at all

14. You paused a long copy with Ctrl+Z. How does it go on while you keep typing?

   - a) fg
   - b) bg
   - c) jobs
   - d) Ctrl+C

## Lesson 3.8

15. What does the new alias run after this line?

   ```
   alias ll=ls -l
   ```

   - a) ls -l
   - b) ls, after an error
   - c) nothing
   - d) ls -alF

16. In the output of history, where is the command you typed last?

   - a) on the first line
   - b) on the last line
   - c) in ~/.history
   - d) nowhere until you log out

## Lesson 3.9

17. Your folder holds a.zip and b.zip. What happens?

   ```
   find . -name *.zip
   ```

   - a) it finds both
   - b) an error, "paths must precede expression"
   - c) it finds every zip on the disk
   - d) nothing at all

18. What does this keep?

   ```
   find /var/log -mtime +30
   ```

   - a) files changed in the last 30 days
   - b) files changed more than 30 days ago
   - c) files of 30 megabytes
   - d) the 30 newest files

## Lesson 3.10

19. What does bash print?

   ```
   echo $(( 09 + 1 ))
   ```

   - a) 10
   - b) an error, "value too great for base"
   - c) 091
   - d) 9

20. What does bash print?

   ```
   echo $(( 7 / 2 ))
   ```

   - a) 3.5
   - b) 3
   - c) 4
   - d) an error
