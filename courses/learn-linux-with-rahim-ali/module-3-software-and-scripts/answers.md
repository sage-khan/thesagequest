# Module 3 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 3.1

1. **b**, tree.rpm. Fedora and Red Hat use .rpm, installed with dnf.

2. **b**, sudo apt install ./tree_2.3.1-1_amd64.deb. The ./ and the full name with .deb tell apt it is a file.

## Lesson 3.2

3. **a**, mustansar. No start means 0. That makes nine letters, m u s t a n s a r.

4. **c**, 5. Without an index, the first item. ${list[@]} gives all.

## Lesson 3.3

5. **b**, < compares text, and 1 comes before 9. For numbers, use -lt.

6. **b**, [[ -n $x ]]. -n means not empty. -z would be true for an empty x.

## Lesson 3.4

7. **c**, none. until runs while the test is false. 5 > 3 is already true.

8. **b**, echo ready, caught with $( ). return takes only a number from 0 to 255.

## Lesson 3.5

9. **b**, no, x is for the owner only. The owner, root, has x. You fall under others, with r only. 755 fixes it.

10. **b**, the same number twice. The same seed gives the same sequence.

## Lesson 3.6

11. **b**, both. The dot means any character, so -zip matches too. '\.zip$' finds only real .zip files.

12. **b**, uniq merges only neighbouring lines. Sort first, as in sort | uniq -c.

## Lesson 3.7

13. **c**, only the error. The listing failed, so && skips the echo.

14. **b**, bg. bg resumes it behind. fg would take the prompt away.

## Lesson 3.8

15. **b**, ls, after an error. Without quotes the space splits the line. The alias gets only the first word, and bash complains about the rest.

16. **b**, on the last line. Newest last. The file on the disk is ~/.bash_history, written when bash closes.

## Lesson 3.9

17. **b**, an error, "paths must precede expression". bash turns *.zip into a.zip b.zip, and find gets one name too many. Quote the pattern.

18. **b**, files changed more than 30 days ago. Plus means more than. Minus 7 means within the last 7 days.

## Lesson 3.10

19. **b**, an error, "value too great for base". A leading zero makes 09 an octal number, and octal has no 9. 10#09 gives 9.

20. **b**, 3. bash keeps whole numbers and drops the rest. awk would give 3.5.
