# Building and Clearing, Answers

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md).

1. ```
   cd ~
   mkdir band
   cd band
   mkdir qawwali
   mkdir qawwali/harmonium
   ```

2. `mkdir: cannot create directory 'rock/guitar/electric': No such file or directory`. `mkdir` makes only the last folder of
   a path, and here `rock` and `rock/guitar` do not exist yet.

3. ```
   mkdir -p rock/guitar/electric rock/drums
   ```

   `-p` makes every missing folder on the way and stays quiet if a folder is already there.

4. `tree` shows `qawwali` with `harmonium` inside, and `rock` with `drums` and `guitar/electric`.

5. `rmdir: failed to remove 'qawwali': Directory not empty`. `rmdir` removes only empty folders, which makes it the safe tool
   to tidy up with.

6. ```
   rmdir qawwali/harmonium
   rmdir qawwali
   ```

7. It removes `electric` and `guitar`, then stops at `rock` with
   `rmdir: failed to remove directory 'rock': Directory not empty`, because `rock/drums` is still in it. `rock` and
   `rock/drums` are left.

8. ```
   mkdir -p qawwali/harmonium qawwali/tabla rock/guitar rock/drums
   touch qawwali/harmonium/scale.txt qawwali/tabla/taal.txt rock/guitar/chords.txt rock/drums/beat.txt
   ```

9. ```
   cp ~/music/strings/plucked/sitar/notes.txt sitar-notes.txt
   ```

10. `-r`, for recursive, as in `cp -r ~/music/percussion .`. Without it, `cp` says `-r not specified; omitting directory`.

11. ```
    cp -r -v ~/music/keyboards ~/music/winds/brass .
    ```

    Every line of the output has the form `'source' -> 'copy'`, one for each folder and each file.

12. ```
    cd ~
    mv band ensemble
    ```

    Yes. Renaming a folder changes its name in its parent folder and touches nothing inside it.

13. ```
    cd ~/ensemble
    mv rock/guitar/chords.txt songs.txt
    mv songs.txt rock/guitar/chords.txt
    ```

    `mv` moves and renames with the same command. When the last name is an existing folder, the file goes into it; otherwise
    the last name becomes the new name.

14. ```
    mv -v percussion qawwali
    ```

    It prints `renamed 'percussion' -> 'qawwali/percussion'`.

15. ```
    rm sitar-notes.txt
    rm brass
    rm -r brass
    ```

    Plain `rm brass` answers `rm: cannot remove 'brass': Is a directory`. `rm -r` removes the folder with everything inside,
    and it does so without a question and without a recycle bin.

16. `rm` asks before it goes into each folder and before it removes each file or folder. With yes, yes, yes it enters `rock`,
    enters `rock/drums` and removes `beat.txt`; with no to the rest, `rock` keeps both folders, `drums` (now empty) and
    `guitar` with `chords.txt`.

17. Once, with the question `rm: remove 1 argument recursively?`. `-I` asks a single time for the whole job, and only when it removes more than
    three files or works recursively, which is gentler than `-i` and still catches a slip of the finger.

18. ```
    rm -r -v rock
    cd ~
    rm -r ensemble
    ls ~
    ```

    `-v` prints `removed ...` and `removed directory ...` for each item, the last line being `removed directory 'rock'`.
