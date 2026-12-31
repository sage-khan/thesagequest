# All for One

*An article to go with lesson 2.7 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Imagine ten thousand users who all need to write into one folder. Giving each of them the right, one by one, is madness, and taking it away again when someone leaves is worse. Rahim opened this class with that picture, and with the answer the Three Musketeers would have liked. You give the right once, to a group, and people join the group. All for one.

## Ten Thousand Users, One Rule

A group is a name with a list of members. Rights go to the group. Add a person, and they get its rights at once; take them out, and the rights go with them. Nobody touches the folder itself.

Groups live in a file much like the file of users, `/etc/group`.

## The Group File

Making a group changes the system, so it needs sudo. Rahim's class made one called cybersecurity, and we keep the name.

```
sudo groupadd cybersecurity
tail -n 1 /etc/group
```

A new group goes to the end of the file, and `tail -n 1` shows only the last line. Its manual gives the format of every line as `group_name:password:GID:user_list`, the last field being "a list of the usernames that are members of this group, separated by commas" (Linux man-pages, group(5)) [1].

| Field | Example |
|---|---|
| group name | cybersecurity |
| password | x, the real one sits in /etc/gshadow |
| group id | 1001 |
| members | empty for now |

Group passwords are rare, but the design copies the file of users. The hash moved out to `/etc/gshadow`, whose manual says it "contains the shadowed information for group accounts" and "must not be readable by regular users if password security is to be maintained" (shadow-utils, gshadow(5)) [2]. His notes had the group passwords in `/etc/shadow`. They belong in its twin.

## Append, Always

Now a user to put in it. We call ours trainee.

```
sudo useradd trainee
sudo usermod -aG cybersecurity trainee
grep cybersecurity /etc/group
id trainee
```

If you look at the last line of `/etc/group` again, you get a surprise. It is no longer cybersecurity. `useradd` made a second group, called trainee, because Ubuntu turns on a setting in `/etc/login.defs` under which "useradd will create by default a group with the name of the user" (shadow-utils, login.defs(5)) [3]. So we find our line by name with `grep`, and trainee is in the last field. `id` shows the same from the side of the user.

Do not drop the `a`. The `usermod` manual is blunt about `-G` on its own. "If the user is currently a member of a group which is not listed, the user will be removed from the group." Only `-a` changes that, and it "appends the user to the current supplementary group list" (shadow-utils, usermod(8)) [4].

| You type | trainee ends up in |
|---|---|
| `usermod -aG cybersecurity trainee` | every old group, plus cybersecurity |
| `usermod -G cybersecurity trainee` | cybersecurity only |

The second line is how an administrator throws themselves out of the sudo group on a quiet Friday afternoon. The `-a` is not optional.

## Who Owns This?

Every file and folder has an owner and a group. `ls -l` shows both.

```
ls -ld Videos
```

| Part | Here |
|---|---|
| `drwxr-xr-x` | d for directory, then the rights of owner, group and others |
| student | the owner |
| student | the group |
| 4096 | the size in bytes |
| date and name | last change, and the name |

The 4096 is one block. On our machine, whose disk uses the ext4 file system, a folder starts at one block of 4096 bytes and grows when it holds many names. The size of a folder is the size of its list of names, never of the files inside it.

## Hand It Over

`chown`, change owner, takes a user, a colon, a group, and the file. Its manual says it "changes the user and/or group ownership of each given file" (GNU coreutils, chown(1)) [5]. Giving away files is root's business, so it needs sudo.

```
sudo chown trainee:cybersecurity Videos
ls -ld Videos
ls -l Videos
```

The folder now belongs to trainee and the group. Look inside, however, and the clips folder still belongs to student. `chown` touches only the names you give it.

`-R` goes through everything inside, since it will "operate on files and directories recursively" [5]. His notes added `*.*` for good measure. It is not needed, and as lesson 2.3 showed, it would miss names without a dot anyway.

```
sudo chown -R trainee:cybersecurity Videos
```

Rahim said his developers met this problem all the time. Files move to another server, from an archive or a copy, and arrive with an owner that means someone else there, or nobody at all. The web server then answers with permission denied. Setting the owner with `chown` is a normal step of every deployment, and the first thing to check when a site that worked yesterday suddenly cannot read its own files.

## The Group That Matters Most

One group deserves a regular look. In lesson 2.1 we saw that our account may use sudo only because it is in the group sudo. Whoever is in that group can become root.

```
getent group sudo
```

`getent` asks the system's name service, which can draw on more than one file. Its manual describes it as a tool to "get entries from Name Service Switch libraries" (Linux man-pages, getent(1)) [6]. On a machine that also takes its users from a central directory, it shows those members as well, which a `grep` in `/etc/group` would miss.

After a break-in, a name nobody expects in that list is one of the first things to find. An intruder who adds an account to sudo has built a way back that survives a reboot and a new root password. Compare the list with the people who should be there, and ask about every difference.

## Exercises

Allow twenty minutes.

1. Make a group with `groupadd` and find it with `tail -n 1 /etc/group`.
2. Make a user, add them with `usermod -aG`, and check with `id`.
3. Make a folder with a file in it and look at both with `ls -l`.
4. Give the folder to the new user and group with `chown`, look inside, then repeat with `chown -R`.
5. Run `getent group sudo` and check that you know every name in it.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. trainee is in the sudo group. You run `sudo usermod -G cybersecurity trainee`. What happens?
   <details><summary>Answer</summary>trainee is now in cybersecurity only and has lost sudo. Without `-a`, `-G` replaces the list.</details>
2. After `chown trainee:cybersecurity Videos`, who owns the files inside Videos?
   <details><summary>Answer</summary>The same owner as before. `chown` changes only what you name, and `-R` goes inside.</details>
3. Where is a group password kept, if a group has one?
   <details><summary>Answer</summary>In `/etc/gshadow`, which regular users cannot read.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rights to groups, people into groups. In the next lesson we read and change the rights themselves, in letters and in numbers.

## References

1. Linux man-pages project, "group(5): user group file," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
2. shadow-utils, "gshadow(5): shadowed group file," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
3. shadow-utils, "login.defs(5): shadow password suite configuration," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
4. shadow-utils, "usermod(8): modify a user account," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
5. GNU coreutils, "chown(1): change file owner and group," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
6. Linux man-pages project, "getent(1): get entries from Name Service Switch libraries," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man1/getent.1.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
