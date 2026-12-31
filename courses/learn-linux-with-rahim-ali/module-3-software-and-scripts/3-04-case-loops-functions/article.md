# Groundhog Day, on Purpose

*An article to go with lesson 3.4 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

In *Groundhog Day*, Bill Murray lives the same day again and again until he gets it right. A loop in a script does the same thing, minus the suffering. Rahim packed three ideas into this class, choosing a path with `case`, repeating a step with a loop, and giving a job a name with a function. Together they turn a list of commands into a small program.

## One Value, Many Paths

When one value can lead to many paths, a chain of `if` and `else` grows long and hard to read. `case` reads more easily.

```
fruit=mango
case $fruit in
    apple) echo red;;
    mango|banana) echo yellow;;
    *) echo unknown;;
esac
```

The answer is yellow. Each branch is a pattern, a closing bracket, the commands, and two semicolons. A bar means or. The star catches everything else, because it is a pattern that matches any string. And `esac`, case spelt backwards, closes the whole thing. The bash manual's form is `case word in [ [(] pattern [ | pattern ] ... ) list ;; ] ... esac`, and it adds that with `;;` "no subsequent matches are attempted after the first pattern match" (GNU Bash, bash(1)) [1].

His notes wrote each branch as `case 2)`. The word `case` appears once, at the top. Every branch below it begins with its pattern alone.

He showed the same shape in a file you already own. Ubuntu's starter `.bashrc` uses a `case` on the terminal type to decide whether your prompt gets colours.

```
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac
```

That is copied from `/etc/skel/.bashrc` on our laptop, the file every new home folder starts from.

## The Missing Semicolons

Rahim had a habit of leaving out the two semicolons after the last branch, so he could see at a glance which branch came last.

```
case 3 in 1) echo one;; 2|3|4) echo few;; *) echo many; esac
```

Bash accepts it and prints few. The standard says so in writing. POSIX gives the terminator of each branch as `;;` or `;&` and calls it "optional for the last compound-list" (IEEE and The Open Group, POSIX.1-2024, Shell Command Language) [2]. So his habit is legal. I would still type them, because the day you add a branch below, the missing pair becomes a bug.

## Doing It Again

`for` walks through a list, one item at a time. `do` opens the body and `done` closes it.

```
for f in apple orange banana; do echo "I like $f"; done
```

`while` keeps going as long as its test is true.

```
n=1; while [[ $n -le 3 ]]; do echo "while $n"; n=$((n+1)); done
```

`until` is the other side of the same coin. The manual says it "is identical to the while command, except that the test is negated" [1]. It keeps going as long as its test is false, and stops when the test turns true. His notes had that the wrong way round. In class he said it correctly.

```
n=1; until [[ $n -gt 3 ]]; do echo "until $n"; n=$((n+1)); done
```

Both print 1, 2 and 3. Pick whichever reads more like the sentence in your head. "While there is work" and "until the disk is full" are both good English.

## A Way Out

`break` leaves a loop at once. The manual says it will "exit from within a for, while, until, or select loop" [1].

```
for i in {1..10}; do [[ $i -eq 4 ]] && break; echo $i; done
```

One, two, three, and out at four. Rahim told his class that this is not C++, and our video repeats him by saying no semicolon is needed after `break`. That is true when `break` sits alone on its line. On one line with other commands, as here, the semicolon after `break` is needed, because in bash the semicolon separates commands. The manual lists it among the operators that join a list of commands, together with `&`, `&&` and `||` [1]. In C the semicolon ends a statement. In bash it separates two of them, and a newline does the same job.

## Giving a Job a Name

A function puts a few commands under one name. The manual calls it something "called like a simple command" that runs "with a new set of positional parameters" [1]. Those positional parameters are the words you give after the name, and they arrive as `$1`, `$2` and so on.

```
greet() { echo "Hello $1, from $2"; }
greet student Karachi
```

That prints "Hello student, from Karachi". `$@` holds all the words at once.

`local` keeps a variable inside the function. The manual says it gives the variable "a visible scope restricted to that function and its children" [1].

```
scope() { local inside=1; outside=2; }
scope
echo "[$inside] [$outside]"
```

`inside` is empty out here, while `outside`, made without `local`, stays behind after the function ends. In a long script, every variable a function makes for its own use should be local. Otherwise two functions that both use `i` will trample each other.

## What return Really Returns

Rahim told his class that `return` can hand back text or a number. We tested it.

```
check() { return 7; }; check; echo "status $?"
bad() { return hello; }; bad
```

The first prints "status 7". The second fails with "numeric argument required". `return` hands back a status, the same small number every command leaves behind in `$?`. The manual adds that "the return value is its least significant 8 bits", so it runs from 0 to 255, and `return 300` comes back as 44 [1].

To hand back an answer, a function prints it, and the caller catches the output with `$( )` from lesson 3.2.

```
double() { echo $(( $1 * 2 )); }
x=$(double 21)
echo "x is $x"
```

Forty-two. Use `return` for yes or no, success or failure. Use `echo` for the answer itself.

## A Loop for Investigators

Loops shine when the same check has to be done for every user. One of the quietest ways to keep access to a Linux machine is to add your own key to someone's list of trusted SSH keys. MITRE ATT&CK lists it as T1098.004, where adversaries "may modify the SSH authorized_keys file to maintain persistence on a victim host" (MITRE ATT&CK, attack.mitre.org, 2026) [3]. With a key in place, they come back without a password.

```
for h in /home/* /root; do
    for f in "$h/.ssh/authorized_keys" "$h/.ssh/authorized_keys2"; do
        [[ -f $f ]] && ls -l "$f"
    done
done
```

Two details make this loop better than the one on the slide. The SSH server reads two file names, and the sshd_config manual gives the default as ".ssh/authorized_keys .ssh/authorized_keys2" (OpenSSH, sshd_config(5)) [4]. An intruder who knows that may hide a key in the second one, which few people check. The other detail is permission. As we saw in lesson 2.10, other users' home folders are often closed to you, and `[[ -f ]]` cannot see into a folder you may not enter. Save the loop in a script and start it with sudo, so it runs as root. Then read every key you find, and ask whose it is.

## Exercises

Allow twenty-five minutes.

1. Write a `case` that answers red, yellow or unknown for a fruit.
2. Find the `case` in your own `~/.bashrc`.
3. Count from 1 to 5 with `for`, then with `while`, then with `until`.
4. Stop a loop at 4 with `break`, once on one line and once over several lines.
5. Write a function that greets the name you give it.
6. Write a function that prints a number twice as big, and catch its answer in a variable.
7. Try `return 300` in a function and read `$?`.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. `n` is 5. How many times does `until [[ $n -gt 3 ]]` run its body?
   <details><summary>Answer</summary>Not once. 5 is already greater than 3, and until stops as soon as its test is true.</details>
2. A function should hand back the word ready. What works?
   <details><summary>Answer</summary>`echo ready`, caught by the caller with `$( )`. `return` takes only a number from 0 to 255.</details>
3. Your loop found no `authorized_keys` in any home folder. Are there no extra keys?
   <details><summary>Answer</summary>Not yet proven. Check `authorized_keys2` as well, and make sure you ran as root, or the closed folders were never searched.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Choose a path, repeat a step, and give the job a name. In the next lesson we put it all in a file and run our own scripts.

## References

1. GNU Bash, "bash(1): GNU Bourne-Again SHell," sections Lists, Compound Commands, Shell Function Definitions and Shell Builtin Commands, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. IEEE and The Open Group, 2024, "Shell Command Language," section Case Conditional Construct, The Open Group Base Specifications Issue 8, IEEE Std 1003.1-2024, https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html. Accessed 28 December 2026.
3. MITRE ATT&CK, 12 May 2026, "Account Manipulation: SSH Authorized Keys, T1098.004," https://attack.mitre.org/techniques/T1098/004/. Accessed 22 December 2026.
4. OpenSSH, "sshd_config(5): OpenSSH daemon configuration file," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
