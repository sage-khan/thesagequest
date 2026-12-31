# Module 8 quiz: answers

For the questions in [quiz.md](quiz.md). If you got one wrong, read that lesson's notes again.

## Lesson 8.1

1. **b**, limit and measure resources. Namespaces hide; cgroups limit.

2. **b**, root-level privileges. Docker's own documentation says so.

## Lesson 8.2

3. **b**, SSH and Python. Ansible is agentless.

4. **b**, only what differs from the playbook. Each task checks first and changes only what differs.

## Lesson 8.3

5. **b**, its status and its own log lines. systemctl status and journalctl -u usually name the cause.

6. **b**, ss -ltnp. ss -p shows the process for each socket.

## Lesson 8.4

7. **b**, the kubelet refuses to start with swap on. Unless told to tolerate swap, the kubelet will not start.

8. **b**, only the people adding machines, and only for a short time. It lets a machine into the cluster. It expires after 24 hours by default.

## Lesson 8.5

9. **b**, sudo skips it. Files whose names contain a dot are skipped.

10. **b**, auid. auid, the audit user id, stays with the login.

## Lesson 8.6

11. **b**, when it has been restored and checked. Only a restore shows the copy can bring the data back.

12. **b**, read the FAIL lines and fix one thing at a time. The calm order from lesson 8.3.
