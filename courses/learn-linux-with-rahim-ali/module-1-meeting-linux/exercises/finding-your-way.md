# Finding Your Way Around

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 1](../README.md). Goes with lesson [1.5](../1-05-the-tree-of-folders/).

Lesson 1.5 showed the tree of folders on a fresh system. Here you get a tree of your own to walk through, one built from
musical instruments, with four families, the way the instruments make their sound, and one folder per instrument with a small
`notes.txt` inside. Some of the instruments in it, the sitar, the rubab, the bansuri, the tabla and the harmonium, belong to the
music of South Asia, and the rest you will find in any orchestra.

## Build the Tree

Save the script [setup-music.sh](setup-music.sh) in your home folder and run it once. It uses brace expansion and a loop,
which lessons 3.2 and 3.4 explain; for now it is enough that it builds `~/music` and tells you how many instruments it made.

```
cd ~
nano setup-music.sh        # paste the script, save with Ctrl+O, leave with Ctrl+X
bash setup-music.sh
```

`tree` may not be on your system yet. `sudo apt install tree` adds it on Ubuntu (lesson 1.3).

## Walk It

1. Go into `~/music` and list it. Which four families are there?
2. `ls` takes more than one folder at a time. List `strings` and `winds` with one command. How does `ls` tell you which
   lines belong to which folder?
3. List `~/music` in the long form with `ls -l`. What does the `d` at the start of every line mean?
4. Run `tree -d` inside `~/music`. How many folders does it count, and why is that one more than the 34 folders you can count
   under `~/music` by hand?
5. Go into `strings/plucked/sitar`, then type `cd -`. Where are you, and what did `cd -` print? Type it once more.
6. From the sitar folder, climb back to `~/music` with `..` alone. How many `..` do you need?
7. Type `cd` with nothing after it, and then `pwd`. Where are you?

## Remember Where You Were

`cd -` remembers one place. `pushd` remembers as many as you like, on a stack, and `popd` takes them back off, newest first.

8. Go to `~/music/strings/bowed`. Then `pushd ../plucked/rubab`, and from there `pushd ../../../winds/brass/tuba`. What does
   each `pushd` print, and in what order are the folders listed?
9. Run `popd` until it complains. Where does each `popd` take you, and what does the last one say?
10. `dirs -v` prints the stack with numbers. Build the stack of question 8 again, then try `cd ~2`, then `cd ~3`. What does
    each do, and what does `dirs -v` show afterwards? (`man bash` explains it under "Tilde Expansion".)

## Read What Is Inside

11. Show `notes.txt` of the harmonium with `cat`. Then open the same file with `less`. How do you leave `less`?
12. Print every `notes.txt` of the bowed strings with one `cat` command, using the star (`cat ~/music/strings/bowed/*/notes.txt`).
    Which instrument comes first, and why that one?
13. Long-list the folder of the tabla. How big is `notes.txt`, in bytes?

## Clear Up

Keep `~/music`. The exercise of lesson 2.3 builds on it.

The answers are in [finding-your-way-answers.md](finding-your-way-answers.md). Try every task first.
