# Clean Up, Then Prove It

*An article to go with lesson 10.5 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Nobody cleans a machine before the evidence is safe. Rahim opened this session with that order and closed it with a step most courses skip, wiping the evidence drive before it goes back on the shelf. He did the wipe in Eraser, a Windows tool, on a 2 TB drive. In between sit the three jobs that end an incident, containing it, removing it and recovering from it. This article follows his order on our lab machine, Ubuntu 26.04.1, and checks each step against NIST.

## Evidence Comes First

Before anything is changed, Rahim checked four things.

1. The memory is captured.
2. The page or swap files are kept.
3. The disks are imaged, with hashes, as in lesson 10.3.
4. The machine and its labels are photographed.

Only then does the clean-up begin. Once a disk is wiped or a server rebuilt, nothing on it can be collected again.

## Containing It

NIST's incident handling guide of 2012 says containment "provides time for developing a tailored remediation strategy," and it asks for planning ahead. "Organizations should create separate containment strategies for each major incident type, with criteria documented clearly to facilitate decision-making" (Cichonski et al. 2012) [1]. That revision was withdrawn on 3 April 2025, when Revision 3 replaced it, yet its list of criteria is still the clearest I know. These are its six, with an example for each.

| What to weigh | For example |
|---|---|
| potential damage to and theft of resources | data leaving right now |
| need for evidence preservation | memory that a reboot would lose |
| service availability | the shop's website |
| time and resources needed | two hours, one administrator |
| effectiveness of the strategy | one machine cut off, or the whole network |
| duration of the solution | four hours, two weeks, or for good |

The last row comes almost word for word from the guide, which speaks of an "emergency workaround to be removed in four hours, temporary workaround to be removed in two weeks, permanent solution" [1]. Each of these choices goes into the playbook of lesson 9.2, written before the day it is needed.

## Removing It

Eradication, in the guide's words, means "deleting malware and disabling breached user accounts, as well as identifying and mitigating all vulnerabilities that were exploited" [1]. It adds a sentence that saves many teams from a second incident. "During eradication, it is important to identify all affected hosts within the organization so that they can be remediated." The first machine found is rarely the only one.

## Recovering

Recovery brings systems back to normal and checks that they work. The guide lists the usual actions, and every one of them is a lesson we have already done.

| Action | Lesson |
|---|---|
| restore from a clean backup | 8.6 |
| or rebuild from scratch | Part 1 |
| install the missing updates | 8.5 |
| change the passwords and keys | 5.6 |
| tighten the firewall | 8.5 |
| log and watch more closely for a while | 4.7, 8.5 |

A restore is tested before anyone trusts it. In lesson 8.6 we restored the print shop's backup into a test database first and counted its orders against the live one.

```
sudo mariadb -e 'SELECT (SELECT COUNT(*) FROM shop.orders) AS live, (SELECT COUNT(*) FROM restoretest.orders) AS restored'
```

Both columns said 3. The last row of the table above is there for a reason the guide states plainly. "Once a resource is successfully attacked, it is often attacked again, or other resources within the organization are attacked in a similar manner" [1]. So closer logging belongs to recovery itself.

Large incidents are fixed in phases. NIST wants the early phases to bring "relatively quick (days to weeks) high value changes," and it warns that "for large-scale incidents, recovery may take months" [1]. Quick changes worth a lot come first, and the infrastructure work follows.

## Wiping the Evidence Drive

Rahim's last step was the evidence drive itself. Old data from one case must never leak into the next, so a drive that held an image is wiped before it is used again.

NIST's media guide was revised in September 2025, and Revision 2 replaced Revision 1 of 2014. It names three methods (Chandramouli and Hibbard 2025) [2].

| Method | What it does | The drive afterwards |
|---|---|---|
| clear | overwrites through the normal read and write commands | reusable |
| purge | uses the device's own sanitize, block erase or cryptographic erase commands | reusable |
| destroy | shred, pulverize, melt, incinerate | gone |

Purge makes "the recovery of target data infeasible using state-of-the-art laboratory techniques," and the guide prefers it. "When possible, the purge sanitization method should be used instead of the clear sanitization method" [2].

Many of us learned to overwrite a disk again and again. The new revision tells that story in the past tense. "In the past, hard drives were often erased using multiple overwrite passes ... The number of passes ranged from a single pass to as high as 39" [2]. Its list of changes says "the 'clear' method was clarified such that multi-pass overwrite is not needed." Revision 1 had already set the floor for hard disks, "at least one pass of writes with a fixed data value, such as all zeros" (Kissel et al. 2014) [3].

Flash is a different animal. Devices "that contain spare cells and perform wear levelling make it infeasible for a user to sanitize all previous data using this approach," because they cannot address every area that once held data [2]. On an SSD or a USB stick, an overwrite leaves old copies the user cannot reach, so the device's purge command or destruction is the answer.

## The Wipe in the Lab

Our evidence drive is the second image from lesson 10.3, a 64 MiB file, attached as a loop device and filled with zeros.

```
W=$(sudo losetup -f --show ~/case/image2.dd); sudo dd if=/dev/zero of=$W bs=4M count=16 status=none; sync; echo wiped $W
```

It answered "wiped /dev/loop20." Sixteen blocks of 4 MiB cover all 64 MiB. Then the check.

```
sudo hexdump -C $W | head -3; sudo cmp -n 67108864 $W /dev/zero && echo all zeros; sudo losetup -d $W; unset W
```

hexdump printed one line of zeros at offset 00000000, then a star, then 04000000. The star is hexdump's shorthand, since without -v "any number of groups of output lines which would be identical to the immediately preceding group of output lines ... are replaced with a line comprised of a single asterisk" (util-linux, hexdump(1)) [4]. The final offset, 0x04000000, is 67,108,864 bytes. cmp, which will "compare two files byte by byte," read the same 67,108,864 bytes against /dev/zero, since -n sets the limit to "compare at most LIMIT bytes" (GNU diffutils, cmp(1)) [5]. It printed "all zeros."

A full read is easy on 64 MiB. Revision 2 is more relaxed about it than older habits. "Unless explicitly required by organizational policy, elaborate sampling of an ISM's contents (e.g., full or representative) after clear or purge sanitization techniques is not necessary" [2]. What it does ask is a check that the tool finished, with its errors looked at, and then a record. A certificate of sanitization "should be completed for each ISM that has been sanitized," and it names at least the following fields [2].

- manufacturer, model and serial number
- media type and where it came from
- the method, clear, purge or destroy, and the technique
- the tool used, including its version
- how it was verified
- who did it and who checked it, with position, date, location and signature

For a drive that holds evidence, I would still read the whole thing back when time allows. A wipe nobody checked is only a hope.

## Exercises

Allow forty minutes, in a virtual machine.

1. For the print shop of lesson 8.6, write a containment choice for a stolen password, using NIST's six criteria.
2. Write the recovery steps in order, with the lesson for each.
3. Make a 64 MiB file with truncate, attach it with losetup, and fill it with zeros using dd.
4. Check it with hexdump and cmp, then detach the loop device.
5. Fill in a certificate of sanitization for your file, field by field.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. Why is a plain overwrite not enough for an SSD?
   <details><summary>Answer</summary>Spare cells and wear levelling keep old copies the user cannot address. Use the device's purge command, or destroy it.</details>
2. Why does recovery include closer logging for a while?
   <details><summary>Answer</summary>A system that was attacked once is often attacked again, and so are others like it.</details>
3. How many overwrite passes does a clear of a hard disk need?
   <details><summary>Answer</summary>One pass of a fixed value, such as zeros. Multi-pass overwriting is past practice.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. Rahim's order holds from start to end. The evidence is safe before anything is touched, the clean-up follows a written plan, the restore is checked, and the evidence drive is wiped with a record of how. In the next lesson we look at the computer the way an investigator must, from the first instruction after power-on to the first sector of the disk.

## References

1. Cichonski et al. 2012, "Computer Security Incident Handling Guide," NIST SP 800-61 Revision 2, withdrawn 3 April 2025, sections 3.3.1 and 3.3.4, https://doi.org/10.6028/NIST.SP.800-61r2. Accessed 22 December 2026.
2. Chandramouli and Hibbard 2025, "Guidelines for Media Sanitization," NIST SP 800-88 Revision 2, September 2025, sections 3.1, 4.5 and 4.6 and Appendix D, https://doi.org/10.6028/NIST.SP.800-88r2. Accessed 22 December 2026.
3. Kissel et al. 2014, "Guidelines for Media Sanitization," NIST SP 800-88 Revision 1, December 2014, Appendix A, https://doi.org/10.6028/NIST.SP.800-88r1. Accessed 22 December 2026.
4. util-linux, "hexdump(1): display file contents in hexadecimal, decimal, octal, or ascii," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/hexdump.1.html. Accessed 28 December 2026.
5. GNU diffutils, "cmp(1): compare two files byte by byte," Linux manual page, Ubuntu 26.04, https://manpages.ubuntu.com/manpages/resolute/man1/cmp.1.html. Accessed 28 December 2026.

*Dedicated to my late mentor Rahim Ali.*
