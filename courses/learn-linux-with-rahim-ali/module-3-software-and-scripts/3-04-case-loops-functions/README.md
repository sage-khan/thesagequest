# 3.4 Case, loops and functions

*Choose a path, repeat a step, give a job a name*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Choosing a path

When one value can lead to many paths, a chain of if and else gets long. case reads more easily. Yellow. Each branch is a pattern, a closing bracket, the commands, and two semicolons. A bar means or. The star catches everything else. And esac, case spelt backwards, closes it.

**The shape of a case**

| Line | What it does |
|---|---|
| case $fruit in | look at one value |
| apple) echo red;; | a pattern, a closing bracket, the commands, two semicolons |
| mango\|banana) ...;; | a bar means or |
| *) echo unknown;; | the star catches everything else |
| esac | case spelt backwards closes it |

His notes wrote case one with a bracket. The word case appears only once, at the top. Each branch begins with its pattern. He showed the same shape inside the bashrc file, where a case looks at the terminal type and decides whether your prompt gets colours. One habit of his. He left out the two semicolons after the last branch, so he could see at a glance which branch came last. Bash accepts it.

## Doing it again

for walks through a list, one item at a time. do opens the body, done closes it. while keeps going as long as its test is true. until is the other side of it. It keeps going as long as its test is false, so you need no not equal sign. And break leaves a loop at once. On a line of its own, it needs no semicolon. As he put it, this is not C plus plus. One, two, three, and out at four. The four shapes side by side.

**Three loops and a way out**

| You write | It runs |
|---|---|
| for f in a b c; do ...; done | once for each item |
| while [[ test ]]; do ...; done | as long as the test is true |
| until [[ test ]]; do ...; done | as long as the test is false |
| break | leaves the loop at once |

## Giving a job a name

A function puts a few commands under one name. The words you give after the name arrive as dollar one, dollar two, and so on. local keeps a variable inside the function. When the function ends, it is gone. inside is empty out here. outside, made without local, stays.

**What a function receives**

| Inside the function | Holds |
|---|---|
| $1 | the first word after the name |
| $2, $3 ... | the second, the third |
| $@ | all of them |
| local name=value | a variable that ends with the function |

## What return really returns

He said return can hand back text or a number. Let us test that. A number works. It comes back as the status, in dollar question mark. Now a word. Numeric argument required. return gives only a status, from zero to two hundred fifty five. To hand back an answer, print it, and catch it with dollar and one bracket. Forty two. Remember it this way.

## A loop for investigators

Loops shine when the same check has to be done for every user.

## Your turn

Now it is up to you. A case for fruit, two ways to count, a break, and two small functions.

A short check. n is five. How many times does until n greater than three run?

Not once. Five is already greater than three, and until stops when its test is true. And a function should hand back the word ready. What works?

The output of echo, caught with a dollar sign and a bracket. Choose, repeat, and give the job a name. Next, we put all this in a file and run our own scripts.

## Your turn

1. Write a case that answers red, yellow or unknown for a fruit.
2. Count from 1 to 5 with for, then with while.
3. Stop a loop at 4 with break.
4. Write a function that greets the name you give it.
5. Write a function that prints a number twice as big, and catch its answer in a variable.

## Check yourself

1. n is 5. How many times does this loop run its body?

   - 5
   - 3
   - none
   - forever

   <details><summary>Answer</summary>none. until runs while the test is false. 5 > 3 is already true.</details>

2. A function should hand back the word ready. What works?

   - return ready
   - echo ready, caught with $( )
   - local ready
   - exit ready

   <details><summary>Answer</summary>echo ready, caught with $( ). return takes only a number from 0 to 255.</details>

## Sources

- bash manual: Compound Commands (case, for, while, until), Shell Functions, builtins return and local
