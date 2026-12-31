# 7.6 Building software from its source

*Configure, make, make install, and what each one really does*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 7](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Why build it yourself

Most of the time, a package is enough. Sometimes it is not. Rahim gave his class four reasons to build from source.

> **Open source means you can build the program yourself, when no package has the version you need**  
> Rahim's reasons were a custom driver, new hardware, a tool too new for the distribution, or your own program on your server.

## The tools and the source

On a fresh machine, the tools are missing.

![A fresh machine has no compiler.](images/src-00-before.png)

*A fresh machine has no compiler.*

Two packages bring them.

![build-essential and git; a git checkout also needs autoconf and automake.](images/src-01-tools.png)

*build-essential and git; a git checkout also needs autoconf and automake.*

Then git brings the source. His example was cmatrix.

![The exact commit we build. Write it down. The source, as its authors keep it.](images/src-02-clone.png)

*The exact commit we build. Write it down. The source, as its authors keep it.*

And here is the source itself. One thing is missing from a git checkout.

![No configure script in git.](images/src-03-noconf.png)

*No configure script in git.*

One command makes it.

> **From git, autoreconf -i makes the configure script first**  
> A release tarball already has configure in it. cmatrix's README says the same

## Configure, make, make install

Now configure looks at the machine.

![configure checks the machine, then writes the Makefile.](images/src-04-configure.png)

*configure checks the machine, then writes the Makefile.*

Its result is a Makefile, made for this machine.

![Makefile.in from the authors, Makefile made for this machine.](images/src-05-makefile.png)

*Makefile.in from the authors, Makefile made for this machine.*

So each of the three steps has its own job.

**Three steps, three jobs**

| Step | What it does | Needs root? |
|---|---|---|
| ./configure | checks the machine and writes the Makefile | no |
| make | reads the Makefile and compiles | no |
| make install | copies the program where it belongs | only for system folders |

Rahim was right that make only compiles. One detail needs fixing.

> **In class he said make writes the Makefile. configure writes it, and make reads it**  
> And make install only copies files. It does not turn the program into an RPM or a deb package.

The make command compiles. Our first try stopped with an error.

![Our first make stopped, exit code 2. The linker could not find one function, waddnwstr.](images/src-06a-error.png)

*Our first make stopped, exit code 2. The linker could not find one function, waddnwstr.*

One function was missing when the pieces were joined. So which library has it? A quick look inside each one tells us.

![nm lists what a library holds. Plain ncurses does not have it. ncursesw, the wide-character ncurses, has it.](images/src-06c-which.png)

*nm lists what a library holds. Plain ncurses does not have it. ncursesw, the wide-character ncurses, has it.*

Only the wide-character version of ncurses was there. So we ran configure again and told it to link that one.

![configure again, told to link ncursesw. Now the link line has -lncursesw.](images/src-06b-fixconf.png)

*configure again, told to link ncursesw. Now the link line has -lncursesw.*

This time make compiles and links.

![make compiles, and this time it links. The program, built in the source folder.](images/src-06-make.png)

*make compiles, and this time it links. The program, built in the source folder.*

And the program appears in the source folder. Where it goes next is your choice.

> **Install into your home or into /usr/local, never over the package manager's files**  
> We gave configure --prefix=$HOME/.local, so make install needed no sudo at all.

Then make install puts the program there.

![make install copies the files. Into our own folder.](images/src-07-install.png)

*make install copies the files. Into our own folder.*

Into our own folder, without sudo. And it runs.

![cmatrix, built from source and running.](images/src-08-run.png)

*cmatrix, built from source and running.*

Rahim also warned that a build can work on one machine and fail on another.

> **A build that works at home can fail at the office**  
> His Docker setup worked at home and failed at work, because that machine could not make a network bridge. Read the error, then the machine.

## Trusting the source

There is a harder question. Do you trust what you are building?

> **In 2024, xz's backdoor was set off by tarball build scripts; its payload sat in git**  
> CVE-2024-3094, in xz 5.6.0 and 5.6.1. Found by an engineer who noticed ssh logins using too much CPU.

A few habits help.

**Before you build from source**

1. Take it from the project's own site or repository.
2. Check the signature or the published hash.
3. Note the version or commit you built.
4. Build as a normal user; use root only to install.

And you can look inside what you built.

![strings shows the readable text inside a binary.](images/src-09-strings.png)

*strings shows the readable text inside a binary.*

file tells you what kind of program it is.

![file says what kind of program it is.](images/src-10-file.png)

*file says what kind of program it is.*

In our lab, we removed it all again.

![Source, program and tools gone, sudo locked.](images/src-11-clean.png)

*Source, program and tools gone, sudo locked.*

Configure checks, make compiles, make install copies. Next, talking to the web with curl, wget and REST.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Install build-essential and git, and clone a small project.
2. Run configure with --prefix=$HOME/.local, then make and make install.
3. Write down the commit you built, and run strings on the program.

## Check yourself

1. Which step writes the Makefile?

   - make
   - make install
   - ./configure
   - git clone

   <details><summary>Answer</summary>./configure. configure writes it, make reads it.</details>

2. Where was the xz backdoor hidden?

   - in the git history only
   - its trigger in the tarball, its payload in git
   - in the Ubuntu installer
   - in ssh itself

   <details><summary>Answer</summary>its trigger in the tarball, its payload in git. The tarballs carried a build script that was not in git, and it pulled the payload out of test files that were.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises

## Sources

- cmatrix README, github.com/abishekvashok/cmatrix
- GNU Autoconf manual; GNU Coding Standards, Makefile conventions
- make and strings manual pages, Ubuntu 26.04
- Freund, oss-security, 29 March 2024: backdoor in upstream xz/liblzma; NVD CVE-2024-3094
- MITRE ATT&CK T1195.002, Compromise Software Supply Chain

---

Previous: [7.5 Servers in the browser and in the cloud](../../module-7-your-own-server/7-05-servers-in-the-browser-and-in-the-cloud/) · Next: [7.7 curl, wget and REST](../../module-7-your-own-server/7-07-curl-wget-and-rest/)
