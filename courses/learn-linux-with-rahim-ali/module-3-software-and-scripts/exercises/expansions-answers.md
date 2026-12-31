# What the Shell Fills In, Answers

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md).

1. ```
   NAME=Rahim
   echo "Salaam $NAME"
   ```

2. 19 and 40. Multiplication comes before addition, as in school, and brackets change the order.

3. 1024, 3 and 2. Bash arithmetic is whole numbers only, so `17 / 5` drops the fraction, and `%` gives the remainder.

4. 1, 1, 2, 3, 5, 8, 13 and on, where each number is the sum of the two before it. Europe knows it from Fibonacci's book of 1202, but
   Indian scholars of poetic metre wrote the same numbers down earlier, among them Gopala before 1135 and Hemachandra around 1150.

5. ```
   echo {first,middle,morning}/{log,orders}
   mkdir -p {first,middle,morning}/{log,orders}
   find . -type d | wc -l
   ```

   `find` counts the current folder `.`, the three watch folders and the six book folders, which makes 1 + 3 + 6 = 10.

6. ```
   echo {'middle','morning','forenoon'}' watch,'
   ```

   The text after the closing brace is glued to each word, quotes and all.

7. ```
   echo {01..12}
   echo {a..e..2}
   echo {10..1..3}
   ```

   The last prints `10 7 4 1`.

8. `wc` prints ` 3 19 88 lines.txt`, meaning 3 lines, 19 words and 88 characters.

   ```
   OUT=$(wc lines.txt)
   echo $OUT
   ```

   Without quotes, the shell splits `$OUT` into words at every run of spaces and `echo` puts one space between the words it
   gets. `echo "$OUT"` keeps the spacing as `wc` printed it.

9. `${OUT[1]}` is 19, the words, and `${OUT[2]}` is 88, the characters. `${#OUT[@]}` is 4, because the file name is an item
   too. Lists count from 0, so `${OUT[0]}` holds the 3 lines.

10. ```
    W=${OUT[1]}; C=${OUT[2]}
    echo $(( C / W ))
    bc <<< "scale=2; $C / $W"
    ```

    4 and 4.63. Bash throws away the fraction, while `bc` keeps as many decimals as `scale` asks for. `bc` may not be on a
    minimal system; `sudo apt install bc` adds it, or `awk "BEGIN { printf \"%.2f\n\", $C / $W }"` does the same.

11. `${!WHAT}` prints `ANSWER`, the value of the variable named in `WHAT`.

    ```
    x=${!WHAT}; echo ${!x}
    eval echo \$${!WHAT}
    ```

    Both print 42. In the second, the shell first makes `echo $ANSWER` out of the line, and `eval` runs that as a new command.

12. ```
    printf 'b\na\nc\n' > one.txt
    printf 'c\nb\nd\n' > two.txt
    diff <(sort one.txt) <(sort two.txt)
    ```

    `diff` reports `a` only in the first list and `d` only in the second. The shell runs each `sort` and hands `diff` a file
    name such as `/dev/fd/63`, a pipe it can read like a file. `echo <(true)` prints such a name.

13. ```
    WORD=TERMINAL
    rev <<< "$WORD"
    ```

    ```
    out=''
    for (( i = ${#WORD} - 1; i >= 0; i-- )); do
        out+=${WORD:i:1}
    done
    echo "$out"
    ```

    ```
    LEN=$(( ${#WORD} - 1 ))
    eval echo $(eval echo \\\${WORD:{$LEN..0}:1}) | tr -d ' '
    ```

    The third one in slow motion. The inner `eval` runs after `$LEN` has become 7, so its braces count from 7 down to 0, and
    the escaped `\${` survives as text, so the inner part prints `${WORD:7:1} ${WORD:6:1} ... ${WORD:0:1}`. The outer `eval`
    expands those eight pieces into the letters L A N I M R E T, and `tr -d ' '` removes the spaces between them. Nobody
    writes code like this for work; `rev` or the loop is what you would use. The point of the puzzle is to see, step by
    step, the order in which the shell does its expansions, which the bash manual lists under "Shell Expansions".

The history in answer 4 is from Scott, T.C. and Marketos, P., 23 March 2014, "On the origin of the Fibonacci Sequence," MacTutor
History of Mathematics, https://mathshistory.st-andrews.ac.uk/Publications/fibonacci.pdf, which quotes Knuth, *The Art of Computer
Programming*, volume 1.
