# 8.6 The final project, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

The final project has no single right answer. These notes say what a good result looks like.

1. Whichever way you build it, keep notes of every command with UTC times. If you use `setup-project.sh`, read every line first, as lesson 7.7 taught, and note what it installs and changes.
2. A backup is proven only by a restore into a fresh place, for instance the database dump loaded into a new database and the site files unpacked into another folder, followed by a check that the page loads and the rows are there. Keep the commands and their output in the notes.
3. `check-project.sh` gives PASS or FAIL per check, twelve checks worth 40 points, 28 to pass. Break one part on purpose, for example stop the database, run the check again and see that the FAIL line names that part.
4. One task per part in a playbook, run once on a fresh virtual machine. A second run should report `changed=0`, and `check-project.sh` on that machine should give the same score as the one built by hand.
