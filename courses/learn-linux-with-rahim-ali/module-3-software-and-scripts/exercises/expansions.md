# What the Shell Fills In

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). Goes with lesson [3.2](../3-02-variables/).

Lesson 3.2 showed that bash is a small programming language, which does sums, keeps variables and lists, and swaps text into a
command before the command starts. These tasks practise each kind of swap, the shell's expansions, on small examples of our
own. Work in a scratch folder, `mkdir -p ~/expand && cd ~/expand`, so that nothing you make gets in the way.

## Variables and Sums

1. Put your name in a variable `NAME` and greet yourself with `echo`.
2. Work out `7 + 3 * 4` and `(7 + 3) * 4` with `$(( ))`. Why do the two answers differ?
3. What are `2 ** 10`, `17 / 5` and `17 % 5` in bash arithmetic? What happened to the fraction in `17 / 5`?
4. Several assignments can stand on one line, and bash does them from left to right. Start with `A=0 B=1`, then run this line
   again and again, printing `A` each time, and watch the numbers that appear:

   ```
   C=$((A + B)) A=$B B=$C; echo $A
   ```

   Which famous sequence is it? You will write it properly with a loop in the next exercise.

## Braces

5. On a ship the day is cut into watches. Print every pair of a watch and a book with `echo {first,middle,morning}/{log,orders}`,
   then make all six folders with one `mkdir -p` and count the folders with `find . -type d | wc -l`. Why is the count 10 and
   not 6?
6. Quotes can stand inside braces. Make `echo` print `middle watch, morning watch, forenoon watch,` from one brace
   expression.
7. Print the numbers 01 to 12 with their leading zero, then every second letter from `a` to `e`, then 10 down to 1 in steps of 3.

## Output as Input

8. Make a small file:

   ```
   printf 'Linux is only the kernel\nthe shell is what you talk to\nand bash is one shell among many\n' > lines.txt
   ```

   Run `wc lines.txt`. Then catch its output in a variable with `$( )` and print the variable without quotes. Why do the
   spaces between the numbers shrink?
9. Turn that output into a list, `OUT=($OUT)`. Which item holds the number of words, and which the number of characters? How
   many items does the list have?
10. Work out the average number of characters per word, first with `$(( ))`, then to two decimals with `bc`. Why do the two
    answers differ?

## A Name That Points to a Name

11. Set `ANSWER=42`, `QUESTION=ANSWER` and `WHAT=QUESTION`. `${!QUESTION}` follows one pointer (lesson 3.2). What does
    `${!WHAT}` print? Get to 42 from `WHAT` in two steps without `eval`, then in one line with `eval`.
12. Give `diff` two sorted lists without making a sorted file of either. Make `one.txt` with the lines b, a, c and `two.txt`
    with c, b, d, then compare `<(sort one.txt)` with `<(sort two.txt)`. The `<( )` form is process substitution; what does
    the shell hand to `diff` in its place? (`echo <(true)` shows you.)

## A Puzzle

13. Reverse the word `TERMINAL` so that it prints `LANIMRET`, three ways.
    - With the program `rev`, which does it for you.
    - With a loop over the letters from the last to the first, using `${WORD:i:1}` and `${#WORD}`. Come back to this one after
      lesson 3.4 if loops are new to you.
    - With nothing but expansions. A brace expression can count down (`{7..0}`), but braces are expanded before variables,
      so `{$LEN..0}` does not count. `eval` gives the shell a second pass, and with care a third. Turn on `set -x` while you
      try, so that you can see what each pass made of your line.

The answers are in [expansions-answers.md](expansions-answers.md). Try every task first.
