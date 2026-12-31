# What's in a Name?

*An article to go with lesson 3.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Up to this lesson, the shell was a place to type commands. Rahim turned it around. Every command takes input, he said, `cat` a file name and `ls` a folder, and bash itself is a programming language with values, names and sums. A script is only a file of the lines you have been typing all along. Before we write one, we need its smallest piece, a name that holds a value.

## Bash Can Count

His first example was a sum.

```
echo $((2+255))
```

The answer is 257. The bash manual calls this arithmetic expansion and gives its form as `$((expression))` (GNU Bash, bash(1)) [1].

His notes had one bracket, `$(2+2)`. Type that and bash answers "2+2: command not found". With one bracket you get command substitution, which the manual describes as "executing command in a subshell environment and replacing the command substitution with the standard output of the command" [1]. Bash went looking for a program called `2+2`. Two brackets count, one bracket runs. Keep both in mind, since we use the second one at the end of this lesson.

## A Name and a Value

A variable is a name with a value.

```
answer=100
echo $answer
```

No spaces around the equals sign. With spaces, bash reads `answer` as a command and `=` and `100` as its words, and complains that there is no such command. The dollar sign in front reads the value back.

Rahim always wrapped the name in curly braces, and he had a reason.

```
echo "[$answerth]"
echo "${answer}th"
```

The first line prints empty brackets. Bash looked for a variable called `answerth`, found none, and put nothing there. The second prints `100th`. The braces mark where the name ends.

## Strong and Weak Quotes

He called single quotes strong and double quotes weak, and the names stick.

| You write | You get |
|---|---|
| `echo '$answer'` | `$answer`, exactly as typed |
| `echo "$answer"` | `100` |

The manual puts it in two sentences. Single quotes preserve "the literal value of each character within the quotes". Double quotes do the same "with the exception of $, `, \, and, when history expansion is enabled, !" [1]. So the dollar sign still works inside double quotes, and nothing works inside single ones.

## Cutting Text Out

His favourite trick was cutting a piece out of a string. He used the name of the writer Mustansar Hussain Tarar.

```
var='mustansar hussain tarar'
echo "[${var:5:7}]"
```

The manual names this substring expansion. It "expands to up to length characters of the value of parameter starting at the character specified by offset" [1]. Counting starts at zero, and the space is a character like any other.

| Positions | Letters |
|---|---|
| 0 to 4 | m u s t a |
| 5 to 11 | n s a r, a space, h u |
| the result | `nsar hu` |

Leave out the start and it counts from zero, so `${var::9}` gives `mustansar`. Rahim used this to pull a hash or a memory address out of a long line of output, when he knew where it started and how long it was. Later lessons bring tools that find such things by pattern, which is safer when the line can shift.

## A List of Values

A list, which bash calls an array, holds several values at once. The manual's form is `name=(value1 ... valuen)` [1]. Round brackets, spaces between the items.

```
list=(1 2 3 4)
echo ${list[2]}
echo ${list}
echo ${list[@]}
echo $((list[1]+list[2]+list[3]))
```

Position 2 holds 3, because counting starts at zero here as well. The name alone gives only the first item, and the manual says why. "Referencing an array variable without a subscript is equivalent to referencing the array with a subscript of 0" [1]. The `@` gives all of them. The last line adds positions 1, 2 and 3, which hold 2, 3 and 4, so the answer is 9. His notes said 6, so check your own sums against the machine.

Curly braces with two dots make a sequence.

```
echo Text{1..5}
```

That prints `Text1` to `Text5` in one line. The manual calls `{x..y}` a sequence expression, which "expands to each number between x and y, inclusive" [1].

## A Name Inside a Name

One more from his class. A holds a number, and B holds the letter A.

```
A=10
B=A
echo $B
echo ${!B}
```

`$B` prints `A`. With the exclamation mark, bash follows the name and prints 10. The manual calls this indirect expansion, where "Bash uses the value formed by expanding the rest of parameter as the new parameter" [1]. His notes did the same with `eval`, which builds a command line and runs it. The exclamation mark gets there without running anything, which is the safer road whenever the name comes from outside your script.

## Any Program Can Answer

Rahim liked to say that bash can take input from any program, in any language. Command substitution is the doorway.

```
year=$(date +%Y)
echo "It is $year"
out=$(python3 -c 'print(2**10)')
echo $out
```

The first catches the year from `date`. The second asks Python for two to the power of ten, and 1024 lands in a bash variable. This is how small scripts glue large tools together.

## Names That Bite

Quotes are protection. The bash manual explains the danger in one line. The shell splits into separate words the results of expansion "that did not occur within double quotes" [1].

Suppose a variable holds a file name with a space in it, `my notes.txt`. Then `rm $f` hands `rm` two names, `my` and `notes.txt`, and it deletes the wrong files or complains about missing ones. Worse, a file named `-rf` is read as an option. The rm manual shows the cure for names that start with a dash, `rm -- -foo` (GNU coreutils, rm(1)) [2]. The two dashes say that whatever follows is a name.

```
rm -- "$f"
```

On a machine you are examining, strange names deserve care, because you did not choose them. Quote every variable and put `--` before names, and both traps close.

## Exercises

Allow twenty minutes.

1. Work out 2 + 255 with `$(( ))`, then type `$(2+2)` and read the error.
2. Put your name into a variable and print it with `${...}` right before other text.
3. Print a variable inside single quotes and inside double quotes.
4. Cut a word out of a sentence with `${var:start:count}`.
5. Make a list of four numbers and add three of them.
6. Store the output of `date +%Y` in a variable and print it in a sentence.
7. In a temporary folder, make a file called `my notes.txt` and remove it through a variable, first without quotes and then with them.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does the second line print?
   ```
   var='mustansar hussain tarar'; echo ${var::9}
   ```
   <details><summary>Answer</summary>`mustansar`. No start means 0, and nine letters follow.</details>
2. `list=(5 6 7)`. What does `echo ${list}` print?
   <details><summary>Answer</summary>`5`. Without an index you get item 0. `${list[@]}` gives all three.</details>
3. Why does `echo $(2+2)` fail while `echo $((2+2))` works?
   <details><summary>Answer</summary>One bracket runs a command called 2+2, which does not exist. Two brackets do arithmetic.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. A name, a value, and a dollar sign to read it, always inside double quotes. In the next lesson our scripts start to listen and to decide.

## References

1. GNU Bash, "bash(1): GNU Bourne-Again SHell," sections Quoting, Arrays, Brace Expansion, Parameter Expansion, Command Substitution, Arithmetic Expansion and Word Splitting, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. GNU coreutils, "rm(1): remove files or directories," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
