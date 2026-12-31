# Run It Twice

*An article to go with lesson 8.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Setting up one server by hand is fine. Ten servers by hand means ten chances to forget a step, and the eleventh will differ from the other ten in a way nobody wrote down. Rahim's notes on server automation chose Ansible and summed it up in a few lines. It is written in Python, agentless, works over SSH, and is free with a paid enterprise edition. Two more lines stood out, "Ansible is also a hacking tool" and "never unhash host_key_checking=false in production." His class left Ansible as a remaining task, with a playbook for Apache and MariaDB as homework. We ran it on our lab machine, Ubuntu 26.04.1, with ansible-core from Ubuntu's archive.

## Nothing on the Servers

Ansible's own introduction lists the idea first, an "agent-less architecture," and it reaches machines over "SSH with existing OS credentials" (Ansible, Introduction to Ansible) [1]. Nothing has to be installed on the servers it manages beyond SSH and the Python most Linux systems already carry. You describe the state you want in a playbook, and in the documentation's words, "Ansible ensures that the system remains in that state" [1].

One line in his notes mixed up two tools, where MAAS was called Ubuntu's version of Ansible. MAAS installs machines. Canonical describes it as "an open source platform that provides a centralized environment for managing and provisioning physical servers as if they were cloud resources" (Canonical, MAAS) [2]. MAAS gives a bare server its operating system, Ansible configures what runs on it afterwards, and the two work well together.

## Two Small Files

```
sudo apt install ansible-core
ansible --version | head -1
mkdir -p ~/lab; cd ~/lab
```

The lab reported `ansible [core 2.20.1]`. Two files describe the work. The inventory says which machines and how to reach them. Our lab has one machine, so it lists localhost with a local connection, the same form the inventory guide shows (Ansible, How to build your inventory) [3]. Over SSH the same commands reach as many machines as the file names.

```
[web]
localhost ansible_connection=local
```

The playbook says what each machine should look like.

```
- hosts: web
  tasks:
    - name: tree is installed
      ansible.builtin.apt:
        name: tree
        state: present
    - name: users see who manages this machine
      ansible.builtin.copy:
        dest: /etc/motd
        content: Managed by Ansible
```

Before changing anything, check that every host answers.

```
ansible -i inventory web -m ping
ansible -i inventory web -m command -a 'uptime -p'
```

The host answered `"ping": "pong"`. A warning came with it, that Ansible had found the Python interpreter at /usr/bin/python3.14 by itself and a future install might change which one it finds. That is harmless here, and setting ansible_python_interpreter in the inventory silences it. The second line ran one command on every host in the group at once, and ours said up 16 hours, 7 minutes.

## The Second Run

```
sudo ansible-playbook -i inventory site.yml
sudo ansible-playbook -i inventory site.yml
```

The first run ended with `ok=3 changed=2`. tree was installed and the message of the day was written. The second run ended with `ok=3 changed=0`. Nothing was left to change, because each task checks first and acts only where the machine differs from the playbook. The introduction says it plainly. "When the system is in the state your playbook describes, Ansible does not change anything, even if the playbook runs multiple times" [1]. That is what makes a playbook safe to run often, on a schedule, or after someone has changed a server by hand.

## A Hundred Servers, One Question

In an incident the same reach helps the investigator. One ad hoc command asks every server the same question at once, who is logged in, which processes run, what changed, and the answers come back side by side. Ansible can also collect evidence.

```
sudo ansible -i inventory web -m fetch -a 'src=/etc/passwd dest=evidence/'
sudo sha1sum /etc/passwd
```

The fetch module is "used for fetching files from remote machines and storing them locally in a file tree, organized by hostname," and with validate_checksum it will "verify that the source and destination checksums match after the files are fetched" (Ansible, ansible.builtin.fetch module) [4]. Our copy landed in evidence/localhost/etc/passwd. Its checksum and the remote checksum in Ansible's answer were the same 40-digit SHA-1, 26641835ffd404b1c4121dca5daf261c6f4aa118, and sha1sum on the machine itself printed it again. For a case file, add a SHA-256 of each copy as well, as in lesson 6.5.

## Keep the Host Key Check On

```
ansible-config dump | grep HOST_KEY_CHECKING
```

The answer was `HOST_KEY_CHECKING(default) = True`. Ansible's connection guide gives the reason. "Ansible enables host key checking by default. Checking host keys guards against server spoofing and man-in-the-middle attacks" (Ansible, Connection methods and details) [5]. Rahim's rule was firm, and he was right. Turn the check off, and a machine in the middle can receive your commands and whatever secrets they carry.

His other warning was right too. MITRE ATT&CK lists software deployment tools as technique T1072, where adversaries "may gain access to and use centralized software suites installed within an enterprise to execute commands and move laterally through the network" (MITRE ATT&CK, T1072 Software Deployment Tools) [6]. Whoever controls the Ansible machine and its SSH keys controls every server it reaches. Guard that key like root's password.

Playbooks belong in git, as lesson 7.8 showed. One step in the course manual has aged there. GitHub stopped taking account passwords for git, and "beginning August 13, 2021, we will no longer accept account passwords when authenticating Git operations" (GitHub Blog, Token authentication requirements for Git operations) [7]. Push with an SSH key or a token.

When we were done, we removed Ansible, tree, the lab files and /etc/motd, and locked sudo.

## Exercises

Allow forty minutes, with two virtual machines.

1. Install ansible-core on one machine and give it an SSH key for the other.
2. Write an inventory with the second machine in it, and ping it.
3. His task, a playbook that installs Apache and MariaDB. Run it twice and compare the recap lines.
4. Fetch /etc/passwd from the second machine and check its checksum there.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What must the managed servers have for Ansible?
   <details><summary>Answer</summary>SSH and Python. Ansible installs no agent.</details>
2. You run the same playbook a second time. What changes?
   <details><summary>Answer</summary>Only what differs from the playbook. On an unchanged machine, nothing.</details>
3. Why keep host key checking on?
   <details><summary>Answer</summary>The key proves you reached the real server. Without the check, a machine in the middle can take your commands and secrets.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His note called Ansible a hacking tool, and MITRE files it under the same heading. Write the server down as code, run it often, and guard the machine that reaches everything. In the next lesson we look for faults in a calm order.

## References

1. Ansible, "Introduction to Ansible," Ansible Community Documentation, https://docs.ansible.com/projects/ansible/latest/getting_started/introduction.html. Accessed 22 December 2026.
2. Canonical, "MAAS," https://canonical.com/maas. Accessed 22 December 2026.
3. Ansible, "How to build your inventory," Ansible Community Documentation, https://docs.ansible.com/projects/ansible/latest/inventory_guide/intro_inventory.html. Accessed 22 December 2026.
4. Ansible, "ansible.builtin.fetch module: Fetch files from remote nodes," Ansible Community Documentation, https://docs.ansible.com/projects/ansible/latest/collections/ansible/builtin/fetch_module.html. Accessed 22 December 2026.
5. Ansible, "Connection methods and details," Ansible Community Documentation, https://docs.ansible.com/projects/ansible/latest/inventory_guide/connection_details.html. Accessed 22 December 2026.
6. MITRE ATT&CK, "Software Deployment Tools, Technique T1072," https://attack.mitre.org/techniques/T1072/. Accessed 22 December 2026.
7. GitHub Blog, "Token authentication requirements for Git operations," https://github.blog/security/application-security/token-authentication-requirements-for-git-operations/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
