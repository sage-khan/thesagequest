# Final project: Lantern Print House

The last lesson of *Learn Linux with Rahim Ali* (8.6). Rahim's own final exercise asked for a cloud server with a hosting panel, a LAMP
stack, a subdomain, WordPress, HTTPS and fail2ban, with extra points for Ansible and Docker, and 70 percent to pass. This version keeps
his idea and his pass mark, and adds what the security lessons taught, such as a backup you can prove, a watch on the site, an audit trail and a
playbook.

| File | What it does |
|---|---|
| `setup-project.sh` | builds the whole server on one Ubuntu test machine |
| `check-project.sh` | marks it: 12 checks, 40 points, 28 to pass |
| `remove-project.sh` | takes it all away again |

Run them only on a virtual machine made for the course. The database password is made by the setup script and never printed.
