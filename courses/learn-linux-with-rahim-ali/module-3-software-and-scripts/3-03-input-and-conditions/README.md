# 3.3 Reading input and testing conditions

*A script that listens, and decides what is true*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
unset NAME LINES x file
```

## Variables the system set

Rahim asked his class to find out how to print every environment variable. The answer is env.

```bash
env | wc -l
```

There are thirty eight of them on this machine, set before you typed anything, such as PATH, HOME, the shell and the terminal type. Typed on its own, the command env prints them all.

## Asking the user

read waits for one line from the keyboard and stores it in a variable.

```bash
read NAME
echo Hello $NAME
```

readarray takes many lines, one item for each line. Enter starts the next line, so to finish you press Ctrl and D.

```bash
readarray LINES
```

His class asked why a space appeared between the lines. declare minus p shows what is really stored.

```bash
declare -p LINES
```

Each line ends with backslash n. That is the Enter key itself, a line feed, kept with the text.

> **Each line keeps its Enter as \n, a line feed**  
> readarray stores the line and the key that ended it. readarray -t leaves it out, which is what you want most of the time.

With minus t, readarray leaves the newline out of each line it keeps.

```bash
readarray -t LINES
declare -p LINES
```

## Asking yes or no

A condition is a question with a yes or no answer. In bash it sits inside double square brackets. Is slash etc a folder?

```bash
[[ -d /etc ]] && echo yes || echo no
```

Yes. And is it a regular file?

```bash
[[ -f /etc ]] && echo yes || echo no
```

It is not. The double ampersand runs the next command only if the answer was yes, the double bar only if it was no. The flags in his notes, on one page.

**Questions about files and strings**

| Inside [[ ]] | True when |
|---|---|
| -e path | it exists, file or folder |
| -f path | it is a regular file |
| -d path | it is a folder |
| -z "$x" | x is empty |
| -n "$x" | x is not empty |

One of them was reversed in the notes. Minus n is true when the string is not empty. Minus z is true when it is empty.

## Text or numbers

Here is a trap. Ask whether ten is less than nine.

```bash
[[ 10 < 9 ]] && echo yes || echo no
```

Yes. Inside double brackets, the less than sign compares text, letter by letter, and one comes before nine.

```bash
[[ 10 -lt 9 ]] && echo yes || echo no
```

For numbers, use -l t, less than, and the rest of his numeric flags.

**Text or numbers?**

| Inside [[ ]] | Compares |
|---|---|
| ==  !=  <  > | text, letter by letter. 10 < 9 is true |
| -eq -ne -lt -gt -le -ge | numbers. 10 -lt 9 is false |

## Patterns

His glob operators were the part he said you would like most. A question mark stands for one character, a star for any number.

```bash
file=photo.jpg; [[ $file == *.jp? ]] && echo match
```

A match. His notes had dot j question mark question mark, without the star, and that would not match photo dot jpg, because of the photo in front. One more correction. He recommended double brackets because they work everywhere. It is the other way round. Double brackets belong to bash. Inside bash they are the better choice, but a script for any shell uses single brackets.

> **Double brackets are bash's own. Single brackets work in every shell**  
> Inside a bash script, [[ ]] is the safer choice, since it allows patterns and is kinder with empty variables. A script for any shell uses [ ].

## A script that says no

Conditions also protect evidence. A tool for investigators can check before it acts.

> **A script can ask for the case number, and refuse to write onto the evidence disk**  
> read takes the case number and the examiner's name. One if, comparing the disk of the output folder with the evidence disk, stops the script before it does any harm.

Ask a yes or no question, and act on the answer. Next, case, loops and functions.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Read your name with read and greet yourself.
2. Read three lines with readarray, end with Ctrl+D, and look at them with declare -p.
3. Do it again with readarray -t.
4. Test /etc with -d and -f.
5. Compare 10 and 9 with < and with -lt.

## Check yourself

1. [[ 10 < 9 ]] is true. Why?

   - bash cannot count
   - < compares text, and 1 comes before 9
   - 10 is less than 9 in octal
   - it is a bug

   <details><summary>Answer</summary>< compares text, and 1 comes before 9. For numbers, use -lt.</details>

2. x holds the word hello. Which test is true?

   - [[ -z $x ]]
   - [[ -n $x ]]
   - [[ -d $x ]]
   - [[ -e $x ]]

   <details><summary>Answer</summary>[[ -n $x ]]. -n means not empty. -z would be true for an empty x.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Functions, loops and a little game](../exercises/functions-and-input.md) (exercises with answers)

## Sources

- bash manual: read, readarray (mapfile), CONDITIONAL EXPRESSIONS, [[ expression ]]

---

Previous: [3.2 Shell scripts: variables, quotes and sums](../../module-3-software-and-scripts/3-02-variables/) · Next: [3.4 Case, loops and functions](../../module-3-software-and-scripts/3-04-case-loops-functions/)
