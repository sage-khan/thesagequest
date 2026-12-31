# The Token in the Log

*An article to go with lesson 7.7 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim's steps notes have a short page headed RESTFUL API. curl can GET and POST to any API from the terminal, the token often rides along in the URL, and HTTP is stateless while TCP keeps state. A few lines further on, his Kubernetes notes pipe a script from get.docker.com straight into sh. No class film covers this part, so the lesson is built from those notes and our lab machine, Ubuntu 26.04.1. Most of what he wrote holds. Two of his habits deserve a second look, and one test with a made-up token shows why.

## Two Programs

His notes list curl and wget beside HTTP as if they were protocols too. They are programs that speak protocols. curl's manual calls it "a tool for transferring data from or to a server using URLs" and then lists nearly thirty protocols it speaks, HTTP and HTTPS among them (curl, curl(1)) [1]. curl shows and sends anything you ask for, headers, methods and data. wget fetches files and whole sites, and with `-c` it will "continue getting a partially-downloaded file" (GNU Wget, wget(1)) [2], which helps on a slow line.

```
command -v curl wget
sudo apt install curl
```

On our lab machine only wget was there at first. curl needed installing.

## Stateless, and What That Means

His note was right. RFC 9110 says "HTTP is defined as a stateless protocol, meaning that each request message's semantics can be understood in isolation" (Fielding et al. 2022) [3]. The server keeps no memory of your last request. How, then, does a login survive from one page to the next? The client carries it. Cookies exist so that servers can "maintain a stateful session over the mostly stateless HTTP protocol" (Barth 2011) [4], and a token in a header does the same job for an API. REST takes this as a rule. Roy Fielding's dissertation, which named the style, requires that "each request from client to server must contain all of the information necessary to understand the request," so "session state is therefore kept entirely on the client" (Fielding 2000) [5].

A REST API then uses a handful of HTTP methods on named resources. By common convention the four you meet first look like this.

| Method | Means | Example |
|---|---|---|
| GET | read | GET /books.json |
| POST | create | POST /books with JSON |
| PUT | replace | PUT /books/2 |
| DELETE | remove | DELETE /books/2 |

## Talking to an API

For a test server we used Python's own, which serves a folder over HTTP. Its documentation warns that "http.server is not recommended for production. It only implements basic security checks" (Python, http.server) [6], so it listened on 127.0.0.1 only, with its log written to a file.

```
mkdir -p ~/api; cd ~/api
python3 -m http.server 8000 --bind 127.0.0.1 2> server.log &
curl -s http://127.0.0.1:8000/books.json | python3 -m json.tool
curl -sI http://127.0.0.1:8000/books.json
```

The first request returned our small list of books, formatted by Python. The second used `-I`, which makes curl "fetch the headers only" [1], and the answer was HTTP/1.0 200 OK, the server line SimpleHTTP/0.6 Python/3.14.4, the type application/json and a length of 94 bytes. Then we tried to add a book.

```
curl -s -o /dev/null -w '%{http_code}\n' -X POST \
  -H 'Content-Type: application/json' -d '{"title": "Maps"}' \
  http://127.0.0.1:8000/books.json
```

It answered 501. This server only reads, and it says so with a status code, Not Implemented. An API that accepts new books would answer with a success code instead, and that code is worth checking in every script.

## Where the Token Goes

His notes put the token in the URL. We did the same with a made-up token, demo-123, and then read the server's log.

```
curl -s -o /dev/null 'http://127.0.0.1:8000/books.json?token=demo-123'
tail -1 ~/api/server.log
curl -s -o /dev/null -H 'Authorization: Bearer demo-123' http://127.0.0.1:8000/books.json
tail -1 ~/api/server.log
```

The first log line read `"GET /books.json?token=demo-123 HTTP/1.1" 200`. The token was in the log, in clear text, for anyone who can read that file. The second line read `"GET /books.json HTTP/1.1" 200`, and the token was nowhere. Servers log the URL, and so do proxies and browser histories. Headers usually stay out of those logs.

MITRE keeps this as a weakness of its own, CWE-598. "The web application uses an HTTP method to process a request, but the request includes sensitive information in the query string," and its examples name "access tokens, or API keys" (MITRE CWE, CWE-598) [7]. So send tokens in a header, every time.

## Read Before You Run

His class installed Docker with get.docker.com piped into sh. Piped that way, hundreds of lines run as root before anyone has seen one of them. We saved the script with wget instead.

```
wget -q -O ~/api/get-docker.sh https://get.docker.com
wc -l ~/api/get-docker.sh; sha256sum ~/api/get-docker.sh
grep -n -m6 -E 'sh_c=|apt-get install|curl -fsSL' ~/api/get-docker.sh
```

It was 23,972 bytes and 818 lines. Its own comment on line 37 shows the safer habit, `curl -fsSL https://get.docker.com -o install-docker.sh`, download first. Further down, lines 474 to 479 set how it gains root, with `sh -c`, `sudo -E sh -c` or `su -c`. Now you know what it will do, and the hash tells you later whether the file you read is the file you ran.

His notes also piped a signing key into apt-key. That command is gone. Its manual said years ago that "apt-key(8) will last be available in Debian 12 and Ubuntu 24.04" (APT, apt-key(8)) [8], and on our 26.04 lab machine `command -v apt-key` found nothing. Save the key as a file in /etc/apt/keyrings and name it in the source's signed-by option, as lesson 5.3 showed. The film's slide calls apt-key deprecated, which undersells it. On 26.04 it no longer exists.

## A Trail for the Investigator

To an investigator, curl and wget are how tools arrive on a machine. MITRE ATT&CK T1105 says adversaries "may transfer tools or other files from an external system into a compromised environment," and on Linux it names "curl, scp, sftp, tftp, rsync, finger, and wget" (MITRE ATT&CK, T1105 Ingress Tool Transfer) [9]. So look for them in shell history, in proxy and web logs, and in /tmp beside fresh downloads. A wget of a script followed by `bash` in the history of a web server account tells you more than most alerts.

When we were done, we stopped the server, removed the files and curl, and locked sudo.

## Exercises

Allow thirty minutes, in a virtual machine.

1. Serve a small JSON file with python3 -m http.server on 127.0.0.1, with its log in a file.
2. GET it with curl, then ask for only the headers with -I.
3. Send a made-up token once in the URL and once in a header, and compare the two log lines.
4. Download an install script with wget, count its lines, hash it, and find where it asks for root.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Where should an API token go?
   <details><summary>Answer</summary>In a header. URLs end up in server logs, proxy logs and browser history.</details>
2. What does stateless mean for HTTP?
   <details><summary>Answer</summary>Each request carries everything the server needs. A login survives because the client sends a cookie or a token every time.</details>
3. Why save an install script before running it?
   <details><summary>Answer</summary>So you can read what it does as root first, and keep its hash as a record of what ran.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. His page on REST was short, and the stateless part of it was exactly right. Every request tells the whole story, so put secrets where the logs do not keep them, and read a script before it runs as root. In the next lesson we keep our own scripts safe in git.

## References

1. curl project, "curl(1): transfer a URL," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/curl.1.html. Accessed 22 December 2026.
2. GNU Wget, "wget(1): The non-interactive network downloader," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/wget.1.html. Accessed 22 December 2026.
3. Fielding et al. 2022, "HTTP Semantics," RFC 9110, IETF, https://www.rfc-editor.org/rfc/rfc9110.txt. Accessed 22 December 2026.
4. Barth 2011, "HTTP State Management Mechanism," RFC 6265, IETF, https://www.rfc-editor.org/rfc/rfc6265.txt. Accessed 22 December 2026.
5. Fielding 2000, "Architectural Styles and the Design of Network-based Software Architectures," doctoral dissertation, University of California, Irvine, chapter 5, Representational State Transfer (REST), https://ics.uci.edu/~fielding/pubs/dissertation/rest_arch_style.htm. Accessed 22 December 2026.
6. Python Software Foundation, "http.server: HTTP servers," Python 3 documentation, https://docs.python.org/3/library/http.server.html. Accessed 22 December 2026.
7. MITRE CWE, "CWE-598: Use of HTTP Request With Sensitive Query String," https://cwe.mitre.org/data/definitions/598.html. Accessed 22 December 2026.
8. APT, "apt-key(8): Deprecated APT key management utility," Linux manual page, https://manpages.ubuntu.com/manpages/noble/man8/apt-key.8.html. Accessed 22 December 2026.
9. MITRE ATT&CK, "Ingress Tool Transfer, Technique T1105," https://attack.mitre.org/techniques/T1105/. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
