# 3.2 Shell scripts: variables, quotes and sums

*Bash is a programming language, and it starts with a name and a value*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
unset answer var list A B year out
```

## Bash can count

Every command you have used takes input. cat takes a file name, ls takes a folder. Bash itself is a programming language, and a program starts with values. First, a sum.

```bash
echo $((2+255))
```

Two hundred fifty seven. Notice the two brackets. His notes had one, and with one, bash does something else.

```bash
echo $(2+2)
```

Command not found. Dollar with one bracket runs a command and puts its output in place. Dollar with two brackets does arithmetic.

> **Two brackets make a sum, as in $((2+2))**  
> With one bracket, $(2+2), bash runs a command called 2+2 and puts its output there. There is no such command.

## Variables and braces

A variable is a name with a value. answer equals one hundred, no spaces around the equals sign. A dollar sign reads it.

```bash
answer=100
echo $answer
```

Rahim always wrapped the name in curly braces, and here is why. Put text right after it.

```bash
echo "[$answerth]"
echo "${answer}th"
```

Without braces, bash looked for a variable called answerth and found nothing. With braces, it knows where the name ends.

> **${answer}th, not $answerth**  
> Braces show where the name ends. Without them, bash looks for a variable called answerth, finds none, and prints nothing.

## Strong and weak quotes

He called single quotes strong and double quotes weak.

```bash
echo '$answer'
echo "$answer"
```

Single quotes keep everything exactly as typed. Inside double quotes, the dollar sign still works.

**Strong and weak quotes**

| You write | You get |
|---|---|
| '$answer' | $answer, exactly as typed. Single quotes are strong |
| "$answer" | 100. Double quotes are weak, the dollar sign still works |

## Cutting text out

His favourite trick was cutting a piece out of a string. His example was the name of the writer Mustansar Hussain Tarar.

```bash
var='mustansar hussain tarar'
echo "[${var:5:7}]"
```

Start at position five, take seven characters. Counting starts at zero, and the space counts too.

**Cutting seven letters from position 5**

| ${var:5:7} | Letters |
|---|---|
| 0 to 4 | m u s t a |
| 5 to 11 | n s a r, a space, h u. Seven letters from 5 |
| the result | nsar hu |

He used this to pull a hash or a memory address out of a long line of text, when he knew where it starts and how long it is.

## Lists

A list holds several values. Round brackets, spaces between the items.

```bash
list=(1 2 3 4)
echo ${list[2]}
```

Counting starts at zero here as well, so position two holds three.

```bash
echo ${list}
echo ${list[@]}
```

The name alone gives only the first item. At sign gives all of them. And a sum works inside the double brackets.

```bash
echo $((list[1]+list[2]+list[3]))
```

Nine. Two plus three plus four. His notes said six, so check your own sums.

**A list**

| You write | You get |
|---|---|
| list=(1 2 3 4) | four items, numbered 0, 1, 2, 3 |
| ${list[2]} | 3, the item at position 2 |
| ${list} | 1, only the first item |
| ${list[@]} | 1 2 3 4, all of them |
| $((list[1]+list[2]+list[3])) | 9, that is 2 + 3 + 4 |

Curly braces with two dots make a sequence. One to five, in one line.

```bash
echo Text{1..5}
```

## A name inside a name

One more from his class. A is ten, and B holds the letter A.

```bash
A=10
B=A
echo $B
echo ${!B}
```

B gives A. With an exclamation mark, bash follows the name and gives ten. His notes used eval for this. The exclamation mark does it without running anything.

> **${!B} gives the value of the variable whose name is in B**  
> A=10 and B=A. $B gives A, ${!B} gives 10. Older notes use eval for this. ${!B} does it without running anything.

## Output from other programs

Rahim liked to say that bash can take input from any program, in any language. Dollar with one bracket catches the output.

```bash
year=$(date +%Y)
echo "It is $year"
```

And the same with Python. Its answer goes straight into a bash variable.

```bash
out=$(python3 -c 'print(2**10)')
echo $out
```

## Names that bite

Quotes are not decoration. Here is what they protect you from.

> **Always put a variable in double quotes**  
> Without them, a name with a space splits in two, and a file named -rf is read as an option. Intruders use such names to hide. Write rm -- "$f" and both are safe.

A name, a value, and a dollar sign to read it. Next, we read input and test conditions.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Work out 2 + 255 with $(( )).
2. Put your name into a variable and print it with ${...} right before other text.
3. Cut a word out of a sentence with ${var:start:count}.
4. Make a list of four numbers and add three of them.
5. Store the output of a command, such as date +%Y, in a variable.

## Check yourself

1. What does the second line print?

   ```
   var='mustansar hussain tarar'; echo ${var::9}
   ```

   - mustansar
   - ustansar h
   - hussain
   - nothing

   <details><summary>Answer</summary>mustansar. No start means 0. That makes nine letters, m u s t a n s a r.</details>

2. What does this print?

   ```
   list=(5 6 7); echo ${list}
   ```

   - 5 6 7
   - 567
   - 5
   - an error

   <details><summary>Answer</summary>5. Without an index, the first item. ${list[@]} gives all.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [What the shell fills in before a command runs](../exercises/expansions.md) (exercises with answers)
- [How the shell runs a command, and how to watch it](../reading/how-the-shell-runs-a-command.md) (reading)
- Rahim's case study [NYC taxi trips](../../rahim-ali/case-studies.md#nyc-taxi-trips)

## Sources

- bash manual: Parameter Expansion (${var:offset:length}, ${!name}), Arithmetic Expansion, Arrays, Brace Expansion, Quoting

---

Previous: [3.1 Packages and why updates matter](../../module-3-software-and-scripts/3-01-packages-and-updates/) · Next: [3.3 Reading input and testing conditions](../../module-3-software-and-scripts/3-03-input-and-conditions/)
