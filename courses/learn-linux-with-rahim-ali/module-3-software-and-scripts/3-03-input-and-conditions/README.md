# 3.3 Reading input and testing conditions

*A script that listens, and decides what is true*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Variables the system set

Rahim asked his class to find out how to print every environment variable. The answer is env. There are thirty eight of them on this machine, set before you typed anything, such as PATH, HOME, the shell and the terminal type. Typed on its own, the command env prints them all.

## Asking the user

read waits for one line from the keyboard and stores it in a variable. readarray takes many lines, one item for each line. Enter starts the next line, so to finish you press Ctrl and D. His class asked why a space appeared between the lines. declare minus p shows what is really stored. Each line ends with backslash n. That is the Enter key itself, a line feed, kept with the text.

With minus t, readarray leaves the newline out of each line it keeps.

## Asking yes or no

A condition is a question with a yes or no answer. In bash it sits inside double square brackets. Is slash etc a folder? Yes. And is it a regular file? It is not. The double ampersand runs the next command only if the answer was yes, the double bar only if it was no. The flags in his notes, on one page.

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

Here is a trap. Ask whether ten is less than nine. Yes. Inside double brackets, the less than sign compares text, letter by letter, and one comes before nine. For numbers, use -l t, less than, and the rest of his numeric flags.

**Text or numbers?**

| Inside [[ ]] | Compares |
|---|---|
| ==  !=  <  > | text, letter by letter. 10 < 9 is true |
| -eq -ne -lt -gt -le -ge | numbers. 10 -lt 9 is false |

## Patterns

His glob operators were the part he said you would like most. A question mark stands for one character, a star for any number. A match. His notes had dot j question mark question mark, without the star, and that would not match photo dot jpg, because of the photo in front. One more correction. He recommended double brackets because they work everywhere. It is the other way round. Double brackets belong to bash. Inside bash they are the better choice, but a script for any shell uses single brackets.

## A script that says no

Conditions also protect evidence. A tool for investigators can check before it acts.

## Your turn

Now it is up to you. Read your name, read a few lines with and without minus t, and ask bash some yes or no questions.

A short check. Ten less than nine, with the less than sign, is true. Why?

It compares text, and one comes before nine. And x holds the word hello. Which test is true?

Minus n. x is not empty. Ask a yes or no question, and act on the answer. Next, case, loops and functions.

## Your turn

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

   <details><summary>Answer</summary>[[ -n $x ]]. -n: not empty. -z would be true for an empty x.</details>

## Sources

- bash manual: read, readarray (mapfile), CONDITIONAL EXPRESSIONS, [[ expression ]]
