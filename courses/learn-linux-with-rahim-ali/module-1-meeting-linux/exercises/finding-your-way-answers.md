# Finding Your Way Around, Answers

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 1](../README.md).

1. `keyboards`, `percussion`, `strings` and `winds`.

   ```
   cd ~/music
   ls
   ```

2. `ls strings winds` prints a header for each folder, `strings:` and then `winds:`, with a blank line between them.

3. It is a directory. A plain file starts with `-`, a symbolic link with `l`.

4. 35 directories. `tree` counts the folder it starts in as well, here `~/music` itself, so 34 below it plus one. `find
   ~/music -type d | wc -l` gives 35 for the same reason.

5. You are back in `~/music`, and `cd -` printed the full path of the folder it took you to, `/home/YOUR_USER/music`. A second
   `cd -` takes you to the sitar folder again. It swaps between the last two places.

6. Three, since `cd ../../..` goes from `sitar` to `plucked`, to `strings`, to `music`.

7. In your home folder. `pwd` prints `/home/YOUR_USER`.

8. ```
   cd ~/music/strings/bowed
   pushd ../plucked/rubab
   pushd ../../../winds/brass/tuba
   ```

   The first prints `~/music/strings/plucked/rubab ~/music/strings/bowed`, the second
   `~/music/winds/brass/tuba ~/music/strings/plucked/rubab ~/music/strings/bowed`. The folder you are in comes first and the
   oldest comes last, because a stack is read from the top.

9. The first `popd` takes you to the rubab, the second to the bowed strings, and the third says
   `bash: popd: directory stack empty`. The current folder is always the top of the stack, so after two `popd` there is
   nothing left to go back to.

10. `dirs -v` numbers the stack from 0, the folder you are in. `~2` stands for entry 2, the bowed strings, so `cd ~2` takes
    you there. `~3` does not exist on a stack of three, and `cd ~3` fails with "No such file or directory". Afterwards entry 0
    has changed to the bowed strings, because `cd` replaces the top of the stack, while `pushd` adds to it.

11. ```
    cat ~/music/keyboards/harmonium/notes.txt
    less ~/music/keyboards/harmonium/notes.txt
    ```

    `q` leaves `less`.

12. The cello comes first. The shell fills in the star and sorts the names before `cat` sees them, and `cello` sorts before
    `double-bass`, `viola` and `violin`.

13. ```
    ls -l ~/music/percussion/drums/tabla
    ```

    The file is 74 bytes, i.e. three lines of text, each ending in a new line. Your number is the same, since the script writes the
    same words on every machine.
