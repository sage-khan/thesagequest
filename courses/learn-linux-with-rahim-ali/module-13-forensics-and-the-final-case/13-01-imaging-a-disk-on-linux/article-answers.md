# 13.1 Imaging a disk on Linux, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

dcfldd and ewfacquire were not installed on our laptop, and attaching a loop device needs root, so these answers describe what the lesson's virtual machine showed.

1. `truncate -s 64M ~/img-lab/disk.raw`, `mkfs.fat ~/img-lab/disk.raw`, copy a file or two onto it through a mount, then `L=$(sudo losetup -r -f --show ~/img-lab/disk.raw)`. `sudo blockdev --getro $L` prints 1 and `lsblk -o NAME,RO $L` shows RO 1.
2. `sudo dcfldd if=$L of=disk.dd hash=sha256 hashlog=dc.txt` copies and hashes in the same pass. `dc.txt` holds the SHA-256 of what was read.
3. `sudo ewfacquire -u -t disk -C LAB-01 -D 'practice disk' -E 1 -e analyst -N 'lesson 13.1' -d sha256 -c deflate:fast $L`, with your own case number, evidence number, examiner and notes. `-u` takes the defaults without asking further questions. The E01 is smaller than the raw copy, since it is compressed.
4. `ewfinfo disk.E01` shows the case details and the stored MD5 and SHA256. `ewfverify disk.E01` reads the image again and reports SUCCESS when the hashes still match. `sudo sha256sum $L disk.dd` gives the same SHA-256 as the one in the E01, so device, raw copy and E01 all agree.
5. `sudo ewfmount disk.E01 ewf` presents the image as one raw file, `ewf/ewf1`. `sudo sha256sum ewf/ewf1` matches the others, and `sudo umount ewf` lets it go. The E01 itself is never changed by mounting.
