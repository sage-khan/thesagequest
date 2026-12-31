# 3.4 Case, loops and functions

*Choose a path, repeat a step, give a job a name*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
unset fruit f n i x inside outside; unset -f greet check double scope bad
```

## Choosing a path

When one value can lead to many paths, a chain of if and else gets long. case reads more easily.

```bash
fruit=mango; case $fruit in apple) echo red;; mango|banana) echo yellow;; *) echo unknown;; esac
```

Yellow. Each branch is a pattern, a closing bracket, the commands, and two semicolons. A bar means or. The star catches everything else. And esac, case spelt backwards, closes it.

**The shape of a case**

| Line | What it does |
|---|---|
| case $fruit in | look at one value |
| apple) echo red;; | a pattern, a closing bracket, the commands, two semicolons |
| mango\|banana) ...;; | a bar means or |
| *) echo unknown;; | the star catches everything else |
| esac | case spelt backwards closes it |

His notes wrote case one with a bracket. The word case appears only once, at the top. Each branch begins with its pattern. He showed the same shape inside the bashrc file, where a case looks at the terminal type and decides whether your prompt gets colours. One habit of his. He left out the two semicolons after the last branch, so he could see at a glance which branch came last. Bash accepts it.

```bash
case 3 in 1) echo one;; 2|3|4) echo few;; *) echo many; esac
```

## Doing it again

for walks through a list, one item at a time. do opens the body, done closes it.

```bash
for f in apple orange banana; do echo "I like $f"; done
```

while keeps going as long as its test is true.

```bash
n=1; while [[ $n -le 3 ]]; do echo "while $n"; n=$((n+1)); done
```

until is the other side of it. It keeps going as long as its test is false, so you need no not equal sign.

```bash
n=1; until [[ $n -gt 3 ]]; do echo "until $n"; n=$((n+1)); done
```

And break leaves a loop at once. On a line of its own, it needs no semicolon. As he put it, this is not C plus plus.

```bash
for i in {1..10}; do [[ $i -eq 4 ]] && break; echo $i; done
```

One, two, three, and out at four. The four shapes side by side.

**Three loops and a way out**

| You write | It runs |
|---|---|
| for f in a b c; do ...; done | once for each item |
| while [[ test ]]; do ...; done | as long as the test is true |
| until [[ test ]]; do ...; done | as long as the test is false |
| break | leaves the loop at once |

## Giving a job a name

A function puts a few commands under one name. The words you give after the name arrive as dollar one, dollar two, and so on.

```bash
greet() { echo "Hello $1, from $2"; }
greet Rahim Karachi
```

local keeps a variable inside the function. When the function ends, it is gone.

```bash
scope() { local inside=1; outside=2; }; scope; echo "[$inside] [$outside]"
```

inside is empty out here. outside, made without local, stays.

**What a function receives**

| Inside the function | Holds |
|---|---|
| $1 | the first word after the name |
| $2, $3 ... | the second, the third |
| $@ | all of them |
| local name=value | a variable that ends with the function |

## What return really returns

He said return can hand back text or a number. Let us test that.

```bash
check() { return 7; }; check; echo "status $?"
```

A number works. It comes back as the status, in dollar question mark. Now a word.

```bash
bad() { return hello; }; bad
```

Numeric argument required. return gives only a status, from zero to two hundred fifty five. To hand back an answer, print it, and catch it with dollar and one bracket.

```bash
double() { echo $(( $1 * 2 )); }; x=$(double 21); echo "x is $x"
```

Forty two. Remember it this way.

> **return gives a number. echo gives the answer**  
> return sets a status from 0 to 255, read with $?. To hand back text or a big number, print it and catch it, as in x=$(double 21).

## A loop for investigators

Loops shine when the same check has to be done for every user.

> **One loop checks every home folder for an extra SSH key**  
> Run as root, the loop for h in /home/* /root; do ls -l "$h"/.ssh/authorized_keys*; done lists them all, authorized_keys2 included. A key added by an intruder lets them back in without a password. MITRE ATT&CK T1098.004.

Choose, repeat, and give the job a name. Next, we put all this in a file and run our own scripts.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Write a case that answers red, yellow or unknown for a fruit.
2. Count from 1 to 5 with for, then with while.
3. Stop a loop at 4 with break.
4. Write a function that greets the name you give it.
5. Write a function that prints a number twice as big, and catch its answer in a variable.

## Check yourself

1. n is 5. How many times does this loop run its body?

   ```
   until [[ $n -gt 3 ]]
   ```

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

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Functions, loops and a little game](../exercises/functions-and-input.md) (exercises with answers)
- Rahim's case study [NYC taxi trips](../../rahim-ali/case-studies.md#nyc-taxi-trips)

## Sources

- bash manual: Compound Commands (case, for, while, until), Shell Functions, builtins return and local

---

Previous: [3.3 Reading input and testing conditions](../../module-3-software-and-scripts/3-03-input-and-conditions/) · Next: [3.5 Running your own scripts](../../module-3-software-and-scripts/3-05-running-your-own-scripts/)
