# Configure Writes, Make Reads

*An article to go with lesson 7.6 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Most days a package is enough. Rahim gave his class four reasons why it sometimes is not, a custom driver, new hardware, a tool too new for the distribution, or your own program on your own server. Open source means you can then build the program yourself. His example was cmatrix, the falling green letters of The Matrix, and his manual's chapter on source code gave the three famous steps, configure, make, make install. We built the same program on our lab machine, Ubuntu 26.04.1, and our first make failed. That failure taught more than the success did.

## The Tools First

A fresh machine had none of gcc, make, git or autoreconf. Ubuntu bundles the compiler and make in one package, build-essential.

```
sudo apt install build-essential git autoconf automake libncurses-dev
gcc --version | head -1; make --version | head -1; git --version
```

The lab answered with gcc 15.2.0, GNU Make 4.4.1 and git 2.53.0. Then git brought the source.

```
git clone https://github.com/abishekvashok/cmatrix.git ~/src/cmatrix
cd ~/src/cmatrix; git log -1 --format='%H %ad'
```

Write down that line. Ours was commit 5c082c64a1296859a11bee60c8c086655953a416, dated 9 December 2023. If the program ever misbehaves, you know exactly which source you built.

One thing was missing from the checkout, the configure script itself. `ls configure Makefile` answered "No such file or directory" for both. The project's README covers this in one comment, `autoreconf -i  # skip if using released tarball` (cmatrix, README) [1]. A release tarball ships configure ready-made, while a git checkout holds only its recipe, configure.ac. autoreconf comes with GNU Autoconf, and the Autoconf manual says it "runs autoconf, autoheader, aclocal, automake" and the rest "repeatedly to update the GNU Build System" (GNU Autoconf manual) [2]. That is why the install line above carries autoconf and automake. The film's slide names only build-essential and git, which is not enough for a git checkout.

## Three Steps, Three Jobs

```
autoreconf -i
./configure --prefix=$HOME/.local
```

configure checked the machine for a compiler, for headers and for libraries, then finished with "config.status: creating Makefile." Next to it lay Makefile.in from the authors, 31,354 bytes, and the new Makefile made for this machine, 31,107 bytes. The Autoconf manual describes it the same way. "When run, configure creates several files," the first of them "one or more Makefile files" [2].

In class Rahim said make writes the Makefile. Make reads it. Its manual says make "executes commands in the makefile to update one or more targets" (GNU Make, make(1)) [3]. He was right about the rest, that make only compiles and make install puts the result in place. Neither step turns the program into an RPM or a deb package. make install copies files, nothing more.

| Step | What it does | Needs root? |
|---|---|---|
| ./configure | checks the machine and writes the Makefile | no |
| make | reads the Makefile and compiles | no |
| make install | copies the program where it belongs | only for system folders |

## The Build That Failed

Our first make stopped with exit code 2.

```
cmatrix.c:850:(.text.startup+0xa8a): undefined reference to `waddnwstr'
collect2: error: ld returned 1 exit status
```

The compiler had done its part. The linker, which joins the pieces into one program, could not find one function. Which library has it? nm lists the symbols a shared library offers.

```
for l in /usr/lib/*/libncurses.so.6 /usr/lib/*/libncursesw.so.6; do
  echo "$l: $(nm -D $l | grep -c ' T waddnwstr')"
done
```

Plain libncurses had none, libncursesw had one. The w stands for wide characters, and waddnwstr is a wide-character function. So we ran configure again and told it to link that library too.

```
./configure --prefix=$HOME/.local LIBS=-lncursesw
make
```

This time the link line read `gcc -g -O2 -o cmatrix cmatrix.o -lncurses -lncursesw -lncurses`, and a program of 57,840 bytes appeared in the source folder. Rahim warned his class about exactly this. His Docker setup worked at home and failed at the office, because the office machine could not make a network bridge. A build depends on the machine it runs on, so read the error, then look at the machine.

## Where It Goes

```
make install
ls -l ~/.local/bin/cmatrix
cmatrix
```

Because configure got `--prefix=$HOME/.local`, make install needed no sudo at all. It created ~/.local/bin, copied the program there with `/usr/bin/install -c`, put the manual page in ~/.local/share/man/man1, and skipped the console fonts. Without a prefix, the GNU Coding Standards set the default, "The default value of prefix should be /usr/local" (GNU Coding Standards, Makefile Conventions) [4]. Either place is fine. Never install over /usr, where apt keeps its own files and will overwrite yours at the next upgrade.

## Do You Trust the Source?

In March 2024 Andres Freund noticed ssh logins "taking a lot of CPU" on Debian test installations and traced it to xz, the compression library. His report to the oss-security list began plainly. "The upstream xz repository and the xz tarballs have been backdoored" (Freund 2024) [5]. The trigger was clever. "One portion of the backdoor is *solely in the distributed tarballs*," a changed build script that "injects an obfuscated script to be executed at the end of configure," and that script pulled its payload out of "test" files kept in the repository itself [5]. NVD lists it as CVE-2024-3094, "malicious code was discovered in the upstream tarballs of xz, starting with version 5.6.0" (NVD, CVE-2024-3094) [6].

The film says the backdoor hid in the tarball and not in git. Half of it did. The part that set it off lived only in the tarballs, while the payload sat in git disguised as test data. MITRE files the pattern as T1195.002, adversaries who "manipulate application software prior to receipt by a final consumer" (MITRE ATT&CK, T1195.002) [7]. A few habits make you harder to fool:

- take the source from the project's own site or repository;
- check the signature or the published hash of a tarball;
- note the version or the commit you built;
- build as a normal user, and use root only to install.

Then look inside what you built.

```
strings ~/.local/bin/cmatrix | grep -m5 -i -E 'usage|version|ncurses'
file ~/.local/bin/cmatrix
```

strings "prints the printable character sequences that are at least 4 characters long" (GNU Binutils, strings(1)) [8]. Ours showed the two ncurses libraries the program asks for, libncurses.so.6 and libncursesw.so.6, with their symbol versions. file called it an "ELF 64-bit LSB pie executable, x86-64," dynamically linked. Neither proves a program honest. Both tell you quickly when something does not match what you expected to build.

When we were done, we removed the source, the program and the build tools, and locked sudo.

## Exercises

Allow forty minutes, in a virtual machine.

1. Install the build tools and clone a small project, then write down the commit.
2. Run autoreconf -i if there is no configure, then configure with --prefix=$HOME/.local, make and make install.
3. If the link fails, find the missing function with nm -D in the libraries you have.
4. Run strings and file on the program you built.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Which step writes the Makefile?
   <details><summary>Answer</summary>configure writes it, from the authors' Makefile.in. make reads it.</details>
2. Where was the xz backdoor hidden?
   <details><summary>Answer</summary>Its trigger was in the release tarballs' build scripts only. The payload sat in the repository, disguised as test files.</details>
3. Why build with --prefix=$HOME/.local?
   <details><summary>Answer</summary>make install then needs no root, and nothing lands where the package manager keeps its files.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Configure checks and writes, make reads and compiles, make install copies, and a failed link is a question about the machine. Know where your source came from before you trust it with root. In the next lesson we talk to web servers from the terminal with curl, wget and REST.

## References

1. Abishek V Ashok and contributors, "cmatrix README," GitHub, https://github.com/abishekvashok/cmatrix. Accessed 22 December 2026.
2. Free Software Foundation, "Autoconf: Creating Automatic Configuration Scripts," GNU Autoconf manual, https://www.gnu.org/software/autoconf/manual/. Accessed 22 December 2026.
3. Free Software Foundation, "make(1): GNU make utility to maintain groups of programs," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/make.1.html. Accessed 22 December 2026.
4. Free Software Foundation, "GNU Coding Standards: Makefile Conventions," https://www.gnu.org/prep/standards/html_node/Makefile-Conventions.html. Accessed 22 December 2026.
5. Freund 2024, "backdoor in upstream xz/liblzma leading to ssh server compromise," oss-security mailing list, 29 March 2024, https://www.openwall.com/lists/oss-security/2024/03/29/4. Accessed 22 December 2026.
6. NIST National Vulnerability Database, "CVE-2024-3094," published 29 March 2024, https://nvd.nist.gov/vuln/detail/CVE-2024-3094. Accessed 22 December 2026.
7. MITRE ATT&CK, "Supply Chain Compromise: Compromise Software Supply Chain, Sub-technique T1195.002," https://attack.mitre.org/techniques/T1195/002/. Accessed 22 December 2026.
8. GNU Binutils, "strings(1): print the sequences of printable characters in files," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/strings.1.html. Accessed 22 December 2026.

*Dedicated to my late mentor Rahim Ali.*
