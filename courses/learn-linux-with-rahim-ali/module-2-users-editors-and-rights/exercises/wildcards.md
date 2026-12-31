# Picking Files by Pattern

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). Goes with lesson [2.3](../2-03-copy-move-delete/).

In lesson 2.3 Rahim's `rm *.*` turned out to remove fewer files than his notes promised. Patterns like `*.*` are filled in
by the shell before the command ever runs, and once you see that, you can pick any group of files out of a crowd. This
exercise gives you a crowd of 221 empty files with the kinds of names you find in a real download folder.

## Make the Crowd

The command uses brace expansion, which lesson 3.2 explains. Type it on one line.

```
mkdir -p ~/mixed && cd ~/mixed
touch photo-{001..120}.jpg scan-{01..40}.jpeg clip-{1..30}.gif libsound.so.{1..9} libvideo.so.{10..12} notes-{a..e}.txt google-{maps,drive,photos}.png google_readme report-{2024,2025}.{pdf,odt} a{b,r,c}c{1,2}.log .hidden.jpg
ls | wc -l
```

`ls | wc -l` counts the names `ls` prints, one per line when its output goes into a pipe. It should say 221.

## Sort Them Out

1. List only the GIF files. How many are there?
2. Make a folder `gif` and move every GIF into it with one `mv`. Now run `ls *.gif` again. What does `ls` say, and why does it
   say it about a file called `*.gif`?
3. Some photos end in `.jpg` and some in `.jpeg`. Make a folder `jpeg` and move both kinds into it with one command. How
   many files are in `jpeg`?
4. One JPEG did not move. Which one, and why not?
5. The question mark stands for exactly one character. List the libraries whose version number has one digit only.
6. List every file that starts with `google` and has a dot somewhere after it. Which `google` file is missing from the list,
   and why?
7. List every file whose name starts with `a`, has `c` as its third character, and has an extension.
8. Square brackets stand for one character out of a set. List the PDF reports of 2024 and 2025 with one pattern, and then the
   notes `b`, `c` and `d` with a range.
9. Turn on the extended patterns with `shopt -s extglob`. Now `!(pattern)` means every name that does not match. List
   everything except the logs, the libraries and the two folders, in one `ls -d`.

## Put It Back

10. Move the photos and clips back out of `jpeg` and `gif`, remove the two folders, and count again. Do you get 221?
11. Finish with `cd ~ && rm -r ~/mixed`. Before you press Enter, read the command once more. Which part of it would hurt if
    you mistyped it?

The answers are in [wildcards-answers.md](wildcards-answers.md). Try every task first.
