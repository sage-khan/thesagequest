# 7.7 curl, wget and REST, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 to 3 on an Ubuntu 24.04 laptop, on port 18731 because the lesson's port was taken there. Answer 4 describes what you should see.

1. ```
   mkdir -p ~/api && cd ~/api
   echo '{"course": "Learn Linux", "lessons": 104}' > data.json
   python3 -m http.server 18731 --bind 127.0.0.1 > ../http.log 2>&1 &
   ```

   `--bind 127.0.0.1` keeps it on the machine. Pick another port if one is taken; the error is "Address already in use".
2. `curl -s http://127.0.0.1:18731/data.json` printed the JSON. `curl -sI` printed only the headers, `HTTP/1.0 200 OK`, `Server: SimpleHTTP/0.6 Python/3.12.3` and `Content-type: application/json`.
3. The log showed `"GET /data.json?token=abc123 HTTP/1.1" 200` for the token in the URL, and a plain `"GET /data.json HTTP/1.1" 200` for the token sent with `-H 'Authorization: Bearer abc123'`. A token in the URL ends up in every log on the way; one in a header does not.
4. `wget -O install.sh` and the script's address, then `wc -l install.sh`, `sha256sum install.sh` and `grep -n sudo install.sh`. Read the lines around each hit before you run anything, and compare the hash with one the project publishes, if it publishes one.
