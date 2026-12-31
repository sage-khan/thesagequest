# Four, Two, One

*An article to go with lesson 2.8 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim had one piece of advice for this lesson that he repeated until the class could say it with him. Learn these numbers by heart. In a data centre you may have no phone and no Google, only a terminal and a file that will not open. By the end of this article you will be able to read any set of rights at a glance, and write them down in three digits.

## Nine Letters

Every file carries nine letters of rights, in three groups of three.

| Part of `-rwxr-xr--` | Means |
|---|---|
| `rwx` | the owner may read, write and run it |
| `r-x` | the group may read and run it |
| `r--` | everyone else may only read it |

r is read, w is write, x is execute, which means run. A dash means that right is missing. The `chmod` manual names the three groups in the same order, the user who owns the file, "other users who are members of the file's group", and the users "in neither of the two preceding categories" (GNU coreutils, chmod(1)) [1]. The first character, before the nine, tells the kind of file. A dash is a plain file, a d a directory.

## Permission Denied

Let us make a small script with one line in it.

```
echo "echo Hello from Rahim" > hello.sh
ls -l hello.sh
./hello.sh
```

The arrow writes the text into a file, which is the subject of the next lesson. The listing shows `rw-r--r--`. Read and write for you, read for the group, read for everyone. Nobody may run it, so the third line answers with permission denied.

`chmod`, change mode, adds the right.

```
chmod u+x hello.sh
./hello.sh
```

u for the user who owns it, plus, x. Now it runs.

## Count to Seven

Letters are clear, but administrators usually write rights as digits. The manual explains the trick in one sentence. A numeric mode is "derived by adding up the bits with values 4, 2, and 1" [1]. Read is 4, write is 2, execute is 1, and you add them up.

| Digit | Letters |
|---|---|
| 0 | `---` nothing |
| 1 | `--x` run |
| 2 | `-w-` write |
| 3 | `-wx` write and run, but not read |
| 4 | `r--` read |
| 5 | `r-x` read and run |
| 6 | `rw-` read and write |
| 7 | `rwx` everything |

Three digits, then, one each for the owner, the group and everyone else, always in that order. 754 means `rwx` for the owner, `r-x` for the group and `r--` for the rest. A fourth digit can stand in front, and the manual notes that "omitted digits are assumed to be leading zeros" [1]. That front digit holds the special rights of lesson 2.10.

## Three Is Not Read

One line of his class needs care. Three is two plus one, write and execute, with no read at all. Test it.

```
chmod 300 hello.sh
ls -l hello.sh
./hello.sh
```

Denied, even though x is set. A script is text, and something has to read it before it can run. The `execve` manual explains what happens when you run one. The kernel starts the interpreter and passes it the script's "pathname" as an argument (Linux man-pages, execve(2)) [2], and the interpreter then opens the file by that name like any other file. Without r, that fails. A compiled program is different, since the kernel loads it itself, so execute alone is enough for those.

## Locked Out, Briefly

Rahim warned that mode 000 locks you out.

```
chmod 000 hello.sh
cat hello.sh
```

Not even you can read it now. Still, the lock has a key that never leaves your pocket. The system call behind `chmod` asks only one thing, that "the effective UID of the calling process must match the owner of the file, or the process must be privileged" (Linux man-pages, chmod(2)) [3]. It does not ask for any right on the file itself. So the owner can always put it back.

```
chmod 755 hello.sh
```

## Where to Start

Which numbers should you use? His class heard 741. That gives everyone else execute alone, and as you just saw, execute alone does not run a script.

| Mode | For |
|---|---|
| 644 | files; you write, everyone reads |
| 755 | folders and programs; everyone may enter or run, only you change |
| 600, 700 | private files and private folders |

New files on our machine already started at 644, and new folders at 755. That comes from the umask, a mask of rights a new file does not get. The `login.defs` manual says that when nothing else is set, "the mask will be initialized to 022" (shadow-utils, login.defs(5)) [4]. A new file asks for 666, the mask takes away 022, and 644 is left. Type `umask` to see yours.

## The Last Digit

Watch the last digit most closely, the one for everyone else. Any digit that contains the 2, meaning 2, 3, 6 or 7, lets every account on the machine write to that file. A file every account may write to is a door anyone can walk through. If a script that root runs every night is writable by all, any user can add a line to it, and the next night root runs that line.

`find` lists such files.

```
sudo find / -xdev -type f -perm -0002
```

`-perm -0002` matches files where, in the manual's words, "all of the permission bits mode are set" (GNU findutils, find(1)) [5], here the write bit for others. `-xdev` tells it "don't descend directories on other filesystems" [5], so it stays on the system disk. On a clean machine the list is short. Each entry deserves a reason.

Investigators do the opposite with their own working copies. A copy of evidence set to 444, read for all and write for none, cannot be changed by an editor saving over it by accident. It is a small habit, and it saves awkward questions later about who changed what.

## Exercises

Allow fifteen minutes.

1. Make `hello.sh`, try to run it, and read the error.
2. Run `chmod u+x` and run it again.
3. Try `chmod 300` and `chmod 000`. What happens each time?
4. Put it back with `chmod 755` and read `ls -l`.
5. Run `umask`, make a new file and a new folder, and check their modes.
6. Run the `find` line above and look up one of the files it lists.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does `chmod 640` give?
   <details><summary>Answer</summary>`rw-` for the owner, `r--` for the group, nothing for others. 6 is 4 and 2, read and write.</details>
2. A script has mode 711. Can other users run it?
   <details><summary>Answer</summary>No. They may execute it, but they cannot read it, and a script must be read.</details>
3. You set your own file to 000. Can you still get it back?
   <details><summary>Answer</summary>Yes. As the owner you may always change its mode, for example with `chmod 644`.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Four, two, one. Say it until it is as automatic as your own phone number. In the next lesson we send the output of commands into files.

## References

1. GNU coreutils, "chmod(1): change file mode bits," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. Linux man-pages project, "execve(2): execute program," section Interpreter scripts, Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
3. Linux man-pages project, "chmod(2): change permissions of a file," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
4. shadow-utils, "login.defs(5): shadow password suite configuration," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
5. GNU findutils, "find(1): search for files in a directory hierarchy," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/noble/man1/find.1.html. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
