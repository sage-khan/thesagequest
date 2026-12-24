# 7.7 curl, wget and REST

*Talk to web servers and APIs from the terminal*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Web requests from the terminal

A browser is one way to talk to a web server. The terminal is another.

Rahim kept a short note on this.

First, what the two tools are for.

On our lab machine, only one of them was there.

![wget is there; curl has to be installed.](images/api-00-before.png)

*wget is there; curl has to be installed.*

## Stateless, and REST

His notes said HTTP is stateless. That is right, and it matters.

A REST API builds on that, with a few methods.

**REST in four methods**

| Method | Means | Example |
|---|---|---|
| GET | read | GET /books.json |
| POST | create | POST /books with JSON |
| PUT | replace | PUT /books/2 |
| DELETE | remove | DELETE /books/2 |

## Talking to an API

In the lab, a small test server serves a list of books.

![GET returns JSON, formatted by Python.](images/api-01-get.png)

*GET returns JSON, formatted by Python.*

Sometimes you only want the headers.

![-I shows only the headers.](images/api-02-head.png)

*-I shows only the headers.*

And not every server accepts every method.

![This test server only reads, so POST gets 501.](images/api-05-post.png)

*This test server only reads, so POST gets 501.*

## Where the token goes

His notes put the token in the URL. Watch the server's log.

![A token in the URL lands in the server's log.](images/api-03-token.png)

*A token in the URL lands in the server's log.*

Now the same token in a header.

![In a header, it does not.](images/api-04-header.png)

*In a header, it does not.*

So there is a simple rule.

## Read before you run

Another line from his class deserves a second look.

So we saved it with wget instead.

![wget saved the script. Its size, lines and hash.](images/api-06-wget.png)

*wget saved the script. Its size, lines and hash.*

And read what it would do.

![Look for what it installs and runs as root.](images/api-07-read.png)

*Look for what it installs and runs as root.*

One more note needs updating.

For an investigator, these two tools leave a trail.

In our lab, we removed it all again.

![Server, files and curl gone, sudo locked.](images/api-08-clean.png)

*Server, files and curl gone, sudo locked.*

## Your turn

Now in a virtual machine of your own.

A short check. Where should an API token go?

In a header. What does stateless mean for HTTP?

Each request carries what the server needs. Every request tells the whole story. Next, keeping your scripts in git.

## Your turn

1. Serve a JSON file with python3 -m http.server on 127.0.0.1.
2. GET it with curl, then look at only the headers with -I.
3. Send a made-up token once in the URL and once in a header, and compare the server's log.

## Check yourself

1. Where should an API token go?

   - in the URL
   - in a header
   - in the file name
   - in the server log

   <details><summary>Answer</summary>in a header. URLs end up in logs; headers usually do not.</details>

2. What does stateless mean for HTTP?

   - the server forgets nothing
   - each request carries what the server needs
   - it cannot use TCP
   - it has no headers

   <details><summary>Answer</summary>each request carries what the server needs. State such as a login travels with every request, as a cookie or a token.</details>

## Sources

- RFC 9110, HTTP Semantics (2022); RFC 6265, HTTP State Management (2011)
- Fielding 2000, dissertation chapter 5, REST
- curl, wget and apt-key manual pages, Ubuntu 26.04; Python http.server documentation
- MITRE CWE-598; MITRE ATT&CK T1105, Ingress Tool Transfer
