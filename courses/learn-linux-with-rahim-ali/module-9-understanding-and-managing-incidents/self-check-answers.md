# Self-check: answers

Part of [Learn Linux with Rahim Ali](../README.md), [Module 9](./README.md).

For the questions in [the self-check](self-check.md). The lesson named after each answer is where the point is taught.

1. **a.** The coordinator and the analysts work every incident. Lawyers, press officers and managers are called in when a case
   needs them, which makes them the extended team. Lessons 9.2 and 9.3.
2. **False.** A team that has to buy its tools during an incident loses the first hours, and the first hours decide how much is
   lost. The tools, a clean machine to analyse on and the people to call are made ready beforehand, which is what the
   preparation phase is for. Lesson 9.2.
3. **d.** Pulling a cable or blocking at the edge is quick and easy to check. Cutting machines off while they keep running and share
   infrastructure with others is the hardest to do without gaps, and the easiest to get wrong. Lessons 9.3 and 10.1.
4. **c.** Reading the file breaks confidentiality, changing rows breaks integrity, and encrypting the server breaks availability.
   Lesson 9.1.
5. **d.** Identification, collection and analysis are the work. Appearing in court can follow from it, but it is not a step of the
   examination. Lessons 10.1 and 10.2.
6. **True.** That record is the chain of custody, and a gap in it is the first thing the other side will ask about. Lesson 10.2.
7. **Yes.** Choosing in advance what you look for, here one address and one hour, is a filtered review. Its risk is missing what you
   did not think to filter for. Lessons 11.3 and 11.5.
8. **True.** Wireshark can resolve addresses to names from the DNS traffic in the capture or by asking a DNS server. Turn it on only
   when you need it, because the lookups themselves leave your machine. Lesson 11.2.
9. **d.** Running processes, open connections and typed commands live in memory and are gone when the power goes. Lessons 10.2 and
   10.9.
10. **c.** Owner, parent and linked addresses are part of reading the connections. Looking for a rootkit that hides processes is a
    check of its own. Lesson 10.9, and lesson 10.4 for rootkits.
11. **False.** Those files may be the malware itself. Save them only on an isolated analysis machine, and never open them on your own
    computer. Lesson 10.4.
12. **d.** A hex view, email recovery and file details are standard in forensic suites, Autopsy included. Lesson 13.2.
13. **c.** The SYSTEM hive keeps the devices that were connected, and the SetupAPI log gives the time of the first connection.
    Lesson 12.4.
14. **c.** SYSTEM, SAM, SECURITY, SOFTWARE and each user's NTUSER.DAT are hives. There is no STORAGE hive. Lesson 12.4.
15. **True.** Logs kept routinely, close to the event and in the same way every time are much easier to trust than logs collected only
    once trouble started. Lesson 11.3.
16. **b.** A SIEM collects, keeps, searches and alerts. Repairing a machine is the work of people, or of a separate automation system
    that someone set up for it. Lesson 11.5.
17. **b.** An intruder who gets root on one machine can erase its logs there, but not the copies already sent to another
    machine. Lesson 11.5.
18. **False.** The board needs the impact and the decisions, the technical team needs the timeline and the indicators, and a
    regulator needs what the law asks for. Write for each reader. Lesson 12.3.
19. **False.** The root cause is the part that stops the next incident, so it belongs in the incident report. Lesson 12.3.
20. **d.** A forensic report names the examiner and the qualifications that matter for the case, not a full CV. Tools, exhibits and
    marked opinions all belong in it. Lesson 12.3.
