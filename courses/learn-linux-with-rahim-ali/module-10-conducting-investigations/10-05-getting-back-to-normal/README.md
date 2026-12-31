# 10.5 Getting back to normal

*Contain, clean, recover, and wipe before reuse*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 10](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Evidence first

Getting back to normal starts only when the evidence is safe. Rahim checked four things first.

**Before anything is cleaned, the evidence is safe**

1. The memory.
2. The page or swap files.
3. The disks, as images with hashes.
4. Photographs of the machine and its labels.

## Contain, remove, recover

Then the incident is contained. The NIST guide weighs six things.

**NIST: choosing how to contain**

| Weigh | For example |
|---|---|
| the damage still possible | data leaving right now |
| the evidence needed | memory that a reboot would lose |
| services people depend on | the shop's website |
| time and people needed | two hours, one administrator |
| how complete it is | one machine cut off, or the whole network |
| how long it must last | four hours, two weeks, for good |

And it asks you to decide them early.

> **Decide these for each kind of incident before it happens**  
> NIST asks for a written containment strategy per major incident type. Lesson 9.2's playbook is where it goes.

Next comes eradication.

**Eradication: removing the incident**

1. Delete what the attacker left.
2. Disable the accounts they used.
3. Fix every weakness they used to get in.
4. Find every machine that was touched, not only the first.

Then recovery, with tools you already know.

**Recovery: back to normal operation**

| Action | Lesson |
|---|---|
| restore from a clean, checked backup | 8.6 |
| or rebuild from scratch | Part 1 |
| install the missing updates | 8.5 |
| change the passwords and keys | 5.6 |
| tighten the firewall | 8.5 |
| log and watch more closely for a while | 4.7, 8.5 |

A restore is checked before it is trusted.

![As in lesson 8.6, the backup is restored into a test database first. Its order count matches the live one.](images/final-03-restore.png)

*As in lesson 8.6, the backup is restored into a test database first. Its order count matches the live one.*

And watching does not stop at the restore.

> **A system that was broken into once is often attacked again**  
> NIST SP 800-61 Rev. 2, 2012, withdrawn in April 2025. That is why closer logging and watching are part of recovery, not an extra.

Big incidents are fixed in phases.

> **Quick changes worth a lot come first. Long changes follow**  
> NIST expects days to weeks for the first phase, and for large incidents recovery may take months.

## Wiping the drive

One step remains.

> **Rahim's last step was to wipe the evidence drive before it is used again**  
> Old data from one case must never mix with the next. He did it in a Windows tool; Linux needs one command, and a check.

NIST names three levels.

**NIST SP 800-88: three levels**

| Level | What it does | The drive |
|---|---|---|
| clear | overwrite with normal write commands | reusable |
| purge | the device's own sanitise or crypto-erase command | reusable |
| destroy | shred, pulverise, melt, burn to ash | gone |

An old habit has changed.

> **Many overwrite passes were once the habit. For clear on a hard disk, NIST asked for at least one pass**  
> Revision 1 (2014) asks for one pass of a fixed value such as zeros. In Revision 2 (2025), runs of up to 39 passes belong to the past.

And flash is different.

> **On SSDs and USB sticks, overwriting cannot reach every cell**  
> Spare cells and wear levelling hide old copies. Use the device's purge command, or destroy it.

In the lab, we wipe a small drive.

![In the lab, a 64 MB drive, attached as a loop device, is filled with zeros.](images/image-12-wipe.png)

*In the lab, a 64 MB drive, attached as a loop device, is filled with zeros.*

And check it.

![hexdump shows one line of zeros and a star, meaning everything after is the same. cmp against zeros over the whole length finds all zeros.](images/image-13-verify.png)

*hexdump shows one line of zeros and a star, meaning everything after is the same. cmp against zeros over the whole length finds all zeros.*

The check is part of the job.

> **A wipe without a check is a hope. Verify, and write it down**  
> NIST asks for a certificate per drive with the make, model, serial number, method, tool and version, how it was checked, by whom, and the date.

Evidence first, then clean, restore, check, and wipe with proof. Next, the computer system as an investigator sees it.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. For the print shop of lesson 8.6, write a containment choice using NIST's six criteria.
2. Write the recovery steps, in order, with the lesson for each.
3. Wipe a small loop device with zeros, verify it, and write the record.

## Check yourself

1. Why not just overwrite an SSD to clean it?

   - it is too slow
   - spare cells and wear levelling hide old copies
   - SSDs cannot be written
   - it voids the warranty

   <details><summary>Answer</summary>spare cells and wear levelling hide old copies. Use the device's purge command, or destroy it.</details>

2. After recovery, why log more closely for a while?

   - to fill the disk
   - systems attacked once are often attacked again
   - the law says so
   - to test the logs

   <details><summary>Answer</summary>systems attacked once are often attacked again. NIST's reason in SP 800-61.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [Evidence, from the first look to a clean machine](../reading/evidence-from-scene-to-clean-machine.md) (reading)

## Sources

- NIST SP 800-61 Rev. 2 (2012), 3.3.1 and 3.3.4
- NIST SP 800-88 Rev. 2, Guidelines for Media Sanitization (September 2025)
- Rahim's incident response programme, session 2.4

---

Previous: [10.4 First steps of malware analysis](../../module-10-conducting-investigations/10-04-first-steps-of-malware-analysis/) · Next: [10.6 The computer system for an investigator](../../module-10-conducting-investigations/10-06-the-computer-system-for-an-investigator/)
