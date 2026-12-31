# Building and Clearing

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). Goes with lesson [2.3](../2-03-copy-move-delete/).

Lesson 2.3 made one folder, copied one file and removed both. This exercise does the same on a larger scale, so that you
meet every error those commands can give you on a quiet afternoon, and not on a server at night. It uses the tree `~/music`
from the exercise of lesson 1.5; if you skipped that one, run its [setup script](../../module-1-meeting-linux/exercises/setup-music.sh) first.

We build a folder `~/band` for two very different bands, a qawwali party and a rock group, fill it with copies from
`~/music`, rename and move things around, and finally take it all down again.

## Make Folders

1. In your home folder, make `band` and go into it. Make `qawwali`, and inside it `harmonium`.
2. Now try `mkdir rock/guitar/electric`. What does `mkdir` say, and why?
3. Make the same path with `-p` (or its long name `--parents`), and make `rock/drums` beside it.
4. Run `tree` inside `~/band` and check that you have what you expected.

## Remove Empty Folders

5. Try `rmdir qawwali`. What happens?
6. Remove `qawwali/harmonium` first and then `qawwali`.
7. Now `rmdir -p rock/guitar/electric`. It removes `electric` and then tries each parent in turn. Where does it stop, and why
   there? What is left of `rock`?

## Fill It

8. Make the folders again, `qawwali/harmonium`, `qawwali/tabla`, `rock/guitar` and `rock/drums`, and put one empty file in each
   with `touch`, named `scale.txt`, `taal.txt`, `chords.txt` and `beat.txt`.
9. Copy the sitar's `notes.txt` from `~/music` into `~/band` under the name `sitar-notes.txt`.
10. Copy the whole family `~/music/percussion` into `~/band`. Plain `cp` refuses a folder. What do you have to add?
11. Copy `~/music/keyboards` and `~/music/winds/brass` into `~/band` in one command, and make `cp` tell you every file and
    folder it copies.

## Rename and Move

12. Go back to your home folder and rename `band` to `ensemble`. Is the content still there?
13. Inside `ensemble`, move `rock/guitar/chords.txt` to `songs.txt` in the folder you are in. Then put it back where it came
    from.
14. Move the whole `percussion` folder into `qawwali`, and make `mv` report what it did.

## Take It Down

15. Remove `sitar-notes.txt` with plain `rm`. Then try plain `rm` on `brass`. What do you need to remove a folder with
    everything in it?
16. Remove `rock` with `rm -r -i`. Say yes to the first three questions and no to the rest. What is left of `rock`?
17. Remove `keyboards` with `rm -r -I` instead. How many times does it ask?
18. Remove what is left of `rock` with `rm -r -v`, and then all of `ensemble`. Check with `ls ~` that `music` is still there.

The exercise on wildcards is next. Keep `~/music`; you will not need it again until lesson 3.6, but it does no harm.

The answers are in [building-and-clearing-answers.md](building-and-clearing-answers.md). Try every task first.
