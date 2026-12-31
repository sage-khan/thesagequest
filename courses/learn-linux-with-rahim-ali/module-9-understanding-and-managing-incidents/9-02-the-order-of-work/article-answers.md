# 9.2 The order of work, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

There is more than one good answer here. This is one, built on the page the final project of lesson 8.6 leaves in `/etc/shop`.

1. "Write the time" belongs to Respond, as the start of the record. "Decide fault or incident" is Detect, where the event is analysed. "Copy the logs" is Respond, since it keeps evidence. "Contain" is Respond. "Restore from a checked backup" is Recover. "Report" is Respond, and the lessons it leads to feed Govern and Identify.
2. Protect is the function the page leaves out; it says nothing about what is done before the bad day. Two lines for it: "The firewall allows only 22 and 80 from the shop's network, checked every Monday with `sudo ufw status numbered`. Updates install by themselves, checked with `systemctl is-enabled unattended-upgrades`."
3. "For 24 hours after the restore, compare the hashes of the site files with the list from the backup every hour, and read `auth.log` for logins that are not ours; close the case only if both stay clean."
4. A good list names a role, a first name with a phone number, and a second name for when the first does not answer, covering who decides, who handles the machines, who talks to the owner and to customers, and the outside contacts, such as the hosting provider's support line. Keep a printed copy, since the list must work when the systems do not.
