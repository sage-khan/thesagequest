# 3.9 Finding files

*Search the disk by name, type, size and age*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cp /etc/skel/.bashrc ~/.bashrc; cd; rm -rf finds; mkdir -p finds/notes finds/old; cd finds; touch a.zip b.zip notes/plan.txt notes/c.zip old/report.log; touch -d '40 days ago' old/report.log
```

## Where a command lives

To find where a command lives, Rahim used which. It looks only in the folders of PATH.

```bash
which ls lscpu
```

For any file at all there is find. Give it a place and a test. Here, a file called lscpu somewhere below slash user.

```bash
find /usr -name lscpu
```

His slides leave out minus name. Then find only checks the one path you typed and prints it back.

```bash
find /usr/bin/lscpu
```

find walks every folder below the one you give it.

> **find walks every folder below the one you give it**  
> First comes the place, then the tests, as in find /usr -name lscpu. Without -name, find /var/log/startup.log only checks that one path.

## The whole disk

Search from the root, and find reports every folder you may not open.

```bash
find / -name passwd 2>&1 | head -6
```

As in his notes, send the errors to slash dev slash null, and only the answers remain.

```bash
find / -name passwd 2>/dev/null
```

## The star trap

This folder holds two zip files and two folders. His notes search for zips with a bare star.

```bash
ls
find . -name *.zip
```

The command find even guesses why. Bash had already turned star dot zip into a dot zip and b dot zip. Putting it in quotes stops that.

```bash
find . -name '*.zip'
```

Three, including the one inside notes. Without quotes it can be worse. With one zip in the folder there is no error, just a wrong answer.

```bash
cd ~/finds/notes
find ~/finds -name *.zip
cd ~/finds
```

Only c dot zip. His slides also search slash var slash log slash star dot log. That is the same mistake. The shell lists one folder, and find never looks deeper.

```bash
find /etc/*.conf | wc -l
find /etc -name '*.conf' 2>/dev/null | wc -l
```

Nineteen against a hundred and one. Quote the pattern, or the shell fills it in first.

> **Quote the pattern, or the shell fills it in first**  
> find . -name '*.zip' searches every folder. Without quotes, bash turns *.zip into the zip files of the folder you stand in.

## Type, age and size

Minus type d keeps folders. Minus mtime plus thirty keeps files changed more than thirty days ago.

```bash
find . -type d
find . -mtime +30
```

Minus size finds the big ones. These are the programs bigger than five megabytes.

```bash
find /usr/bin -size +5M
```

Minus exec runs a command on each file. The braces stand for the file, and the backslash and semicolon end the command.

```bash
find . -mtime +30 -exec ls -l {} \;
```

Tests and actions in one table.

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

> **Print first, delete second**  
> Run the same find with -print, read the list, then add -delete or -exec rm. A -delete placed first deletes everything below the starting folder.

Here it is safe. One old file, and it is gone.

```bash
find . -mtime +30 -delete
find . -type f
```

On a real server, logrotate does this job, as his slides say. It comes in a later lesson.

## locate

There is a faster tool called locate. It does not walk the disk. It looks things up in an index.

> **locate searches an index, not the disk**  
> Fast, but only as fresh as the index. updatedb rebuilds it, usually once a day. On Ubuntu it comes in the plocate package, installed with sudo apt install plocate.

## Finding what changed

Find also looks at time, and that is what an investigator wants first.

> **find can list what changed in the last hour, or since a moment you trust**  
> find / -xdev -mmin -60 2>/dev/null, or -newer with a file whose time you know. After a break-in, that is where the trail starts.

The place first, the pattern in quotes, and delete last. Next, a case study with real data.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find every file named passwd on the disk, without the errors.
2. Find every .conf file below /etc, and count them.
3. Make two zip files and see find fail without quotes.
4. Find files older than 30 days in a test folder, print them, then delete them.
5. Find the programs in /usr/bin bigger than 5 megabytes.

## Check yourself

1. Your folder holds a.zip and b.zip. What happens?

   ```
   find . -name *.zip
   ```

   - it finds both
   - an error, "paths must precede expression"
   - it finds every zip on the disk
   - nothing at all

   <details><summary>Answer</summary>an error, "paths must precede expression". bash turns *.zip into a.zip b.zip, and find gets one name too many. Quote the pattern.</details>

2. What does this keep?

   ```
   find /var/log -mtime +30
   ```

   - files changed in the last 30 days
   - files changed more than 30 days ago
   - files of 30 megabytes
   - the 30 newest files

   <details><summary>Answer</summary>files changed more than 30 days ago. Plus means more than. Minus 7 means within the last 7 days.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man find, man plocate, man updatedb.plocate (manpages.ubuntu.com); packages.ubuntu.com resolute plocate; his Basics 19

---

Previous: [3.8 Make the shell your own](../../module-3-software-and-scripts/3-08-make-the-shell-your-own/) · Next: [3.10 A case study with real data](../../module-3-software-and-scripts/3-10-a-case-study-with-real-data/)
