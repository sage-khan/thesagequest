# 5.6 SSH keys and good passwords, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps make keys and change a second account, so we did not run them on our laptop. They describe what you should see.

1. `ssh-keygen` makes an Ed25519 key by default, `~/.ssh/id_ed25519` and `id_ed25519.pub`, and asks twice for the passphrase. For an existing key without one, `ssh-keygen -p -f ~/.ssh/id_ed25519` adds it.
2. `ssh-add ~/.ssh/id_ed25519` asks for the passphrase once, and `ssh-add -l` prints `256 SHA256:...` and the comment with `(ED25519)`. On the Ubuntu desktop an agent is already running.
3. `ssh-copy-id trainee@<address>` asks for that account's password one last time and adds the public key to its `~/.ssh/authorized_keys`.
4. `ssh trainee@<address>` logs in without a password. If it still asks, check that `~/.ssh` on the server is mode 700 and `authorized_keys` 600 and owned by that user, since sshd ignores keys in files others could change.
5. `sudo apt install pwgen`, then `pwgen -sy 30 3` prints three lines of 30 characters with symbols, different every time. `-s` makes them fully random.
6. In KeePassXC, a new database, then a new entry, with the password pasted in. Keep the database file on a second disk too, and the master password nowhere but in your head.
