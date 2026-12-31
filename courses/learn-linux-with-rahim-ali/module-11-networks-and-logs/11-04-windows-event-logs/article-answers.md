# 11.4 Windows event logs, read on Linux, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps use DeepBlueCLI's sample logs, which we did not download to our laptop, so they describe what the lesson found in them.

1. `pip install python-evtx` in a virtual environment, or `sudo apt install python3-evtx` where the package exists, then `evtx_dump.py password-spray.evtx > spray.xml`.
2. `grep -o '<EventID[^<]*' spray.xml | cut -d'>' -f2 | sort | uniq -c` showed one 1102 and 294 of 4648. The 1102 stands out, since it means the Security log was cleared. In the other samples the odd ones were 3,561 of 4625 in the guessing log, one 4720 in the new-user log and two 7045 in the psexec log.
3. In the guessing sample all 3,561 failures were logon type 3, from the network, all from 192.168.198.149, and 3,560 of them for Administrator. The first was at 2016-09-19 16:50:06, the last at 16:52:49.
4. From 16:50:06 to 16:52:49 is 163 seconds, and 3,561 divided by 163 is about 22 guesses a second. No person types that fast.
5. A 4624 from the same address for Administrator after the failures would show a success, followed perhaps by a 4672 for special privileges, and then whatever the account did, such as a 7045 for a new service or a 4720 for a new account. The samples hold no 4624, so from them alone you cannot tell.
