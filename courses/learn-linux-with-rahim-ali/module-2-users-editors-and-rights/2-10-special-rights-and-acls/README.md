# 2.10 Special rights and access lists

*When owner, group and everyone else are not enough*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 2](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cd
```

## Three special bits

Read, write and execute cover most cases. Three special bits cover a few important ones.

**Three special bits**

| Bit | Where you see it, what it does |
|---|---|
| setuid, 4 | s in the owner's x: the program runs as its owner. passwd runs as root |
| setgid, 2 | s in the group's x: on a folder, new files get the folder's group |
| sticky, 1 | t in others' x: on a folder, only the owner of a file may delete it. /tmp |

Look at the program that changes passwords.

```bash
ls -l /usr/bin/passwd
```

An s where the owner's x should be. This is setuid. Whoever runs passwd, it runs as its owner, root. That is how you can change your own password in slash etc slash shadow, a file only root may write. The second, setgid, puts an s in the group's place. On a folder, every new file inside gets the folder's group, which helps a team share one folder. And the third. Look at slash tmp, the folder for temporary files.

```bash
ls -ld /tmp
```

Everyone may write here, but there is a t at the end. The sticky bit. In this folder, a file may be deleted only by its owner, the folder's owner or root, so users cannot remove each other's files. In numbers, these bits form a fourth digit in front of the usual three. Four for setuid, two for setgid, one for sticky.

> **A fourth digit goes in front**  
> chmod 4755 sets setuid, chmod 2775 setgid, chmod 1777 the sticky bit. ls -l shows them as s and t.

## Rahim's virtual machine

Rahim's own history shows a problem every admin meets sooner or later. He was setting up virtual machines, and the program that runs them could not reach the ISO file in his home folder.

> **The virtual machine could not reach the ISO in his home folder**  
> The program that runs virtual machines has its own user. That user had no right to enter /home/rahim. Changing the owner or group would have opened the folder to more than needed.

That program runs as its own user. And his home folder was closed to everyone but him.

![The home folder is closed to others, the isos folder even more.](images/acl-01-modes.png)

*The home folder is closed to others, the isos folder even more.*

Here the user nobody stands in for it. Turned away.

![Another user, here nobody, is turned away.](images/acl-02-denied.png)

*Another user, here nobody, is turned away.*

He could have changed the owner, or opened the folder to everyone. Both open far more than needed. An access list adds rights for one more user, and changes nothing else. set F A C L, minus m to modify, u for user, the name, and the rights. x on the home folder to pass through it, r and x on the isos folder to look inside. get F A C L reads it back.

![x on the home folder lets nobody pass through. r and x on isos let it look inside. getfacl shows the extra line, which gives user nobody r-x.](images/acl-03-setfacl.png)

*x on the home folder lets nobody pass through. r and x on isos let it look inside. getfacl shows the extra line, which gives user nobody r-x.*

There is the extra line. User nobody, r dash x. L S -l now shows a plus after the rights. That plus means, read the access list too.

![A plus after the rights means an access list is there. And now nobody can see the ISO.](images/acl-04-plus.png)

*A plus after the rights means an access list is there. And now nobody can see the ISO.*

And nobody can see the ISO. One correction to his notes. They say u colon qemu, which is the name on Fedora. On Ubuntu, the user that runs virtual machines is called libvirt qemu.

> **On Ubuntu, that user is libvirt-qemu**  
> His notes say qemu, the name on Fedora and similar systems. On Ubuntu it is setfacl -m u:libvirt-qemu:x on each folder on the way to the ISO.

## Setuid in the wrong place

Setuid is useful on passwd. On a copy of bash, it is a door left open.

> **A setuid copy of bash hands root to anyone who starts it with -p**  
> Intruders hide one in /tmp or /var/tmp under a dull name. The command find / -xdev -perm -4000 -type f lists every setuid file; compare it with the list from a clean machine. MITRE ATT&CK T1548.001.

Rights for one more user, without opening the door to all. Next, we look at packages, and why updates matter.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Find the s in ls -l /usr/bin/passwd and the t in ls -ld /tmp.
2. Make a folder, close it with chmod 700, and try to list it as nobody with sudo -u nobody.
3. Open it for nobody alone with setfacl -m, and read it back with getfacl.
4. Remove the entry with setfacl -x.

## Check yourself

1. Why can you change your own password, when /etc/shadow belongs to root?

   - shadow is readable by everyone
   - passwd has the setuid bit and runs as root
   - your password is in /etc/passwd
   - the sticky bit on /etc

   <details><summary>Answer</summary>passwd has the setuid bit and runs as root. The s in -rwsr-xr-x.</details>

2. Everyone may write into /tmp. What stops them deleting your files there?

   - nothing
   - the setuid bit
   - the sticky bit, the t
   - an access list

   <details><summary>Answer</summary>the sticky bit, the t. On a folder with t, only the file's owner, the folder's owner and root may delete it.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- man chmod: setuid, setgid, sticky
- man setfacl, man getfacl
- libvirt-daemon-system install script: user libvirt-qemu
- Rahim Ali, command history and outline 6.2.2

---

Previous: [2.9 Redirection: output into files](../../module-2-users-editors-and-rights/2-09-redirection/) · Next: [3.1 Packages and why updates matter](../../module-3-software-and-scripts/3-01-packages-and-updates/)
