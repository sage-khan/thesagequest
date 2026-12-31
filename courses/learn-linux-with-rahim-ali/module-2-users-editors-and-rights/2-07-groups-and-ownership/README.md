# 2.7 Groups and ownership

*Give rights to a group once, instead of to ten thousand users one by one*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
sudo userdel trainee 2>/dev/null; sudo groupdel cybersecurity 2>/dev/null; cd; rm -rf Videos; mkdir -p Videos/clips; touch Videos/clips/class1.mp4
```

## Why groups

Imagine ten thousand users who all need to write into one folder. Giving each of them the right, one by one, is madness. Instead you give the right to a group, and put people into the group.

> **Rights go to a group. People join the group**  
> Ten thousand users, one rule. Add a person to the group, and they get its rights; take them out, and they lose them.

Groups live in a file much like the file of users, slash etc slash group.

## Making a group

Rahim's class made a group called cybersecurity. Making a group changes the system, so it needs sudo.

```bash
sudo groupadd cybersecurity
```

A new group goes to the end of the file. tail minus n one shows only the last line.

```bash
tail -n 1 /etc/group
```

Four fields, separated by colons. The name, an x, the group id, and the members. Nobody yet.

**One line of the group file**

| Field | Example |
|---|---|
| group name | cybersecurity |
| password | x, the real one sits in /etc/gshadow |
| group id | 1001 |
| members | trainee, more names separated by commas |

The x stands for a group password. If a group has one, it is kept in slash etc slash G shadow, the same idea as the shadow file of users.

## Adding a member

Now we make one more user with useradd. Then we put it into the group with user mod, -a, capital G, the group, then the user. Last, we look at the line of our group in the group file once more, to see what changed.

```bash
sudo useradd trainee
sudo usermod -aG cybersecurity trainee
grep cybersecurity /etc/group
```

The command useradd made a group called trainee as well, so the last line is no longer ours. The grep command finds the line by name, and trainee is in the last field. The command id shows the same from the side of the user.

```bash
id trainee
```

Do not drop the a. It means append. Without it, user mod takes the user out of every group you did not list, and that can include sudo.

> **usermod -aG adds. usermod -G alone replaces**  
> Without -a, the user is taken out of every group you did not list. Including sudo.

## Who owns a file

Every file and folder has an owner and a group. L S -l shows both.

```bash
ls -ld Videos
```

The rights first, then the owner, student, then the group, also student, then the size, the date and the name.

**Reading a long listing**

| Part | Here |
|---|---|
| drwxr-xr-x | d for directory, then the rights of owner, group and others |
| student | the owner |
| student | the group |
| 4096 | the size in bytes. A folder starts at one block, 4 KB |
| date and name | last change, and the name |

On this disk a folder starts at four thousand ninety six bytes, one block. It can grow when it holds many names.

## Changing the owner

To give the folder to trainee and the cybersecurity group, use chown, change owner. User, a colon, group, then the folder.

```bash
sudo chown trainee:cybersecurity Videos
ls -ld Videos
```

The folder now belongs to trainee and the group. But look inside.

```bash
ls -l Videos
```

The clips folder still belongs to student, since chown touches only the names you give it. Minus capital R goes through everything inside. No stars needed.

```bash
sudo chown -R trainee:cybersecurity Videos
ls -l Videos
```

Now all of it belongs to trainee. Rahim said his developers met this problem all the time. Files moved to another server arrive with owners that mean nothing there, and the web server answers with permission denied. Fixing the owner is part of every deployment.

> **Wrong owner, permission denied**  
> Files copied from one server to another keep numbers that mean other users there. Fixing ownership with chown is a normal step of every deployment.

## The group that matters most

One group deserves a regular look, because adding a name to it hands over the whole machine.

> **Whoever is in the sudo group can become root**  
> getent group sudo lists them. After a break-in, a name nobody expects in that list is one of the first things to find.

Rights to groups, people into groups. In the next lesson we read and change the rights themselves.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Make a group with groupadd and find it with tail -n 1 /etc/group.
2. Make a user and add them with usermod -aG. Check with id.
3. Make a folder with a file in it and look at both with ls -l.
4. Give the folder to the new user and group with chown, then with chown -R.

## Check yourself

1. trainee is in the sudo group. You run this. What happens?

   ```
   sudo usermod -G cybersecurity trainee
   ```

   - trainee is now in both groups
   - trainee is in cybersecurity only, and lost sudo
   - nothing, -a is assumed
   - an error

   <details><summary>Answer</summary>trainee is in cybersecurity only, and lost sudo. Without -a, -G replaces the list. Always -aG.</details>

2. After this, who owns the files inside Videos?

   ```
   chown trainee:cybersecurity Videos
   ```

   - trainee
   - the same owner as before
   - root
   - nobody

   <details><summary>Answer</summary>the same owner as before. chown changes only what you name. -R goes inside.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man 5 group, man 5 gshadow
- man usermod: -G and -a
- man chown: -R

---

Previous: [2.6 The shell and its environment](../../module-2-users-editors-and-rights/2-06-shell-and-environment/) · Next: [2.8 Permissions in letters and numbers](../../module-2-users-editors-and-rights/2-08-permissions/)
