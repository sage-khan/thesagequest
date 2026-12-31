# 9.1 What an incident is, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These tasks are about your own week, so there is no single right list. Here is what a good answer looks like.

1. Three events in which something went wrong or could have, for instance a phishing email in your inbox, a laptop that would not start after an update, and a message from your bank about a login you did not make.
2. The test is whether the event "actually or imminently" put at risk the confidentiality, integrity or availability of a system or its data, or broke a security policy. The phishing email you deleted unread is an adverse event, not an incident. The failed update is a fault, not an attack. The unknown bank login is an incident, since someone used your account or tried to.
3. How bad is it? "Someone may have my bank password; money and personal data are at risk until I change it." How did it happen? "Possibly the password I reused on a shop site that was breached last month; I check where else I used it."
4. ```
   printf '%s %s\n' "$(date -u +%FT%TZ)" 'started notes for the lab' | tee -a ~/case-notes.txt
   ```

   The line begins with a time such as `2026-12-31T04:10:00Z`, the Z marking UTC.
