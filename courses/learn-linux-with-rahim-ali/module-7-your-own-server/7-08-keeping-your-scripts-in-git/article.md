# History Remembers

*An article to go with lesson 7.8 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

In Rahim's class git appeared once, as the way source code arrives. "Use git to clone the source code from whatever URL you have, GitHub, GitLab or your organization's own Git server," he told them, and his steps notes hold a single line, `git clone <github link>`. By this point of the course we have written dozens of scripts of our own, the backup script of Part 3 among them. This lesson keeps them in git on our lab machine, Ubuntu 26.04.1, and then looks at git the way an investigator would. A repository remembers more than its owner expects, and some of what it says is only a claim.

## The First Commits

```
mkdir -p ~/scripts; cd ~/scripts
git init
git status --short
```

git answered "Initialized empty Git repository in /home/student/scripts/.git/", and the status line `?? backup.sh` said the script was there but not yet tracked. Before the first commit, tell git who you are.

```
git config --global user.name "Lab Student"
git config --global user.email "student@example.org"
```

Do it once per machine. Pro Git explains why it matters, since "every Git commit uses this information, and it's immutably baked into the commits you start creating" (Chacon and Straub, First-Time Git Setup) [1]. The name and the address travel with every commit you share, so use the ones you are happy for others to read.

```
git add backup.sh
git commit -m 'Add backup script'
```

add chooses what goes into the next commit and commit saves it with a message (Chacon and Straub, Recording Changes to the Repository) [2]. Ours became 24a2f05 on the branch main. Then we changed the script so that it kept dated archives, and asked git what had changed.

```
git diff
git commit -am 'Keep dated archives'
git log --format='%h %an %ad %s' --date=iso
```

The diff showed one line out, `cp -a ~/notes /tmp/notes-backup`, and one line in, a `tar czf` with today's date in the file name. The log then told the story in two lines, who, when and why, 07:42 for the first commit and 07:44 for the second. That is the everyday cycle:

1. change a file;
2. `git diff` to see what changed;
3. `git add` the files you mean;
4. `git commit -m` with a reason;
5. `git log` to read the story later.

## A Deleted File Is Still There

Now a mistake on purpose. We committed a settings file, api.env, holding a made-up token, demo-123. Then we deleted it in a second commit, as people do when they notice. The folder looked clean, with only backup.sh in it. The log held four commits, among them "Add API settings" and "Remove settings file."

```
git log -S demo-123 --oneline
git show HEAD~1:api.env
```

One search found both commits, and git show printed `TOKEN=demo-123` from the older one. git-log's manual describes `-S` as a search for "differences that change the number of occurrences of the specified <string> (i.e. addition/deletion) in a file" (git, git-log(1)) [3]. Every commit that ever added or removed the secret is one command away.

Attackers know this. MITRE ATT&CK T1552.001 describes adversaries who "search local file systems and remote file shares for files containing insecurely stored credentials," including "source code/binary files containing embedded passwords" (MITRE ATT&CK, T1552.001 Credentials In Files) [4]. Pro Git does show how to scrub a file from the whole history, and it now recommends git-filter-repo for the job (Chacon and Straub, Rewriting History) [5]. Once the repository has been pushed or cloned, though, copies you cannot reach still hold the old commits. If a password was ever committed, change the password.

## A Date Is a Claim

The same goes for the dates in a log. We made a commit today and told git it was made in 2020.

```
echo '# tidy' >> backup.sh
GIT_COMMITTER_DATE='2020-01-01 09:00' git commit -q -am 'Tidy' --date='2020-01-01 09:00'
git log -1 --format='%h %ad | committed %cd' --date=iso
```

git printed `2020-01-01 09:00:00 +0500` for both the author date and the commit date. git-commit's manual offers `--date` to "override the author date used in the commit," and the environment variables GIT_AUTHOR_DATE and GIT_COMMITTER_DATE for the rest (git, git-commit(1)) [6]. The name works the same way, being whatever user.name said. So a git date is a claim, and proof has to come from somewhere else. When it matters who made a commit, ask for signed commits. Pro Git's chapter on signing opens with a fair warning, "Git is cryptographically secure, but it's not foolproof" (Chacon and Straub, Signing Your Work) [7]. Where you can, compare with records the committer does not control, such as the push log of the server or the timestamps of a pipeline that built the commit.

## Keep It Out From the Start

Better than finding a secret in history is never committing it.

```
echo '*.env' > .gitignore
echo 'TOKEN=demo-123' > api.env
git status --short
git check-ignore -v api.env
```

The status showed only the new .gitignore, and check-ignore named the rule that matched, `.gitignore:1:*.env api.env`. The gitignore manual sets one limit worth knowing. It "specifies intentionally untracked files that Git should ignore. Files already tracked by Git are not affected" (git, gitignore(5)) [8]. A rule added after the file was committed hides nothing.

When we were done, we removed the repository, ~/.gitconfig and git itself, and locked sudo.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Put the scripts from Part 3 in a folder, run git init, and set user.name and user.email.
2. Commit them, change one, and read git diff and git log.
3. Commit a made-up secret, delete it in a new commit, and find it again with git log -S.
4. Make a commit with a date from last year, and read what git log says.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. You deleted a file with a password in a new commit. Is it gone?
   <details><summary>Answer</summary>Only from the folder. The older commits still hold it, so change the password.</details>
2. What does a commit's date prove?
   <details><summary>Answer</summary>Nothing on its own. The committer can set both dates and the name by hand.</details>
3. You add *.env to .gitignore after api.env was committed. Is the file now hidden?
   <details><summary>Answer</summary>No. .gitignore affects only untracked files. Remove it from the index with git rm --cached, and change the secret.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. He used git to fetch other people's code, and the same tool keeps our own. Commit small, say why, keep secrets out, and read history as evidence with care. That ends Part 7. In the next lesson Part 8 opens with containers, Docker and Kubernetes.

## References

1. Chacon and Straub 2014, "First-Time Git Setup," Pro Git, 2nd edition, https://git-scm.com/book/en/v2/Getting-Started-First-Time-Git-Setup. Accessed 22 December 2026.
2. Chacon and Straub 2014, "Recording Changes to the Repository," Pro Git, 2nd edition, https://git-scm.com/book/en/v2/Git-Basics-Recording-Changes-to-the-Repository. Accessed 22 December 2026.
3. git project, "git-log(1): Show commit logs," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/git-log.1.html. Accessed 22 December 2026.
4. MITRE ATT&CK, "Unsecured Credentials: Credentials In Files, Sub-technique T1552.001," https://attack.mitre.org/techniques/T1552/001/. Accessed 22 December 2026.
5. Chacon and Straub 2014, "Rewriting History," Pro Git, 2nd edition, https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History. Accessed 22 December 2026.
6. git project, "git-commit(1): Record changes to the repository," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/git-commit.1.html. Accessed 22 December 2026.
7. Chacon and Straub 2014, "Signing Your Work," Pro Git, 2nd edition, https://git-scm.com/book/en/v2/Git-Tools-Signing-Your-Work. Accessed 22 December 2026.
8. git project, "gitignore(5): Specifies intentionally untracked files to ignore," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man5/gitignore.5.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
