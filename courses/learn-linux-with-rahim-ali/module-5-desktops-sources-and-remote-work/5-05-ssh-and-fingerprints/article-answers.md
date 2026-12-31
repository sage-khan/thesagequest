# 5.5 SSH and fingerprints, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 2 (on the laptop's own key) and 5 on an Ubuntu 24.04 laptop. The rest need the second machine and describe what you should see.

1. `sudo apt install openssh-server`, then `systemctl is-active ssh` says active. On Ubuntu the service may start on the first connection through `ssh.socket`.
2. `ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` printed `256 SHA256:` followed by 43 characters, the host name and `(ED25519)`. Write it down or photograph the console.
3. The first `ssh student@<address>` shows "The authenticity of host ... can't be established" and the ED25519 fingerprint. Type yes only if it matches the one from the console, character by character.
4. `cat ~/.ssh/known_hosts` shows one line per host, often with the name hashed, so it starts with `|1|`. `ssh-keygen -F <address>` finds it. On the server, `journalctl -u ssh --since today | grep Accepted` shows the login with the method (`password` or `publickey`), your user and your address.
5. ```
   echo "Rahim teaches Linux" > f.txt; sha256sum f.txt
   echo "Rahim teaches Linuz" > f.txt; sha256sum f.txt
   ```

   Ours began `7e105129` and then `e8770c4c`. One letter changed the whole fingerprint, which is why the host key fingerprint can be trusted when it matches.
6. `sudo sshd -T | grep -i passwordauthentication` prints `passwordauthentication yes` on a fresh install. Files in `/etc/ssh/sshd_config.d/` can change it, and `-T` shows the value that wins.
