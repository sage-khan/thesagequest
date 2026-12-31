# 7.7 curl, wget and REST

*Talk to web servers and APIs from the terminal*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 7](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Web requests from the terminal

A browser is one way to talk to a web server. The terminal is another. Rahim kept a short note on this.

> **Rahim's notes say curl can GET and POST to any API, straight from the terminal**  
> The same requests a browser or an app makes, but you see every part of them.

First, what the two tools are for.

> **curl and wget are programs that speak HTTP, not protocols themselves**  
> curl shows and sends anything, such as headers, methods and data. wget fetches files and whole sites, and can resume a broken download with -c

On our lab machine, only one of them was there.

![wget is there; curl has to be installed.](images/api-00-before.png)

*wget is there; curl has to be installed.*

## Stateless, and REST

His notes said HTTP is stateless. That is right, and it matters.

> **HTTP is stateless. Each request carries everything the server needs**  
> A login survives because the client sends a cookie or a token every time. In REST, the session lives with the client.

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

> **Send tokens in a header, never in the URL**  
> URLs are written to server logs, proxy logs and browser history. MITRE lists this as weakness CWE-598.

## Read before you run

Another line from his class deserves a second look.

> **His class ran curl get.docker.com piped into sh. Download it first, and read it**  
> Piped, hundreds of lines run before anyone has seen them.

So we saved it with wget instead.

![wget saved the script. Its size, lines and hash.](images/api-06-wget.png)

*wget saved the script. Its size, lines and hash.*

And read what it would do.

![Look for what it installs and runs as root.](images/api-07-read.png)

*Look for what it installs and runs as root.*

One more note needs updating.

> **His notes also piped a key into apt-key. On 26.04 apt-key is gone**  
> Save the key as a file in /etc/apt/keyrings and name it in the source's signed-by option, as in lesson 5.3.

For an investigator, these two tools leave a trail.

> **To an investigator, curl and wget are how tools arrive on a machine**  
> MITRE ATT&CK T1105. Look for them in shell history, in proxy logs, and in /tmp next to fresh downloads.

In our lab, we removed it all again.

![Server, files and curl gone, sudo locked.](images/api-08-clean.png)

*Server, files and curl gone, sudo locked.*

Every request tells the whole story. Next, keeping your scripts in git.

## Your turn

Do these in your practice machine, not on a computer you depend on.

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

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- RFC 9110, HTTP Semantics (2022); RFC 6265, HTTP State Management (2011)
- Fielding 2000, dissertation chapter 5, REST
- curl, wget and apt-key manual pages, Ubuntu 26.04; Python http.server documentation
- MITRE CWE-598; MITRE ATT&CK T1105, Ingress Tool Transfer

---

Previous: [7.6 Building software from its source](../../module-7-your-own-server/7-06-building-software-from-its-source/) · Next: [7.8 Keeping your scripts in git](../../module-7-your-own-server/7-08-keeping-your-scripts-in-git/)
