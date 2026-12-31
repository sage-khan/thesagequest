# 2.8 Permissions in letters and numbers

*Who may read, write and run a file, and how to write it down in three digits*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cd; rm -f hello.sh
```

## Reading the letters

Every file carries nine letters of rights, in three groups of three. The owner, the group, and everyone else.

**Three letters, three times**

| Part of -rwxr-xr-- | Means |
|---|---|
| rwx | the owner may read, write and run it |
| r-x | the group may read and run it |
| r-- | everyone else may only read it |

r is read, w is write, x is execute, meaning run. A dash means that right is missing. Let us make a small script with one echo line in it, and look at what we made.

```bash
echo "echo Hello from Rahim" > hello.sh
ls -l hello.sh
```

The arrow wrote the text into a file. More on that in the next lesson. The file is r w dash for you, r for the group, r for everyone. Nobody may run it. Let us try to run it anyway.

```bash
./hello.sh
```

Permission denied. chmod, change mode, adds the right. u plus x, execute for the user who owns it.

```bash
chmod u+x hello.sh
./hello.sh
```

And it runs.

## Writing it as numbers

Letters are clear, but admins usually write rights as three digits. Each letter has a value. r is four, w is two, x is one, and you add them up.

> **r is 4, w is 2, x is 1. Add them up**  
> The three digits stand for owner, group and everyone else. 754 means rwx for the owner, r-x for the group, r-- for the rest.

So every digit runs from zero, nothing at all, to seven, everything.

**Each letter has a number**

| Digit | Letters |
|---|---|
| 0 | ---  nothing |
| 1 | --x  run |
| 2 | -w-  write |
| 3 | -wx  write and run, but not read |
| 4 | r--  read |
| 5 | r-x  read and run |
| 6 | rw-  read and write |
| 7 | rwx  everything |

One line of his class needs care. Three is write and execute, with no read. It is two plus one. The three digits are the owner, the group and everyone else, always in that order.

## Trying the numbers

Let us test three. chmod three hundred. Write and run for you, nothing for anyone else.

```bash
chmod 300 hello.sh
ls -l hello.sh
./hello.sh
```

Denied, even though x is set. A script is text, and the shell has to read it before it can run it. Without r, it cannot. Rahim warned that mode zero zero zero locks you out.

```bash
chmod 000 hello.sh
cat hello.sh
```

Not even you can read it now. But as the owner you can always change the mode back.

```bash
chmod 755 hello.sh
ls -l hello.sh
```

Seven five five. Everything for you, read and run for the rest.

## Where to start

Which numbers should you use? His class heard seven four one. That gives everyone else execute alone, and as you saw, that does not run a script.

**Good places to start**

| Mode | For |
|---|---|
| 644 | files. You write, everyone reads. New files start here on this machine |
| 755 | folders and programs. Everyone may enter or run, only you change |
| 600, 700 | private files and folders |

Most admins start with six four four for files and seven five five for folders and programs. New files on this machine start at six four four already. For anything private, six hundred or seven hundred. His other advice stands. Learn these numbers by heart. In a data centre, you may have no phone and no Google, only the terminal.

## The last digit

Watch the last digit most closely, the one for everyone else. If it holds a two, as two, three, six and seven do, anyone may write.

> **A file that every account may write to is a door anyone can walk through**  
> find / -xdev -type f -perm -0002 lists them. Investigators do the opposite with their own working copies, chmod 444, so nothing changes them by accident.

Four, two, one. In the next lesson we send the output of commands into files.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make hello.sh, try to run it, and read the error.
2. chmod u+x and run it again.
3. Try chmod 300 and chmod 000. What happens?
4. Put it back with chmod 755 and read ls -l.

## Check yourself

1. What does chmod 640 give?

   - owner rw-, group r--, others nothing
   - owner r--, group rw-, others nothing
   - owner rwx, group r--, others nothing
   - everyone rw-

   <details><summary>Answer</summary>owner rw-, group r--, others nothing. 6 is 4 and 2, read and write. 4 is read. 0 is nothing.</details>

2. A script has mode 711. Can other users run it?

   - yes, they have x
   - no, the shell must read the script first
   - only with sudo
   - only the group

   <details><summary>Answer</summary>no, the shell must read the script first. Execute alone works for compiled programs, not for scripts.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man chmod (GNU coreutils)
- man bash, umask

---

Previous: [2.7 Groups and ownership](../../module-2-users-editors-and-rights/2-07-groups-and-ownership/) · Next: [2.9 Redirection: output into files](../../module-2-users-editors-and-rights/2-09-redirection/)
