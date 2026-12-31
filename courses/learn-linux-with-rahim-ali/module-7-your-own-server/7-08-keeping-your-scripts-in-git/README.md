# 7.8 Keeping your scripts in git

*Every change saved, explained and easy to undo*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 7](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## From clone to your own work

By now you have written many scripts. Here is how to keep them safe. In class, git appeared only once.

> **In class, source arrived by git clone, from GitHub, GitLab or the company's own server**  
> The same tool keeps your own work. Each saved state is a commit, with who, when and why.

## The first commits

Start with a folder of scripts.

![git init starts a repository; the script is not tracked yet.](images/git-01-init.png)

*git init starts a repository; the script is not tracked yet.*

Before the first commit, tell git who you are.

> **Tell git who you are once, with git config --global user.name and user.email**  
> Every commit carries that name and address.

After that, save the script's first version.

![add chooses what to save, commit saves it with a message.](images/git-02-commit.png)

*add chooses what to save, commit saves it with a message.*

Now change the script, and ask git what changed.

![diff shows the change, line by line.](images/git-03-diff.png)

*diff shows the change, line by line.*

Commit again, and the log tells the story.

![log lists every commit with who, when and why.](images/git-04-log.png)

*log lists every commit with who, when and why.*

That is the whole everyday cycle.

**The everyday cycle**

1. Change a file.
2. git diff to see what changed.
3. git add the files you mean.
4. git commit -m with a reason.
5. git log to read the story later.

## History remembers

Now a mistake. A settings file with a token was committed, then deleted.

![The settings file is gone from the folder. But its commits are still there.](images/git-05-gone.png)

*The settings file is gone from the folder. But its commits are still there.*

Look at the log. One search brings it back.

![git log -S finds the token, and git show prints it.](images/git-06-found.png)

*git log -S finds the token, and git show prints it.*

That is worth remembering.

> **Deleting a file does not remove it from the history**  
> If a password was ever committed, change the password. Attackers search repositories for exactly this, MITRE ATT&CK T1552.001.

And the same goes for the dates in a log.

![Made today, and both its dates say 2020.](images/git-07-date.png)

*Made today, and both its dates say 2020.*

So read them carefully.

> **A git date is a claim, not proof**  
> Name and date are whatever the committer set. Signed commits, and a server's own push log, say more.

Better to keep such files out from the start.

![.gitignore keeps the settings file out.](images/git-08-ignore.png)

*.gitignore keeps the settings file out.*

In our lab, we removed it all again.

![Repository, settings and git gone, sudo locked.](images/git-09-clean.png)

*Repository, settings and git gone, sudo locked.*

Commit small, say why, and keep secrets out. That ends Part 7.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Put the scripts from Part 3 in a folder and run git init.
2. Commit them, change one, and read git diff and git log.
3. Commit a made-up secret, delete it, and find it again with git log -S.

## Check yourself

1. You deleted a file with a password in a new commit. Is it gone?

   - yes, everywhere
   - only from the folder; the history keeps it
   - only if you pushed
   - only after a reboot

   <details><summary>Answer</summary>only from the folder; the history keeps it. Old commits still hold it, so change the password.</details>

2. What does a commit's date prove?

   - when it was made
   - nothing on its own; it can be set by hand
   - when it was pushed
   - who made it

   <details><summary>Answer</summary>nothing on its own; it can be set by hand. Name and date are whatever the committer set.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- Chacon and Straub, Pro Git, 2nd edition, git-scm.com/book
- gitignore, git-commit and git-log manual pages, Ubuntu 26.04
- MITRE ATT&CK T1552.001, Credentials In Files

---

Previous: [7.7 curl, wget and REST](../../module-7-your-own-server/7-07-curl-wget-and-rest/) · Next: [8.1 Containers and Kubernetes](../../module-8-containers-automation-cluster/8-01-containers-and-kubernetes/)
