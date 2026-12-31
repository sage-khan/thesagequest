# With Great Power

*An article to go with lesson 2.10 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Read, write and execute cover most of what happens on a Linux machine. A few important cases fall outside them. How can an ordinary user change a password stored in a file only root may write? How do two hundred people share `/tmp` without deleting each other's files? And how do you let one program into your home folder without opening it to everyone else? Rahim never filmed this part in class. We built it from his own command history and his notes on virtual machines, and Uncle Ben's line from Spider-Man fits it well. With great power comes great responsibility, and these bits hand out power.

## Three Special Bits

| Bit | Where you see it, and what it does |
|---|---|
| setuid, 4 | s in the owner's x; the program runs as its owner |
| setgid, 2 | s in the group's x; on a folder, new files get the folder's group |
| sticky, 1 | t in others' x; on a folder, a file may be deleted only by its owner, the folder's owner or root |

## Why passwd Runs as Root

```
ls -l /usr/bin/passwd
```

On our lab machine the answer began `-rwsr-xr-x`, owned by root. The s sits where the owner's x should be. That is setuid. The `execve` manual describes what it does when a program starts. "If the set-user-ID bit is set on the program file referred to by pathname, then the effective user ID of the calling process is changed to that of the owner of the program file" (Linux man-pages, execve(2)) [1].

So whoever runs `passwd`, it works with root's powers, and that is how you can change your own password in `/etc/shadow`. The program itself makes sure you change only your own line. All the trust sits in that one program, which is why setuid files are few and are watched closely.

## The Shared Folder

The second bit, setgid, puts an s in the group's place. On a program it works like setuid, with the group. On a folder it does something more useful for a team. The inode manual says that "files created there inherit their group ID from the directory, not from the effective group ID of the creating process" (Linux man-pages, inode(7)) [2]. Make a folder for the cybersecurity group from lesson 2.7, set the bit, and every file anyone puts in it belongs to that group.

## Sticky Fingers Not Allowed

```
ls -ld /tmp
```

`drwxrwxrwt`. Everyone may write here, but there is a t at the end. That is the sticky bit, which the `chmod` manual calls the restricted deletion flag, "commonly found on world-writable directories like /tmp" (GNU coreutils, chmod(1)) [3]. In such a folder, according to the inode manual, a file "can be renamed or deleted only by the owner of the file, by the owner of the directory, and by a privileged process" [2]. Users can share the folder without being able to remove each other's files.

The letters change case as a warning. The GNU manual explains that a small s or t means the bit and the x beneath it are both set, while a capital S or T means the bit is set and the x is not (GNU coreutils, ls, What information is listed) [4]. A capital letter is almost always a mistake.

## A Fourth Digit

In numbers, these bits form a fourth digit in front of the usual three. The `chmod` manual says "the first digit selects the set user ID (4) and set group ID (2) and restricted deletion or sticky (1) attributes" [3].

| You type | You get |
|---|---|
| `chmod 4755 file` | setuid, `-rwsr-xr-x` |
| `chmod 2775 folder` | setgid, `drwxrwsr-x` |
| `chmod 1777 folder` | sticky, `drwxrwxrwt` |

## The Machine That Could Not See

Rahim's history shows a problem every administrator meets sooner or later. He was setting up virtual machines with KVM, and the program that runs them could not reach the ISO file in his home folder.

The libvirt project, which manages those machines, warns about exactly this in its own guide. The program that runs a virtual machine works as its own user, and "the parent directory permissions may still deny access". It adds that when disk images sit in a user's home folder, "the default permissions on $HOME are typically too restrictive to allow access" (libvirt project, libvirt.org) [5]. On our lab machine the home folder was `drwxr-x---`, closed to everyone outside its owner and group.

We used the user nobody to stand in for that program.

```
sudo -u nobody ls /home/student/isos
```

Permission denied. He could have changed the owner of the folder, or opened it to everyone. The libvirt guide calls the second "the simplest option", running `chmod o+x` on the folder and every folder above it [5]. Both open far more than needed. An access list adds rights for one more user and changes nothing else.

## One More Name on the List

```
setfacl -m u:nobody:x ~
setfacl -m u:nobody:rx ~/isos
getfacl ~/isos
```

`-m` means modify, and its manual says such entries "must include permissions" (Andreas Gruenbacher, setfacl(1)) [6]. Then u for user, the name, and the rights. x on the home folder lets nobody pass through it without listing it. r and x on the isos folder let it look inside. `getfacl` reads it back, and its manual says it shows "the file name, owner, the group, and the Access Control List" (Andreas Gruenbacher, getfacl(1)) [7]. On our machine the answer held the extra line `user:nobody:r-x`, and a line `mask::r-x` with it. The setfacl manual explains that "whenever an ACL contains named user entries or named group objects, it must also contain an effective rights mask" [6], a ceiling on what the named entries may get.

`ls -l` now shows a plus after the rights. The GNU manual says that a file with an alternate access method such as an access list "is marked with a '+' character" [4]. That plus means read the access list too. Our stand-in user could now see the ISO, and `setfacl -x u:nobody ~/isos` takes the entry away again [6]. On our laptop the plus stayed even then, because a `mask::` line was left in the list, and `setfacl -b ~/isos` removed the whole list and the plus with it.

## Who Is qemu?

His notes say `u:qemu`. The libvirt guide tells the people who package it that "it is strongly recommended that vendors build with both of these arguments set to 'qemu'" [5], so that is the name on many systems. Ubuntu chose another. The install script of its `libvirt-daemon-system` package creates a user called `libvirt-qemu` (Ubuntu, libvirt-daemon-system 10.0.0) [8]. On Ubuntu, then, the line is `setfacl -m u:libvirt-qemu:x` on each folder on the way to the ISO. Run `getent passwd libvirt-qemu` first to see that the user exists.

## A Door Left Open

Setuid is useful on `passwd`. On a copy of a shell, it is a door left open. MITRE ATT&CK lists the abuse as T1548.001, noting that "when the setuid or setgid bits are set for an application binary, the application will run with the privileges of the owning user or group respectively" (MITRE ATT&CK, attack.mitre.org, 2026) [9]. An intruder who once had root can leave a root-owned setuid copy of a shell under a dull name in `/tmp`, and come back as an ordinary user.

Two details make the hunt more precise. Bash protects itself a little. Its manual says that when it starts with an effective user id different from the real one and without `-p`, "the effective user id is set to the real user id" (GNU Bash, bash(1)) [10]. A setuid copy of bash gives root only to someone who adds `-p`, and that is one letter. Scripts are safer still, since "Linux (like most other modern UNIX systems) ignores the set-user-ID and set-group-ID bits on scripts" [1]. So the dangerous setuid files are compiled programs, and one command lists them all.

```
sudo find / -xdev -perm -4000 -type f
```

On the laptop I am writing this on, the list had seventeen entries, among them `passwd`, `sudo`, `su` and `mount`. Save such a list on day one. After an incident, compare the new list with the old, and any new name is a question for the investigator.

## Exercises

Allow twenty minutes.

1. Find the s in `ls -l /usr/bin/passwd` and the t in `ls -ld /tmp`.
2. Make a folder, close it with `chmod 700`, and try to list it as nobody with `sudo -u nobody ls`.
3. Open it for nobody alone with `setfacl -m u:nobody:rx`, and read it back with `getfacl`.
4. Look for the plus in `ls -ld`, then remove the entry with `setfacl -x u:nobody`.
5. Run the `find` line above and save its list in your notes.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why can you change your own password, when `/etc/shadow` belongs to root?
   <details><summary>Answer</summary>`passwd` has the setuid bit, so it runs with root's powers. That is the s in `-rwsr-xr-x`.</details>
2. Everyone may write into `/tmp`. What stops them deleting your files there?
   <details><summary>Answer</summary>The sticky bit, the t. Only the owner of a file, the owner of the folder or root may delete it.</details>
3. A program must read one ISO in your home folder. Why use `setfacl` instead of `chmod o+x`?
   <details><summary>Answer</summary>`chmod o+x` opens the folder to every account. An access list adds one user and leaves everyone else out.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rights for one more user, without opening the door to all. That closes Part 2. Next we look at packages, and at why updates matter.

## References

1. Linux man-pages project, "execve(2): execute program," Linux manual page, as installed with Ubuntu. Accessed 28 December 2026.
2. Linux man-pages project, "inode(7): file inode information," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/resolute/man7/inode.7.html. Accessed 22 December 2026.
3. GNU coreutils, "chmod(1): change file mode bits," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
4. GNU coreutils, "What information is listed," GNU Coreutils manual (info coreutils), as installed with Ubuntu. Accessed 28 December 2026.
5. libvirt project, "QEMU/KVM/HVF hypervisor driver," libvirt documentation, https://libvirt.org/drvqemu.html. Accessed 28 December 2026.
6. Gruenbacher, A., "setfacl(1): set file access control lists," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
7. Gruenbacher, A., "getfacl(1): get file access control lists," Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.
8. Ubuntu, "libvirt-daemon-system 10.0.0-2ubuntu8, postinst script," Ubuntu 24.04 package, read with dpkg-deb. Accessed 21 December 2026.
9. MITRE ATT&CK, 3 November 2026, "Abuse Elevation Control Mechanism: Setuid and Setgid, T1548.001," https://attack.mitre.org/techniques/T1548/001/. Accessed 22 December 2026.
10. GNU Bash, "bash(1): GNU Bourne-Again SHell," section Invocation, Linux manual page, as installed with Ubuntu. Accessed 21 December 2026.

*Dedicated to my late mentor Rahim Ali.*
