# Functions, Loops and a Little Game

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). Goes with lessons [3.3](../3-03-input-and-conditions/) and [3.4](../3-04-case-loops-functions/).

Lessons 3.3 and 3.4 gave you conditions, `read`, `case`, loops and functions. Here you put them together in small functions
typed straight into the terminal. When a function grows past a few lines, write it in a file instead, `nano fun.sh`, and load
it into your shell with `source fun.sh`, so that a typing slip does not cost you the whole function.

## Small Functions

1. Write a function `lower` that prints all its arguments in small letters. `lower SALAAM Karachi` should print
   `salaam karachi`. `tr` and a here-string (`<<<`) will do it.
2. Write `table N`, which prints the multiplication table of N from 1 to 10 with a `while` loop, one line per row, in the form
   `7 x 3 = 21`. Keep the counter `local`.
3. Write `fib N`, which prints the first N numbers of the sequence 0, 1, 1, 2, 3, 5 and so on, one per line, the sequence you
   met by hand in the exercise of lesson 3.2. What does `fib 10` end with?

## Which Watch Is It?

At sea the day is split into watches. The middle watch runs from midnight to 0400, the morning watch to 0800, the forenoon to
noon and the afternoon to 1600. The two short dog watches follow, 1600 to 1800 and 1800 to 2000, and the first watch takes
the ship to midnight. The dog watches are there so that the same people are not on watch at the same hours every day.

4. Write `watch HOUR`, which takes an hour from 00 to 23 and prints, for instance, `At 17 hours it is the first dog watch`.
   Use `if` and `elif` with arithmetic tests.
5. Write the same function again with `case`, matching patterns such as `[0-3]` and `1[2-5]`. Make it print a message to
   standard error and return 1 for an hour that does not exist, such as 25.
6. Try your functions with `08` and `09`. If one of them complains about "value too great for base", what has bash taken the
   leading zero to mean, and how do you stop it? (Lesson 3.10 met the same trap.)

## Dice and a Quiz

The shell variable `RANDOM` gives a new number from 0 to 32767 each time you read it.

7. Write `roll`, which prints a number from 1 to 6. Roll 2,000 times and count how often each face came up with
   `sort | uniq -c`. Is the dice fair?
8. Write `quiz`, which asks three sums of two random digits with `read -p`, says right or wrong after each answer, and ends
   with the score, such as `2 out of 3`. An answer that is not a number counts as wrong, but must not give an error message.
9. Change `quiz` so that it reads one key only, without Enter, with `read -N1`, and asks for sums whose answer is a single
   digit. What do you have to change in the way the two numbers are drawn?

The answers are in [functions-and-input-answers.md](functions-and-input-answers.md). Try every task first.
