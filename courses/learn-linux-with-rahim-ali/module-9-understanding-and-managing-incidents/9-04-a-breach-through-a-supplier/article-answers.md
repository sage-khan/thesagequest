# 9.4 A breach through a supplier, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

Answers 1, 2 and 4 depend on your own systems, so they describe what a good answer contains. Answer 3 gives one worked example.

1. Every company that has an account, a key or a VPN login, such as the hosting provider, a maintenance firm, the people who built the website, the accountant's software and a remote support tool. Look in `/etc/passwd`, in every `authorized_keys` file and in the VPN's user list, not only in the contracts.
2. For each, three short entries, for instance "web agency: SSH to the web server only, as user `agency`; key without a second factor; nobody reads its logins". The last column is usually where the gap is.
3. Delivery, a second factor for suppliers. On a Linux server with SSH, require a key and a one-time code for the supplier's account.

   ```
   sudo apt install libpam-google-authenticator
   sudo -u agency google-authenticator
   ```

   Then in `/etc/pam.d/sshd` add `auth required pam_google_authenticator.so`, and in a file under `/etc/ssh/sshd_config.d/` add `KbdInteractiveAuthentication yes` and, for that user only, `Match User agency` followed by `AuthenticationMethods publickey,keyboard-interactive`. `sudo sshd -t` checks the file before `sudo systemctl reload ssh`, and a second open session stays logged in while you test.
4. A count such as "fail2ban banned 37 addresses and the check script sent 2 mails; nobody opened the mails". If the answer to the second half is none, the alerts are noise, and the next step is fewer, better alerts that someone reads.
