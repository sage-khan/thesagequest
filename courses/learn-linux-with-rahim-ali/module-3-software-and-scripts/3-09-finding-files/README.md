# 3.9 Finding files

*Search the disk by name, type, size and age*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Where a command lives

To find where a command lives, Rahim used which. It looks only in the folders of PATH. For any file at all there is find. Give it a place and a test. Here, a file called lscpu somewhere below slash user. His slides leave out minus name. Then find only checks the one path you typed and prints it back. find walks every folder below the one you give it.

## The whole disk

Search from the root, and find reports every folder you may not open. As in his notes, send the errors to slash dev slash null, and only the answers remain.

## The star trap

This folder holds two zip files and two folders. His notes search for zips with a bare star. The command find even guesses why. Bash had already turned star dot zip into a dot zip and b dot zip. Putting it in quotes stops that. Three, including the one inside notes. Without quotes it can be worse. With one zip in the folder there is no error, just a wrong answer. Only c dot zip. His slides also search slash var slash log slash star dot log. That is the same mistake. The shell lists one folder, and find never looks deeper. Nineteen against a hundred and one. Quote the pattern, or the shell fills it in first.

## Type, age and size

Minus type d keeps folders. Minus mtime plus thirty keeps files changed more than thirty days ago. Minus size finds the big ones. These are the programs bigger than five megabytes. Minus exec runs a command on each file. The braces stand for the file, and the backslash and semicolon end the command. Tests and actions in one table.

**Tests and actions**

| You add | find keeps |
|---|---|
| -name '*.zip' | names that match, small and capital letters apart |
| -iname 'readme*' | the same, any case |
| -type d | folders only, f for files |
| -mtime +30 | changed more than 30 days ago |
| -size +5M | bigger than 5 megabytes |
| -exec ls -l {} \; | runs a command on each one |

His slides delete old logs this way, with a warning. Print the list first, then delete.

Here it is safe. One old file, and it is gone. On a real server, logrotate does this job, as his slides say. It comes in a later lesson.

## locate

There is a faster tool called locate. It does not walk the disk. It looks things up in an index.

## Finding what changed

Find also looks at time, and that is what an investigator wants first.

## Your turn

Now search the disk yourself.

A short check. Your folder holds a dot zip and b dot zip. You type find dot minus name star dot zip, without quotes. What happens?

An error. bash filled in the star, and find got one name too many. And what does find slash var slash log minus mtime plus thirty keep?

Files changed more than thirty days ago. The place first, the pattern in quotes, and delete last. Next, a case study with real data.

## Your turn

1. Find every file named passwd on the disk, without the errors.
2. Find every .conf file below /etc, and count them.
3. Make two zip files and see find fail without quotes.
4. Find files older than 30 days in a test folder, print them, then delete them.
5. Find the programs in /usr/bin bigger than 5 megabytes.

## Check yourself

1. Your folder holds a.zip and b.zip. What happens?

   - it finds both
   - an error: paths must precede expression
   - it finds every zip on the disk
   - nothing at all

   <details><summary>Answer</summary>an error: paths must precede expression. bash turns *.zip into a.zip b.zip, and find gets one name too many. Quote the pattern.</details>

2. What does this keep?

   - files changed in the last 30 days
   - files changed more than 30 days ago
   - files of 30 megabytes
   - the 30 newest files

   <details><summary>Answer</summary>files changed more than 30 days ago. Plus means more than. Minus 7 means within the last 7 days.</details>

## Sources

- man find, man plocate, man updatedb.plocate (manpages.ubuntu.com); packages.ubuntu.com resolute plocate; his Basics 19
