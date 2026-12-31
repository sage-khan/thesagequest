# 10.1 Where to start, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

Answers 1 and 2 are judgement, and these are sound versions. Answers 3 and 4 belong on your lab machine and describe what you should see.

1. For a phone, note the time, photograph the screen, put it into flight mode or a shielded bag so it cannot be wiped from afar, and keep it charged. For a laptop, note the time, photograph the screen, and if it runs, collect memory and the running state before anything else; if it is off, leave it off. For a server, note the time, ask the owner what it does, and collect the volatile state from it running, since it may be needed online.
2. The person who owns the risk, not the investigator. For a company phone or laptop that is usually the security lead or the manager responsible; for a server, the owner of the service, because switching it off stops the business.
3. ```
   { date -u +%FT%TZ; who; last -n 5; ps -ef; ss -tunap; } > ~/live-1.txt
   sha256sum ~/live-1.txt > ~/live-1.sha256
   ```

   Run `ss` with sudo to see the program behind each connection.
4. Run it again as `live-2.txt` and `diff ~/live-1.txt ~/live-2.txt`. Even untouched, the time line differs, processes come and go (cron jobs, the ps itself, the shell's own subshells) and connections open and close. That drift is why a live collection gets its time on every file and its hash straight away.
