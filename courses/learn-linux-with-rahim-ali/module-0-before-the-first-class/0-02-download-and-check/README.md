# 0.2 Download Ubuntu and check it

*Which file to take, and how to prove that it is the right one*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## Which file

Before we can install Linux, we need the right file. And we want to be sure that it really is the right file. Take the version with the letters LTS. It means long-term support. At the end of 2026, this is 26.04.

**Which Ubuntu?**

|   | Take it when |
|---|---|
| 26.04 LTS | you want a computer that works. LTS means long-term support |
| 26.10 | you want the newest things and will upgrade again soon |
| Desktop image | you want windows, icons and a mouse. This is the one for us |
| Server image | you want only the command line, for a machine in a rack |

There is a newer one, but you would have to upgrade again soon. For a beginner that is extra work. And take the desktop image. The server image has no windows and no mouse, only a command line. Type the address yourself, ubuntu.com. Do not take the file from a forum, or from a friend's stick.

## The fingerprint

How do we know that the file arrived whole? We use a fingerprint. The computer reads the whole file and calculates one long number from it. We call this number a hash.

![hash](images/hash-2.png)

Let us try it with something small. Here is a letter with one sentence. The command is called sha256sum. After it comes the name of the file. This long line is the fingerprint. If you run it again, the answer is the same. It will be the same tomorrow, and on any other computer. Now we change very little. We make a copy, and in the copy the book goes to Lahore. Compare the two lines. Nothing looks alike any more. You cannot see from the number what was changed, but you can see that something was changed.

## A list of fingerprints

Nobody wants to compare sixty-four signs by eye. So we put the fingerprint into a list, and let the computer compare. -c means check. It reads the list, calculates again, and says OK. And if somebody touches the letter? We add one word at the end, and check again. Failed. The computer does not say what happened. It only says that this is not the file from the list.

## The real image

With Ubuntu it is the same. You download the image, and from the same page the list with the fingerprints.

**Three steps on Linux**

1. Download the image, and from the same page the file SHA256SUMS.
2. Open a terminal in the folder with both files.
3. Run sha256sum --ignore-missing -c SHA256SUMS. The answer must end in OK.

You go to the folder with both files, and you run the check. This is the real answer on our machine. The image has more than six gigabytes, so it takes a little while. Then it says OK.

![The real check on our machine. The image is whole. Ventoy was checked in the same way.](images/ventoy-03-checksums.png)

*The real check on our machine. The image is whole. Ventoy was checked in the same way.*

On Windows, PowerShell has a command for it. It prints the fingerprint, and you compare it with the line in the list.

**The same on Windows**

| In PowerShell | What you do |
|---|---|
| Get-FileHash .\ubuntu-26.04.1-desktop-amd64.iso | It prints one long line. SHA256 is the default |
| open SHA256SUMS in Notepad | Find the line with your file name, and compare |

One question stays open. Who wrote the list? For this, Ubuntu signs it. The fingerprint shows that the file is whole, and the signature shows that the list comes from Ubuntu.

![trust](images/trust-3.png)

You can check the signature too. First, gpg fetches the two signing keys of Ubuntu from its key server.

![gpg fetches the two signing keys of Ubuntu from the Ubuntu key server.](images/gpg-01-keys.png)

*gpg fetches the two signing keys of Ubuntu from the Ubuntu key server.*

Then it checks the list against its signature. Good signature, made with the image key of Ubuntu.

![Good signature: the list was signed with the image key of Ubuntu. The warning only says that you have not signed this key yourself. Compare the fingerprint with the one on the Ubuntu page.](images/gpg-02-verify.png)

*Good signature: the list was signed with the image key of Ubuntu. The warning only says that you have not signed this key yourself. Compare the fingerprint with the one on the Ubuntu page.*

The warning under it sounds worse than it is. It only says that you have not signed this key yourself. What counts is the fingerprint of the key. It must be the one that Ubuntu prints on its own page about checking a download.

## Your turn

Now I want you to write one sentence into a file and print its fingerprint. Add one full stop, and print it again. Then get the list from Ubuntu, and find your image in it.

## Check yourself

The check says failed. What do you do?

You delete the file and download it again. Most often the download was simply cut off. A stranger gives you an image, and a list that matches it. Is it safe?

No, not at all. The stranger may have made both. Take the list from the official Ubuntu website. So first check, and then write it to the stick. How to do that comes in the next lesson.

## Your turn

1. Write one sentence into a file, and print its fingerprint with sha256sum.
2. Add one full stop to the sentence. Print it again.
3. Download SHA256SUMS from releases.ubuntu.com for your version.
4. Find the line of the desktop image in it.
5. If you have the image already, check it.
6. Check the signature of the list with gpg.

## Check yourself

1. The check says FAILED. What do you do?

   - Install anyway, it is only a number
   - Delete the file and download it again
   - Rename the file
   - Change the number in the list

   <details><summary>Answer</summary>Delete the file and download it again. The file is not the one that Ubuntu made. Most often the download was cut off.</details>

2. A stranger gives you an image together with a list that matches it. Is it safe?

   - Yes, the fingerprint matches
   - No, the stranger may have made both
   - Yes, if the file is large

   <details><summary>Answer</summary>No, the stranger may have made both. Take the list from Ubuntu itself, or check the signature of the list.</details>

## Sources

- Ubuntu tutorial: How to verify your Ubuntu download
- releases.ubuntu.com, 26.04.1
- man sha256sum
- Microsoft: Get-FileHash
