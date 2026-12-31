# 7.5 Servers in the browser and in the cloud, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps install Cockpit, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `sudo apt install cockpit`. Firefox warns "Be careful. Something doesn't look right", and under Advanced says "This site's certificate is self-signed", with the code MOZILLA_PKIX_ERROR_SELF_SIGNED_CERT. The traffic is encrypted, but nothing proves who answered, so accept it only for your own machine.
2. `ss -tln | grep 9090` shows the port on every address, `*:9090`, so anyone who can reach the machine reaches the login page. `sudo ls -l /etc/cockpit/ws-certs.d/` said "total 0" right after the install. After the first visit it holds `0-self-signed.cert` and its key, made at that moment.
3. An image, such as Ubuntu Server LTS; a region close to the users; a size, where the smallest is enough to learn on; your public SSH key; and an update straight after the first login. Log in as the ordinary user the provider makes, often `ubuntu`, with your key, and use sudo; never root with a password.
