# 3.4 Case, loops and functions, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop.

1. ```
   fruit=banana
   case $fruit in
     apple|cherry) echo red ;;
     banana|lemon) echo yellow ;;
     *) echo unknown ;;
   esac
   ```

   It printed yellow. The `*)` at the end catches everything else.
2. `grep -n case ~/.bashrc` found `case $- in` near the top, which leaves the file at once unless the shell is interactive, and `case "$TERM" in`, which decides whether the prompt gets colour.
3. ```
   for i in 1 2 3 4 5; do echo $i; done
   i=1; while [ $i -le 5 ]; do echo $i; i=$((i+1)); done
   i=1; until [ $i -gt 5 ]; do echo $i; i=$((i+1)); done
   ```

   All three printed 1 to 5. while runs as long as its test is true, until as long as it is false.
4. On one line, `for i in 1 2 3 4 5; do [ $i -eq 4 ] && break; echo $i; done` printed 1, 2 and 3. Over several lines the same loop reads:

   ```
   for i in 1 2 3 4 5; do
     if [ $i -eq 4 ]; then
       break
     fi
     echo $i
   done
   ```

5. `greet() { echo "Hello, $1"; }`, then `greet Rahim` prints "Hello, Rahim". `$1` is the first word given to the function.
6. `double() { echo $(( $1 * 2 )); }`, then `r=$(double 21)` and `echo $r` printed 42. A function hands back text by printing it, and `$( )` catches it.
7. `f() { return 300; }; f; echo $?` printed 44. A return value is one byte, 0 to 255, so 300 wraps round to 300 minus 256. Use return only for success or failure, and echo for real answers.
