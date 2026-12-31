# 3.3 Reading input and testing conditions, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 and 3 to 7 on an Ubuntu 24.04 laptop. Answer 2 needs you at the keyboard.

1. `env | wc -l` counts one line per variable. In a desktop terminal expect a few dozen; in a bare shell started with `env -i` we got 9. A value that holds a line break counts twice, so the number is close, not exact.
2. ```
   read -p "Your name: " name
   echo "Hello, $name"
   ```

   `-p` prints the question on the same line and waits for Enter.
3. `readarray x`, three lines, then Ctrl+D on an empty line. `declare -p x` printed `declare -a x=([0]=$'a\n' [1]=$'b\n' [2]=$'c\n')`. Every element keeps its line break, the `\n`.
4. `readarray -t x` drops it, and `declare -p x` printed `declare -a x=([0]="a" [1]="b" [2]="c")`. Use `-t` nearly always.
5. `[ -d /etc ] && echo dir` printed dir. `[ -f /etc ] || echo notfile` printed notfile, since `-f` is true only for a regular file.
6. `[[ 10 < 9 ]]` is true, because `<` compares as text, and the character 1 sorts before 9. `[[ 10 -lt 9 ]]` is false, because `-lt` compares as numbers. Use `-lt`, `-gt` and their friends for numbers.
7. `dash -c '[[ 1 -eq 1 ]] && echo ok'` failed with "[[: not found", because `[[` belongs to bash and dash does not have it. With single brackets, `[ 1 -eq 1 ]`, dash printed ok. A script that starts with `#!/bin/sh` runs in dash on Ubuntu, so it must use single brackets.
