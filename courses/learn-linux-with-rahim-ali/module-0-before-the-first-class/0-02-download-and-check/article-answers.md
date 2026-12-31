# 0.2 Download Ubuntu and check it, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran answers 1 and 2 on an Ubuntu 24.04 machine. The steps that need the 6 GB image describe what you should see.

1. ```
   echo "Linux is a kernel" > s.txt
   sha256sum s.txt
   ```

   One line comes back, 64 hexadecimal characters, two spaces and the name. Ours began `0986f6bb`.

2. With the full stop added, ours began `cde7228c`. The two lines share nothing you could spot, although only one character changed. That is the property the check relies on.

3. The list is at `https://releases.ubuntu.com/26.04.1/SHA256SUMS`. The line you want ends in `ubuntu-26.04.1-desktop-amd64.iso`, with a star in front of the name, which means the fingerprint was made in binary mode.

4. ```
   sha256sum --ignore-missing -c SHA256SUMS
   ```

   With the image in the same folder, the answer is the image name followed by `OK`. On Windows, `Get-FileHash .\ubuntu-26.04.1-desktop-amd64.iso` prints the fingerprint in capital letters; compare it with the line in `SHA256SUMS`, where the letters are small, which makes no difference.

5. ```
   gpg --keyid-format long --keyserver hkp://keyserver.ubuntu.com --recv-keys 0x46181433FBB75451 0xD94AA3F0EFE21092
   gpg --keyid-format long --verify SHA256SUMS.gpg SHA256SUMS
   ```

   You want "Good signature from Ubuntu CD Image Automatic Signing Key". The warning that the key is not certified with a trusted signature only means you have not signed the key yourself. Compare the fingerprint gpg prints, ending in `D94AA3F0EFE21092`, with the one on Ubuntu's page "How to verify your Ubuntu download".
