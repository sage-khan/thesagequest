# Ten Is Less Than Nine

*An article to go with lesson 3.3 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

A script that only prints is a recording. Rahim wanted his class to write scripts that listen to the person at the keyboard and then decide what to do. This lesson gives both halves, reading input and asking yes or no questions, and it has one trap in it that catches nearly everyone the first time. The title gives it away.

## Variables Nobody Typed

He started with homework. Find out how to print every environment variable. The answer is `env`, and its manual says that when it is given no command it will "print the resulting environment" (GNU coreutils, env(1)) [1].

```
env | wc -l
```

On our lab machine that gave 38 lines, all set before anyone typed a thing. `PATH`, `HOME`, `SHELL` and the terminal type are among them, and you met most of them in lesson 2.6. A script can read every one of them like its own variables.

## Asking the User

`read` waits for one line from the keyboard and stores it.

```
read NAME
echo "Hello $NAME"
```

The bash manual says "one line is read from the standard input" and split into words, and the first word goes to the first name [2]. With one name, the whole line lands there. `read -p "Name: " NAME` prints a prompt first, and the manual notes that the prompt goes to standard error and shows only "if input is coming from a terminal" [2].

`readarray` takes many lines, one item for each. Enter starts the next line, so to finish you press Ctrl and D, which tells the program that input has ended.

```
readarray LINES
declare -p LINES
```

His class asked why a space appeared between the lines when they printed them. `declare -p` shows what is really stored, and every item ends in `\n`. That is the Enter key itself, a line feed, kept with the text. His notes called it a carriage return, which is a different character, `\r`. The manual gives the cure in one line. The `-t` option will "remove a trailing delim (default newline) from each line read" [2]. Most of the time `readarray -t` is what you want.

## Yes or No

A condition is a question with a yes or no answer. In bash it sits inside double square brackets.

```
[[ -d /etc ]] && echo yes || echo no
[[ -f /etc ]] && echo yes || echo no
```

`/etc` is a folder, so the first says yes. It is not a regular file, so the second says no. The `&&` runs the next command only if the one before it succeeded, and the `||` runs its command only if the one before it failed. The manual is exact about the first. With `command1 && command2`, the second runs "if, and only if, command1 returns an exit status of zero" [2].

That exactness hides a small catch. In `test && a || b`, the `b` also runs when `a` itself fails, even though the test said yes. With `echo` that never happens, so the short form is fine for quick checks. When the second command can fail, write a full `if`.

These are the questions from his notes, with the manual's own definitions [2].

| Inside `[[ ]]` | True when |
|---|---|
| `-e path` | the file exists |
| `-f path` | it exists and is a regular file |
| `-d path` | it exists and is a directory |
| `-z "$x"` | the length of the string is zero |
| `-n "$x"` | the length of the string is non-zero |

His notes had `-n` the wrong way round, true when empty. In class he said it correctly. `-n` is true when there is something there, and `-z` when there is nothing.

## Text or Numbers

Here is the trap of the title. Ask bash whether ten is less than nine.

```
[[ 10 < 9 ]] && echo yes || echo no
[[ 10 -lt 9 ]] && echo yes || echo no
```

The first says yes. Inside double brackets, the manual says, "the < and > operators sort lexicographically using the current locale" [2]. That is dictionary order, letter by letter. The 1 of ten comes before the 9, so ten sorts first, exactly as "apple" comes before "banana".

For numbers there is a separate set of operators, `-eq`, `-ne`, `-lt`, `-le`, `-gt` and `-ge`, which the manual describes as "arithmetic binary operators" [2]. The second line uses `-lt` and gives the honest answer, no. Write numbers with the letters and text with the symbols, and the trap never springs.

## Patterns

His glob operators were the part he promised his class they would enjoy. On the right of `==` inside double brackets, the manual says, "the string to the right of the operator is considered a pattern" [2]. A question mark "matches any single character" and a star "matches any string, including the null string" [2].

```
file=photo.jpg
[[ $file == *.jp? ]] && echo match
```

A match. His notes had `.j??` without the star in front. That would not match `photo.jpg`, because a pattern must cover the whole name, and nothing in it stands for `photo`. We tried it on the desk to be sure, and it gave no match.

## Which Brackets Where

He recommended double brackets because, he said, they work everywhere. It is the other way round. `[[ ]]` belongs to bash and a few shells like it, while the single bracket `[ ]`, the old `test` command, is the one every shell knows. The POSIX standard for shells lists `[[` and `]]` among words that "may be recognized as reserved words, in which case the results are unspecified" (IEEE and The Open Group, POSIX.1-2024, Shell Command Language) [3]. On Ubuntu, `/bin/sh` is dash, and our desk test of `[[` there ended in "[[: not found".

Inside a bash script, though, double brackets are the better choice, and his instinct was sound. The manual explains why. "The words between the [[ and ]] do not undergo word splitting and pathname expansion" [2]. An empty variable cannot vanish and break the test. On the desk, with `x` empty, `[ -n $x ]` said the string was not empty, because the unquoted empty variable disappeared. What was left, `[ -n ]`, only asks whether the word `-n` itself is empty, and it is not. `[[ -n $x ]]` gave the right answer. Hence a simple rule. Use `[[ ]]` in bash, and `[ ]` with every variable in double quotes when a script must run in any shell.

## A Script That Says No

Conditions also protect evidence. An investigator copying files from a seized disk must never write onto that disk. A few lines can make a collection script refuse before it does any harm.

```
#!/bin/bash
read -p "Case number: " case_no
read -p "Examiner: " examiner
evidence=/mnt/evidence
out="$HOME/cases/$case_no"
mkdir -p "$out"
if [[ $(stat -c %d "$out") == $(stat -c %d "$evidence") ]]; then
    echo "Refusing: the output folder is on the evidence disk" >&2
    exit 1
fi
echo "Case $case_no, examiner $examiner, writing to $out"
```

`stat -c %d` prints the "device number in decimal" of the disk a file sits on (GNU coreutils, stat(1)) [4]. If the output folder and the evidence share a device number, they are on the same disk, and the script stops. The check is one `if`. The habit behind it, asking the machine before trusting your own memory of which disk is which, is the real lesson.

## Exercises

Allow twenty minutes.

1. Count your environment variables with `env | wc -l`.
2. Read your name with `read -p` and greet yourself.
3. Read three lines with `readarray`, end with Ctrl and D, and look at them with `declare -p`.
4. Do it again with `readarray -t` and compare.
5. Test `/etc` with `-d` and `-f`.
6. Compare 10 and 9 with `<` and with `-lt`.
7. Run `dash -c '[[ 1 -eq 1 ]] && echo ok'`, then the same line with single brackets.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. `[[ 10 < 9 ]]` is true. Why?
   <details><summary>Answer</summary>Inside `[[ ]]`, `<` compares text in dictionary order, and 1 comes before 9. For numbers, use `-lt`.</details>
2. `x` holds the word hello. Which is true, `[[ -z $x ]]` or `[[ -n $x ]]`?
   <details><summary>Answer</summary>`-n`. The string is not empty. `-z` would be true for an empty `x`.</details>
3. Your script must run under `/bin/sh` on Ubuntu. Can you use `[[ ]]`?
   <details><summary>Answer</summary>No. `/bin/sh` is dash, which does not know `[[`. Use `[ ]` and quote every variable.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Ask a yes or no question, and remember that ten sorts before nine. In the next lesson we meet case, loops and functions.

## References

1. GNU coreutils, "env(1): run a program in a modified environment," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
2. GNU Bash, "bash(1): GNU Bourne-Again SHell," sections Lists, Compound Commands, Pattern Matching, Conditional Expressions and Shell Builtin Commands, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
3. IEEE and The Open Group, 2024, "Shell Command Language," section Reserved Words, The Open Group Base Specifications Issue 8, IEEE Std 1003.1-2024, https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html. Accessed 28 December 2026.
4. GNU coreutils, "stat(1): display file or file system status," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
