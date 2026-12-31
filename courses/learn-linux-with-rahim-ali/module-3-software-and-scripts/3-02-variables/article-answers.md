# 3.2 Shell scripts: variables, quotes and sums, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop.

1. `echo $(( 2 + 255 ))` printed 257. `echo $(2+2)` failed with "2+2: command not found", because `$( )` with one bracket runs a command, and `$(( ))` with two does arithmetic.
2. `n=Rahim`, then `echo "${n}s notes"` printed "Rahims notes". Without the braces, bash would look for a variable called `ns`.
3. `echo "$n"` printed Rahim, and `echo '$n'` printed `$n`. Single quotes keep every character as it is; double quotes still let `$` work.
4. `s="Learn Linux with Rahim"`, then `echo ${s:6:5}` printed `Linux`. Counting starts at 0, so position 6 is the L, and 5 is the number of characters.
5. `a=(4 8 15 16)`, then `echo $(( a[0] + a[1] + a[2] ))` printed 27. Inside `$(( ))`, array elements need no `$`.
6. `y=$(date +%Y)`, then `echo "The year is $y"` printed "The year is 2026".
7. ```
   f="my notes.txt"
   touch "$f"
   rm $f
   rm "$f"
   ```

   Without quotes, rm received two names, `my` and `notes.txt`, and said it could remove neither. Had files with those names existed, it would have removed the wrong ones. With quotes, the file went.
