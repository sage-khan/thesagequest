# Picking Files by Pattern, Answers

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md).

1. 30.

   ```
   ls *.gif
   ls *.gif | wc -l
   ```

2. ```
   mkdir gif
   mv *.gif gif
   ls *.gif
   ```

   `ls: cannot access '*.gif': No such file or directory`. When a pattern matches nothing, bash leaves it as it is and passes
   the pattern itself to the command, so `ls` looks for a file whose name really is `*.gif`. (The `nullglob` option of
   `shopt` changes this; the bash manual describes it under "Pattern Matching".)

3. 160, i.e. the 120 photos and the 40 scans.

   ```
   mkdir jpeg
   mv *.jpeg *.jpg jpeg
   ls jpeg | wc -l
   ```

4. `.hidden.jpg`. A name that starts with a dot is hidden, and a pattern does not match the leading dot unless you write it
   yourself (`.*.jpg`) or turn on `shopt -s dotglob`. `ls -a` shows it is still in `~/mixed`. The same rule is why `rm *.*`
   never removes hidden files.

5. ```
   ls *.so.?
   ```

   `libsound.so.1` to `libsound.so.9`. The three `libvideo.so.1x` files have two digits after the last dot and are left out.

6. ```
   ls google*.*
   ```

   `google-drive.png`, `google-maps.png` and `google-photos.png`. `google_readme` has no dot in its name, so `*.*` cannot
   match it.

7. ```
   ls a?c*.*
   ```

   `abc1.log`, `abc2.log`, `acc1.log`, `acc2.log`, `arc1.log` and `arc2.log`.

8. ```
   ls report-202[45].pdf
   ls notes-[b-d].txt
   ```

9. ```
   shopt -s extglob
   ls -d !(*.log|*.so.*|gif|jpeg)
   ```

   It lists the three `google-*.png` files, `google_readme`, the five notes and the four reports. The bar inside the brackets
   means "or". Outside bash, and in bash without `extglob`, `!(...)` is a syntax error.

10. ```
    mv gif/* jpeg/* .
    rmdir gif jpeg
    ls | wc -l
    ```

    221. `rmdir` works because both folders are empty now; if it complains, something was left behind.

11. The part after `rm -r`. A space typed by mistake, `rm -r ~ /mixed`, would hand `rm` your whole home folder as the first
    thing to remove. Read paths twice before `rm -r`, and never put `sudo` in front of it to make an error go away (lesson 2.3).
