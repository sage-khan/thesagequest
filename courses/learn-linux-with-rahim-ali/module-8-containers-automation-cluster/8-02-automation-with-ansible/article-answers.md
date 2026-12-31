# 8.2 Automation with Ansible, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps need two machines, so we did not run them on our laptop. They describe what you should see.

1. `sudo apt install ansible-core`, then `ssh-keygen` and `ssh-copy-id student@<second machine>`. `ssh student@<second machine>` must work without a password before Ansible can use it.
2. In `~/lab/inventory`:

   ```
   [web]
   192.0.2.30 ansible_user=student
   ```

   with the second machine's address. `ansible -i inventory web -m ping` answers `"ping": "pong"` and SUCCESS.
3. A playbook with one task per package, `ansible.builtin.apt` with `name: apache2` and `name: mariadb-server`, `state: present` and `update_cache: true`, plus `become: true` so the tasks run with sudo. Run it with `ansible-playbook -i inventory site.yml -K`. The first recap shows `changed=2` or more, the second `changed=0`, because each task checks first and acts only when the state differs.
4. `ansible -i inventory web -b -m fetch -a 'src=/etc/passwd dest=evidence/'` copies the file into `evidence/<host>/etc/passwd` and prints its checksum, a SHA-1. On the second machine, `sha1sum /etc/passwd` gives the same value.
