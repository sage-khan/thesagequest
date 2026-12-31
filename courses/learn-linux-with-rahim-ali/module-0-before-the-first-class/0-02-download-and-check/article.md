# Prove the File Before You Trust It

*An article to go with lesson 0.2 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

The second lesson is short, and it carries a habit worth more than the lesson itself. Before Ubuntu goes anywhere near a USB stick, Rahim has you prove that the file on your disk is the file Ubuntu published. It takes two minutes. Most people skip it for years, and nothing bad happens, until the one time it does.

I want to walk through why the check works, because once you see it, you will start using it on everything you download.

## Which Ubuntu?

The lesson opens with a choice that confuses beginners more than it should. Ubuntu publishes a new version every six months, and every two years one of them is a long-term support release, marked LTS (Canonical, ubuntu.com, 2026) [7]. Ubuntu 26.04 LTS is the current one, and Canonical supports it with security updates until April 2031 (Canonical, documentation.ubuntu.com, April 2026) [1]. The interim releases in between, such as 26.10, carry newer software and get only nine months of updates [7], so you are upgrading again before the year is out.

| Image | Take it when |
|---|---|
| 26.04 LTS | you want a computer that simply works for years |
| 26.10 | you want the newest things and accept upgrading again soon |
| Desktop | you want windows, icons and a mouse. This is ours |
| Server | you want only the command line, on a machine in a rack |

For this course the answer is the 26.04 LTS desktop image. Its newest point release is 26.04.1, and the file is called `ubuntu-26.04.1-desktop-amd64.iso` (Canonical, releases.ubuntu.com, 2026) [2]. On our lab machine it came to 6,482,409,472 bytes, so plan for a download of about six and a half gigabytes.

Rahim was firm on where it comes from. Type ubuntu.com into the address bar yourself. Do not take the image from a forum post, a link in a chat group, or a friend's stick that "has Ubuntu on it". Each of those may be fine. None of them can be checked the way the original can.

## A Fingerprint for Every File

A hash is a fingerprint of a file. The computer reads every byte and calculates one fixed-length number from them. SHA-256, the algorithm Ubuntu uses, always produces 256 bits, which the terminal prints as 64 hexadecimal characters (NIST, 2015) [3].

The standard that defines it states the property we rely on in plain terms. "Any change to a message will, with a very high probability, result in a different message digest" (NIST, 2015) [3]. A digest is simply the standard's word for the fingerprint.

The lesson shows it with a letter of one sentence.

```
cat letter.txt
sha256sum letter.txt
```

Run the second line twice and you get the same 64 characters both times. Run it tomorrow, or on another computer, and you still get them. Then Rahim makes a copy in which the book goes to Lahore, a change of a single word.

```
sed s/Karachi/Lahore/ letter.txt > copy.txt
sha256sum letter.txt copy.txt
```

The two fingerprints share nothing you could spot by eye. You cannot read from the number what was changed, yet you can be certain, for any practical purpose, that something was.

## Let the Machine Compare

Nobody wants to compare 64 characters by eye, so the fingerprints go into a list and the computer does the comparing.

```
sha256sum letter.txt > SUMS
sha256sum -c SUMS
```

The `-c` option tells `sha256sum` to read the list, calculate each fingerprint again and compare (GNU coreutils, manpages.ubuntu.com) [4]. It answers `letter.txt: OK`. Then the lesson adds one word to the end of the letter and checks again. The answer becomes `FAILED`, and that is all it says. It makes no guess about what happened and simply refuses to vouch for the file.

That refusal is the whole point. A failed check almost always means a cut-off download, and the cure is to delete the file and fetch it again. Installing anyway is never the answer.

## The Real Image

Ubuntu does exactly the same at scale. Next to the images on the release page lies a file called `SHA256SUMS`, which holds the fingerprint of every image in that folder (Canonical, ubuntu.com) [5]. You download your image and that list into one folder and run the check.

```
sha256sum --ignore-missing -c SHA256SUMS
```

The option `--ignore-missing` tells the tool not to complain about the other images in the list that you never downloaded (GNU coreutils, manpages.ubuntu.com) [4]. On our lab machine the six gigabytes took a little while, and then the line ended in `OK`.

On Windows, PowerShell has the command built in.

```
Get-FileHash .\ubuntu-26.04.1-desktop-amd64.iso
```

It uses SHA-256 unless you ask for something else (Microsoft, learn.microsoft.com, 2022) [6]. It prints one long line. Open `SHA256SUMS` in Notepad, find the line with your file name, and compare. Upper and lower case letters in the two lines may differ; the characters themselves must match.

## Who Wrote the List?

One question stays open, and the second quiz of the lesson presses on it. A stranger hands you an image together with a list that matches it. Is that safe? It is not, because the stranger could have made both. A matching fingerprint proves the file arrived whole. It says nothing about who wrote the list.

For that, Ubuntu signs the list. The signature sits in a third file, `SHA256SUMS.gpg`, and the tool that checks it is GnuPG, or `gpg` (Canonical, ubuntu.com) [5].

| Check | It proves | It does not prove |
|---|---|---|
| SHA256SUMS | the file arrived whole | who wrote the list |
| SHA256SUMS.gpg | the list comes from Ubuntu | that you picked the right version |

Ubuntu's own tutorial gives the two steps. First, fetch Ubuntu's two image-signing keys from its key server.

```
gpg --keyid-format long --keyserver hkp://keyserver.ubuntu.com --recv-keys 0x46181433FBB75451 0xD94AA3F0EFE21092
```

Then check the list against its signature.

```
gpg --keyid-format long --verify SHA256SUMS.gpg SHA256SUMS
```

In our lab the answer was "Good signature" from the Ubuntu CD Image Automatic Signing Key, followed by a warning that the key "is not certified with a trusted signature". That warning frightens people, and it should not. It only means you have never personally vouched for that key. What matters is that the fingerprint of the key matches the one Ubuntu prints on its verification page, `8439 38DF 228D 22F7 B374 2BC0 D94A A3F0 EFE2 1092` (Canonical, ubuntu.com) [5]. Ours did.

Once both checks pass, you can say something precise about the file in front of you. It is complete, and it is the one Ubuntu signed. That is a far stronger statement than "I got it from a link that looked official".

## Why Bother?

A beginner may ask whether this is paranoia. I see it differently. A boot image runs before anything else on the computer, with full control over the disk. If you would not install a random program from a chat group, you should not write a random operating system onto a stick either.

There is also a purely practical gain. When a stick refuses to boot, a cut-off download is one of the first suspects, and one command rules it out before you have written anything. That saves an evening of chasing the wrong problem.

## Exercises

Do these before the next lesson. They take about fifteen minutes.

1. Write one sentence into a file and print its fingerprint with `sha256sum`.
2. Add a single full stop to the sentence and print the fingerprint again. Compare the two lines.
3. Download `SHA256SUMS` from releases.ubuntu.com for 26.04.1 and find the line for the desktop image.
4. If you already have it, run the check with `--ignore-missing`. On Windows, use `Get-FileHash` and compare by eye.
5. Fetch the keys with `gpg`, verify the list, and compare the key fingerprint with the one on Ubuntu's page.

`sha256sum` only reads a file. It never changes it, so none of these steps can hurt anything.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. The check says `FAILED`. What do you do?
   <details><summary>Answer</summary>Delete the file and download it again. Most often the download was cut off. Never install from a file that failed.</details>
2. A stranger gives you an image and a list of fingerprints that matches it. Is the image safe?
   <details><summary>Answer</summary>No. The stranger may have made both. Take the list from Ubuntu itself, or check the signature of the list with gpg.</details>
3. gpg says "Good signature" and then warns that the key is not certified. Has the check failed?
   <details><summary>Answer</summary>No. The warning only says you have not signed that key yourself. Compare the key fingerprint with the one on Ubuntu's verification page.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The next lesson writes the checked image onto a stick with Ventoy. First check, then write.

## References

1. Canonical, 23 April 2026, "Ubuntu 26.04 LTS release notes," Ubuntu documentation, https://documentation.ubuntu.com/release-notes/26.04/. Accessed 20 December 2026.
2. Canonical, 2026, "Ubuntu 26.04.1 LTS (Resolute Raccoon)," releases.ubuntu.com, https://releases.ubuntu.com/26.04.1/. Accessed 20 December 2026.
3. NIST, August 2015, "FIPS PUB 180-4: Secure Hash Standard (SHS)," National Institute of Standards and Technology, https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.180-4.pdf. Accessed 21 December 2026.
4. GNU coreutils, "sha256sum(1): compute and check SHA256 message digest," Ubuntu manual pages, https://manpages.ubuntu.com/manpages/noble/man1/sha256sum.1.html. Accessed 21 December 2026.
5. Canonical, "How to verify your Ubuntu download," Ubuntu tutorials, https://ubuntu.com/tutorials/how-to-verify-ubuntu. Accessed 20 December 2026.
6. Microsoft, 12 December 2022, "Get-FileHash," Microsoft Learn, https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/get-filehash?view=powershell-7.6. Accessed 20 December 2026.
7. Canonical, 2026, "Ubuntu release cycle," ubuntu.com, https://ubuntu.com/about/release-cycle. Accessed 20 December 2026.

*Dedicated to my late mentor Rahim Ali.*
