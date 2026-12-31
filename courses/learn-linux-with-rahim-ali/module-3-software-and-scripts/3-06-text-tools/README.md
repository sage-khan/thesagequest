# 3.6 Text tools

*Pick, count, sort and change lines without opening an editor*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
sudo userdel -r trainee 2>/dev/null; sudo groupdel cybersecurity 2>/dev/null; cd; rm -rf text; mkdir text; cd text; touch 'Shell script.txt' report.zip notes-zip.txt
```

## The pipe

Linux keeps almost everything in plain text. Users, groups, settings and logs. So the tools that read text are tools for the whole system.

```bash
cat -n /etc/passwd | head -4
```

Each line is one user. Colons split it into seven fields. Name, password mark, user number, group number, a comment, the home folder and the shell. Rahim put it simply. The pipe takes what the command on the left prints and feeds it to the command on the right. Here, cut keeps the first field and head shows four lines.

```bash
cut -d: -f1 /etc/passwd | head -4
```

## Searching with grep

grep prints the lines that match. His notes spell out the name. Globally search a regular expression and print.

> **grep stands for globally search a regular expression and print**  
> The name comes from an old editor command, g/re/p. It prints every line that matches.

Find one user. Then count the lines with nologin, the shell of accounts that never log in.

```bash
grep student /etc/passwd
grep -c nologin /etc/passwd
```

Minus v turns it round. These are the lines without nologin.

```bash
grep -v nologin /etc/passwd
```

Five tools that pick from a file.

**Tools that pick**

| You type | What you get |
|---|---|
| grep student /etc/passwd | the lines that hold student |
| grep -c nologin /etc/passwd | how many lines hold it |
| grep -v nologin /etc/passwd | the lines that do not |
| cut -d: -f1 /etc/passwd | field 1 of each line, split at colons |
| wc -l /etc/passwd | how many lines the file has |

## Two traps from his class

In class he searched a listing for a script named Shell script, and grep answered that there is no file called script. Here it is again.

```bash
ls
ls | grep Shell script
```

The space split the words. grep took Shell as the pattern and script as a file to read. Quotes keep the words together.

```bash
ls | grep 'Shell script'
```

A pattern with a space needs quotes.

> **A pattern with a space needs quotes**  
> grep Shell script searches for Shell in a file named script. grep 'Shell script' searches for both words together.

His notes also look for zip files with grep dot zip. Watch what comes back.

```bash
ls | grep .zip
```

The file notes dash zip dot t x t came too. In a pattern, a dot stands for any one character.

```bash
ls | grep '\.zip$'
```

These signs make a regular expression. A caret is the start of a line, a dollar sign the end, a dot any one character.

**Signs in a pattern**

| Sign | Means |
|---|---|
| ^s | s at the start of the line |
| sh$ | sh at the end of the line |
| . | any one character |
| \. | a real dot |
| [0-9] | one digit |
| a* | a, any number of times, even none |

Users whose names start with s. And how many lines end in s h, the users with a real shell.

```bash
grep '^s' /etc/passwd | cut -d: -f1
grep -c 'sh$' /etc/passwd
```

## Sorting and counting

Now a longer pipe, one step at a time. Which shells does this system use, and how often? Take the seventh field.

![pipe](images/pipe-5.png)

uniq is meant to fold repeated lines into one. Yet nologin shows up twice.

```bash
cut -d: -f7 /etc/passwd | uniq | head -5
```

The reason is that uniq only merges lines that sit next to each other in the file.

> **uniq only merges lines that sit next to each other**  
> So sort comes first. sort | uniq -c counts every value once.

So sort them first. sort puts the same shells side by side. Then uniq -c counts each run of the same line. And sort -r n puts the biggest number first. Eighteen accounts with nologin, two with bash and one with sync.

```bash
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -rn
```

sort can also order whole lines by one field. Minus t sets the colon, minus k three picks the user number, minus n compares numbers.

```bash
sort -t: -k3 -n /etc/passwd | tail -2
```

## Changing text

tr swaps characters one for one. His exercise made names capital.

```bash
echo "learn linux with rahim" | tr a-z A-Z
head -1 /etc/passwd | tr : ' '
```

sed edits a stream. s, slash, what to find, slash, what to put. The first line now says z s h.

```bash
head -1 /etc/passwd | sed 's/bash/zsh/'
```

The file itself is unchanged. sed printed a changed copy. It writes into a file only with minus i, and slash etc slash passwd is not a place to practise that.

```bash
head -1 /etc/passwd
```

awk splits each line into fields and can test them. His notes used it to print the second field. Here it lists each user with a number of at least a thousand.

```bash
awk -F: '$3 >= 1000 {print $1, $3}' /etc/passwd
```

Five tools that change text on its way through.

**Tools that change**

| You type | What you get |
|---|---|
| tr a-z A-Z | small letters made capital |
| tr : ' ' | colons made spaces |
| sed 's/bash/zsh/' | the first bash on each line made zsh |
| sort -t: -k3 -n | lines in order of field 3, as numbers |
| awk -F: '{print $1}' | field 1, and awk can also test fields |

## Counting an attack

These small tools add up. Put four in a row, and they read an attack out of a log.

> **Four tools in a row count failed logins per address**  
> grep 'Failed password' auth.log | grep -oE 'from [0-9.]+' | sort | uniq -c | sort -rn puts the busiest address on top. Hundreds from one address is someone guessing passwords.

Pick, then sort, then count. Next, chaining commands and running them in the background.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Count the users whose shell is nologin.
2. List only the user names, one per line.
3. Count how many users have each shell, biggest first.
4. Find the files in a folder that really end in .zip.
5. Print the users with a number of 1000 or more, with awk.

## Check yourself

1. A folder holds report.zip and notes-zip.txt. Which names does this print?

   ```
   ls | grep .zip
   ```

   - report.zip only
   - both
   - none
   - an error

   <details><summary>Answer</summary>both. The dot means any character, so -zip matches too. '\.zip$' finds only real .zip files.</details>

2. Why does one shell show up several times?

   ```
   cut -d: -f7 /etc/passwd | uniq -c
   ```

   - uniq is broken
   - uniq merges only neighbouring lines
   - cut took the wrong field
   - -c means copy

   <details><summary>Answer</summary>uniq merges only neighbouring lines. Sort first, as in sort | uniq -c.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [A morning of New York taxis: pipes, filters and joins](../exercises/nyc-taxi-trips.md) (exercises with answers)

## Sources

- man grep, man uniq, man cut, man tr (manpages.ubuntu.com); his notes and manual 2.2

---

Previous: [3.5 Running your own scripts](../../module-3-software-and-scripts/3-05-running-your-own-scripts/) · Next: [3.7 Chaining commands and jobs](../../module-3-software-and-scripts/3-07-chaining-and-jobs/)
