# 1.5 The tree of folders

*The same place, seen in the file manager and in the terminal*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The idea

When you move to a new city, the first thing you need is a map. Today we draw the map of a Linux system, and then we walk through it twice, once with the mouse and once with the keyboard. Everything in Linux starts with one forward slash. In Windows each drive has its own letter. Linux has one single tree, and every drive you connect becomes a branch of it.

![tree](images/tree-3.png)

This slash is called the root. All other folders hang below it.

Home holds one folder for each person who uses the computer. Ours is called student, and this is the place where you may do what you like. Etc holds the settings of the system, and nearly all of them are plain text that you can read. Var is for things that keep growing, such as the logs. Dev is a strange one. Your disk, your keyboard and your terminal appear there as if they were files.

Under usr you find the installed programs, and tmp is for things that nobody needs tomorrow. These names are conventions and not laws. If you put your settings somewhere else, the computer will not crash. But ten other people work on the same machine, and they will look for them in etc.

## Hands on, where am I

Now the real thing. On the left is the file manager, which you know from any computer. On the right is the terminal. Both are looking at the same disk. The first question is always, where am I? The command is pwd, print working directory. It answers /home/student. Read it from the left. Start at the root, go into home, then into student. The window on the left shows the same place and simply calls it Home. The second question is, what is here? The command is ls, short for list. Compare the two sides. Documents, downloads, music, pictures, shop and videos. The same six folders, once as pictures and once as words.

## Hands on, walking down

Let us go into the shop. With the mouse you click twice on the folder. In the terminal you type cd, change directory, and the name of the folder. Look at the prompt. It has changed, and now it tells you that you are in shop. The little wave in front of it is the short sign for your home folder. Now list again. There are three folders here and one file, and both sides agree. If you want to know more than the names, add -l, for long. Now each line begins with a letter. The letter d means directory, and a dash means an ordinary file.

## Hands on, making something

To see that this is really one and the same place, we make a new folder in the terminal. Keep your eyes on the left side. We type mkdir. It means, make a directory. The new folder is called returns. And there it is. You did not touch the window, yet the folder has appeared in it.

## Hands on, hidden files

Some files do not show themselves. If a name begins with a dot, Linux leaves it out of the list. Add -a, for all. Now you see a file called dot old prices. The file manager can show it as well, when you ask it to show hidden files. Hidden does not mean secret. Anybody who may read this folder can read that file. The dot only keeps the list tidy.

## Hands on, going back up

In the list there were two more strange names, one dot and two dots. One dot is the folder you are in now. Two dots are the folder above it.

**Four short names worth knowing**

| You type | It means |
|---|---|
| / | the root of the tree |
| ~ | your home folder |
| . | the folder you are in now |
| .. | the folder above this one |

So there are four short names to remember. The slash for the root, the wave for your home, one dot for here, and two dots for one step up. We go down into orders, and then into the year 2026. You can do this in one step, with a slash between the two names. One file is waiting here, and the command cat prints it. Two dots bring us up by one. Two dots, a slash, and two dots again bring us up by two. And cd alone, with nothing behind it, always brings you home. When you are lost, remember this one. One last walk, all the way to the root. Here are the folders from our map.

## Folders every account can write to

Three folders in the tree are open to every account on the machine. Look at their rights. The last letters say that anyone may write there. That is why an investigator looks in them early.

## Your turn

Now I want you to do it alone. Go home. Then go into shop, orders and 2025 with one single command. Print where you are. Go up two levels, and list everything there, the hidden files too.

Pause the video, and try it before you look at the solution. Here is one way to do it. First cd, to be sure that we start at home. Then the whole way in one line. Where are we? pwd gives the full address. Two levels up, and then the list with everything in it.

## Check yourself

You are in /home/student/shop. Where does cd .. take you?

To /home/student, one step up. And which command also shows the files whose name starts with a dot?

It is ls -a. And remember that a hidden file is only out of the way. It is not protected. Take one thing with you from this lesson. The folder in the window and the folder in the terminal are the same folder. In the next lesson we look at paths, the full address and the short way.

## Your turn

1. Go to your home folder.
2. Go into shop, then orders, then 2025, with one single command.
3. Print the path of the place where you are now.
4. Go up two levels and list what is there, hidden files too.

## Check yourself

1. You are in /home/student/shop. Where does cd .. take you?

   - /
   - /home/student
   - /home/student/shop/orders
   - nowhere, there is an error

   <details><summary>Answer</summary>/home/student. Two dots are the folder above the one you are in.</details>

2. Which command also shows files whose name starts with a dot?

   - ls
   - ls -a
   - pwd
   - cd .

   <details><summary>Answer</summary>ls -a. The letter a stands for all. A dot at the start of the name only hides the file from the usual list. It does not protect it.</details>

## Sources

- man hier
- man ls
- man cd (bash)
- man pwd
- Filesystem Hierarchy Standard 3.0
