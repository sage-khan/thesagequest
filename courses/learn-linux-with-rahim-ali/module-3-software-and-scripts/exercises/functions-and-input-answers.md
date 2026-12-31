# Functions, Loops and a Little Game, Answers

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md).

1. ```
   lower() { tr '[:upper:]' '[:lower:]' <<< "$*"; }
   lower SALAAM Karachi
   ```

   `"$*"` joins all the arguments into one string with single spaces.

2. ```
   table() {
       local n=$1 i=1
       while [[ $i -le 10 ]]; do
           echo "$n x $i = $(( n * i ))"
           i=$(( i + 1 ))
       done
   }
   table 7
   ```

3. ```
   fib() {
       local a=0 b=1 c i
       for (( i = 0; i < $1; i++ )); do
           echo $a
           c=$(( a + b )); a=$b; b=$c
       done
   }
   fib 10
   ```

   It prints 0 1 1 2 3 5 8 13 21 34, one per line, and ends with 34. At each turn `a` and `b` hold the last two numbers, `c`
   their sum, and the two move one place on.

4. ```
   watch() {
       local h=$(( 10#$1 )) name
       if   (( h < 4 ));  then name='middle'
       elif (( h < 8 ));  then name='morning'
       elif (( h < 12 )); then name='forenoon'
       elif (( h < 16 )); then name='afternoon'
       elif (( h < 18 )); then name='first dog'
       elif (( h < 20 )); then name='last dog'
       else name='first'
       fi
       echo "At $1 hours it is the $name watch"
   }
   ```

   Testing the upper end of each watch in order means every branch needs only one comparison. There is a `watch` program
   in the procps package too; a function of the same name hides it in your shell, so call yours `navwatch` if you use the
   other.

5. ```
   watch2() {
       case $(( 10#$1 )) in
           [0-3]) echo middle ;;
           [4-7]) echo morning ;;
           8|9|10|11) echo forenoon ;;
           1[2-5]) echo afternoon ;;
           16|17) echo 'first dog' ;;
           18|19) echo 'last dog' ;;
           2[0-3]) echo first ;;
           *) echo "no such hour: $1" >&2; return 1 ;;
       esac
   }
   watch2 25; echo $?
   ```

   It prints `no such hour: 25` and the status 1. A `case` pattern matches text, not numbers, which is why 8 to 11 are
   listed one by one. A bracket matches a single character, so `[8-11]` can never match the two characters of 10 or 11.

6. A number with a leading zero is read as octal, base 8, where 8 and 9 are not digits. `10#` in front tells bash the number is
   in base 10, as both answers above do.

7. ```
   roll() { echo $(( RANDOM % 6 + 1 )); }
   for i in {1..2000}; do roll; done | sort | uniq -c
   ```

   Each face comes up about 333 times, one run on the lab gave 311 to 376. That is fair for a game. `RANDOM` is not good
   enough for passwords or keys; those come from `/dev/urandom` or a program such as `openssl rand`.

8. ```
   quiz() {
       local right=0 q a b answer
       for q in 1 2 3; do
           a=$(( RANDOM % 10 )); b=$(( RANDOM % 10 ))
           read -r -p "$a + $b = " answer
           if [[ $answer =~ ^[0-9]+$ ]] && (( answer == a + b )); then
               echo right; right=$(( right + 1 ))
           else
               echo "no, it is $(( a + b ))"
           fi
       done
       echo "$right out of 3"
   }
   ```

   The pattern test comes first, so that `(( ))` never sees a word like `x`, which it would read as a variable name.

9. Change the `read` to `read -r -N1 -p "$a + $b = " answer; echo`, and draw the numbers so that their sum stays below 10, for instance with
   `a=$(( RANDOM % 10 )); b=$(( RANDOM % (10 - a) ))`. The `echo` moves to a new line, since the key you pressed did not.
