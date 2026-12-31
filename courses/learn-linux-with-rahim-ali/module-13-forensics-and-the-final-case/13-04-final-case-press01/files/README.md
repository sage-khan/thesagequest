# Files for the final case, press01

Part of lesson [13.4](../README.md). With these you can stage the same break-in on your own practice machine and investigate it
yourself before you watch how we did it.

| File | What it does |
|---|---|
| `build-press01.sh` | makes your machine into press01 and breaks into it, in about two minutes |
| `attacker-actions.sh` | what the attacker ran as root. It is the answer, so read it only after your report |
| `clean-press01.sh` | takes everything away again |

1. Take a snapshot of your practice machine first ([lab set-up](../../../lab-setup.md)).
2. Copy the three files into one folder on the machine and run `sudo bash build-press01.sh`. It needs the internet once, to install
   a few packages.
3. Investigate in the order of the lesson, namely who got in, what they left and what left the machine. Write down every command and its time.
4. Write the report as lesson 12.3 shows, then compare it with the lesson and with `attacker-actions.sh`.
5. Run `sudo bash clean-press01.sh`, or go back to the snapshot.

The scripts are meant for a clean machine set up as in the lab set-up. If the build stops part way, for example because a
package could not be downloaded, go back to the snapshot and run it again rather than on top of a half-built press01.

Every address in the case comes from the ranges kept for documentation (RFC 5737) and lives on a dummy interface of your own machine,
so nothing is sent anywhere. The script makes a second root account and a root shell for anyone, so never run it on a machine you
use for anything else.
