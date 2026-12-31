# 7.8 Keeping your scripts in git, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran these on an Ubuntu 24.04 laptop, in a practice folder with a made-up secret.

1. `git init`, then `git config user.name "Student"` and `git config user.email "student@example.org"` set them for this folder. With `--global` they would count for every folder.
2. After `git add` and `git commit -m "first script"`, a change to one file shows in `git diff` with `+` before the new line. `git commit -am "say bye"` and `git log --oneline` lists both commits, newest first.
3. ```
   echo "TOKEN=fake-123" > secret.env
   git add secret.env && git commit -m "oops"
   git rm secret.env && git commit -m "remove secret"
   git log -S fake-123 --oneline
   git show <hash of oops>:secret.env
   ```

   `git log -S` named both commits, the one that added the text and the one that removed it, and `git show` printed `TOKEN=fake-123` again. Deleting a file does not remove it from history; a real secret that reached a commit must be changed at its source.
4. `GIT_AUTHOR_DATE="2025-06-01T10:00:00" GIT_COMMITTER_DATE="2025-06-01T10:00:00" git commit -am "back in time"`, and `git log -1` showed "Sun Jun 1 10:00:00 2025" as both dates, although it was made in December 2026. The order of commits stays honest, the new one sits on top, while its dates are whatever the maker typed, so a date in git is a claim, not proof.
