# 2.3 Copy, move and delete

*Four commands you will type every day, and the one that never asks twice*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Making a folder and copying

Rahim used his own name for the examples, so we will too. First a folder. M K dir, make directory, Rahim. And with touch, an empty file called rahim dot text. Now copy it. C P, the file, then the new name. Two files now. To copy a whole folder with everything inside it, add -r, for recursive. The copy called Backup holds the same file. Without -r, C P refuses to copy a folder.

## Moving and renaming

M V moves a file. Give it the file and the folder it should go to. Rahim dot text now lives in Documents. And if the second name is not a folder, M V moves the file to that name. copy dot text became notes dot text. That is how you rename in the terminal.

His class was told there is no rename command. A fresh Ubuntu has none, though one can be added for changing many names at once. M V is the one you will use every day.

## Deleting

R M removes a file. R M -r removes a folder with all that is inside it. No question, no recycle bin. What R M removes is gone.

Rahim's warning was strict. Never run R M -r with sudo, unless you are sure of every letter. One wrong folder name, and you may be installing Linux again. If you want a question first, add minus i. R M asks before each file. So far, four commands. Make a folder, copy, move, remove.

**Four commands**

| Command | What it does |
|---|---|
| mkdir Rahim | makes a folder |
| cp rahim.txt copy.txt | copies a file. cp -r copies a folder with all inside it |
| mv rahim.txt Documents/ | moves a file. With a new name, it renames |
| rm copy.txt | removes a file. rm -r removes a folder with all inside it |

## What the star removes

One more from his notes. R M star dot star, he said, removes everything in the folder. Let us test it with three files. It asks about a dot text. Yes. And b dot log. Yes again. The file called README is still there. The star dot star pattern only matches names with a dot inside them.

**What the star pattern really removes**

| Name | Removed? |
|---|---|
| a.txt, b.log | yes, the name has a dot |
| README | no, there is no dot in the name |
| .bashrc | no, names that start with a dot are left out |

And names that start with a dot, the hidden ones, are left out too.

## Copies and their times

Copying has a side you cannot see in the file manager. Every file carries times, and a copy can change them.

## Your turn

Now it is up to you. Make a practice folder, copy, rename and delete inside it, and try R M minus i with a star.

A short check. How do you rename notes dot text to plan dot text?

M V notes dot text plan dot text. And a folder holds a dot text, README and dot bash R C. What does R M star dot star remove?

Only a dot text. Copy freely, delete carefully. In the next lesson we ask Linux itself for help.

## Your turn

1. Make a folder called practice and go into it.
2. Make a file with touch, copy it, and rename the copy with mv.
3. Copy the whole folder with cp -r and look inside the copy.
4. Make a.txt, b.log and README, run rm -i *.* and see which ones it asks about.

## Check yourself

1. How do you rename notes.txt to plan.txt?

   - rename notes.txt
   - cp -r notes.txt plan.txt
   - mv notes.txt plan.txt
   - rm notes.txt plan.txt

   <details><summary>Answer</summary>mv notes.txt plan.txt. mv moves the file to a new name. That is a rename.</details>

2. A folder holds a.txt, README and .bashrc. What does rm *.* remove?

   - all three
   - a.txt only
   - a.txt and README
   - nothing

   <details><summary>Answer</summary>a.txt only. Only names with a dot inside them. Names that start with a dot are skipped.</details>

## Sources

- man cp, man mv, man rm (GNU coreutils)
- bash manual, Pattern Matching: a leading dot must be matched explicitly
