# From the Plan to the Lessons Learned

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 9](../README.md). Goes with lessons [9.1](../9-01-what-an-incident-is/), [9.2](../9-02-the-order-of-work/) and [9.3](../9-03-managing-an-incident/).

Rahim opened his incident response programme with three sessions, on what an incident is, on the process around it and on
managing one while it runs. The lessons of Module 9 follow them. This reading puts every point of those sessions in one place,
in our own words, with the parts the videos only touch on written out in full.

## Event or Incident

Every computer produces events all day, such as a login, a file saved, a connection refused by the firewall. Most of them mean
nothing. An incident is an event, or a run of events, that breaks or threatens the security of a system, which means its
confidentiality (someone reads what they should not), its integrity (someone changes what they should not) or its
availability (the people who need it cannot reach it). A failed login is an event. Two thousand failed logins against one
account in ten minutes, followed by a success, are an incident.

Rahim grouped incidents into seven kinds, and almost every real case fits one or two of them:

- unauthorised access to a system or to data;
- malicious code, such as a virus, a worm, a trojan or ransomware;
- denial of service, where a service is flooded or crashed until nobody can use it;
- misuse by someone who has access, for instance an employee copying the customer list before leaving;
- data theft or leakage, such as a database read out through a flaw in a web form;
- loss or theft of equipment that holds data, a laptop left in a taxi;
- attempts that failed but show someone is trying, such as a scan of every port of a server.

The first hour of any incident is spent on a handful of questions. What happened, and how do we know? When did it start, and is
it still going on? Which systems and which data are touched? Who has been told? What must be kept as evidence before anyone
changes anything? A team that cannot answer them quickly is guessing.

## Plan, Policy, Procedure, Playbook

These four words are often used as if they meant the same thing, and they do not.

A policy is the short statement of management that incident response exists, who owns it, what counts as an incident and
what powers the team has, for instance to take a server off the network without asking its owner first. The plan turns the
policy into an organisation, covering the team and its roles, how incidents are reported and classified, who is told at which level,
which outside parties are involved, and how the team is trained and tested. Procedures are the step-by-step instructions for
recurring work, such as how to take a memory image or how to reset every password of a department. A playbook is a procedure
for one kind of incident from start to finish, ransomware on a file server or a phishing mail sent to everyone, written so
that a tired person at three in the morning can follow it.

## The Team

An incident response team, often called a CSIRT (computer security incident response team), has a few roles that appear in
every size of organisation:

- a manager or coordinator, who runs the incident, decides priorities and speaks for the team;
- analysts and investigators, who collect and examine the evidence;
- the system and network administrators of the affected systems, who know what normal looks like;
- on call when needed, the legal adviser, the press or communications officer, human resources (when an employee is
  involved) and senior management, who decide what only they can decide, such as paying, notifying or going to the police.

The first group works every incident. The second is the extended team, called in by the coordinator when a case needs it.

Teams are built in three ways. A central team serves the whole organisation from one place. A distributed team has groups in
each site or division, with one of them coordinating. An outsourced team, or a retainer with a specialist firm, is common for
smaller organisations, which keep a contact and a contract rather than staff. Many organisations mix them, with an inside
coordinator and an outside firm for forensics.

Apart from responding, a team usually offers other services, such as watching alerts, scanning for weaknesses, giving advice
on new systems and training users. National and sector CERTs (computer emergency response teams) do the same for a country or
an industry, collect reports and pass warnings on, and are often the outside party a team talks to first.

## Classes and Priorities

Not every incident deserves the same speed. A simple classification of high, moderate and low lets the team say in one word
how urgent a case is. What decides the class is easier to judge with three questions, which the NIST guide of 2012 used and
which still work well:

- functional impact, namely how much of the organisation's work stops, from none to critical systems down;
- information impact, namely whether data was read, changed or taken, and whose (personal data, trade secrets, classified
  information);
- recoverability, namely whether the damage can be undone, how long it will take and whether outside help is needed.

A defaced web page with no data behind it, restored from a backup in ten minutes, is low. A database of customers' cards copied
to an unknown address is high, even if every system still runs.

## The Life Cycle

NIST described incident response in 2012 as four phases that run in a circle, namely preparation; detection and analysis;
containment, eradication and recovery; and post-incident activity, whose lessons feed the next preparation. The SANS
Institute splits the same work into six steps, remembered as PICERL, for preparation, identification, containment, eradication,
recovery and lessons learned. The two say the same thing, SANS cutting the middle phase into three.

In April 2025 NIST replaced its guide with SP 800-61 Revision 3, which places incident response inside the six functions of
its Cybersecurity Framework 2.0. Govern, Identify and Protect are the preparation; Detect, Respond and Recover are the response
itself; improvement runs through all of them. Lesson 9.2 maps the old phases onto the new functions. Both pictures are worth
knowing, since many organisations still write their plans in the four phases.

## Know What Normal Looks Like

A user says the server is slow and must be hacked. You can only answer that if you know how fast the server is on an ordinary
day. Before any incident, a team needs a profile of each important system (what runs on it, who logs in, how busy it usually
is), a baseline of the network (which machines talk to which, how much, on which ports), a policy for how long logs are kept,
and the same clock on every system, so that the times in different logs can be put side by side.

## Scoping and Triage

The first look at a report decides whether the investigation starts well. If the only sign is a slow computer and a worried
user, start with ordinary troubleshooting, not with a security responder. Operations and security have to agree on this, or
the security team spends its days on support tickets and the real incident waits. Ask how often the problem happens. If it is
not happening now, set the machine up to record what you need when it comes back, rather than looking at a quiet system.

## Running the Incident

While an incident runs, the coordinator keeps a list of every task with its owner, its expected time and its expected result,
and every step goes into a log that becomes part of the record. A ticket system, the incident module of a SIEM (lesson 11.5)
or a shared notebook with times will do, as long as everyone writes into the same place.

More data is not a better investigation. Every source you collect has to be read and correlated, and a mountain of logs can
lead you away from the cause rather than towards it. Collect what answers the questions you have, then ask the next question.

Detection is partly machines and partly people. A detection system knows the patterns of known attacks and can learn what is
unusual for your network, but users who know what a strange mail or a strange pop-up looks like, and who report it at once,
catch what the machines miss. Collecting data from users' machines has to stay within the company's policy and the law, and if
the case may end in court, every piece must be collected so that its integrity can be shown (lesson 10.3).

A single log rarely proves an attack. In a typical case the endpoint protection reports a file it did not like, the
operating system log shows that the same account then logged in on two other machines, the server logs show a large export,
and the firewall shows that export leaving for an address abroad. Each piece alone is an oddity; together they tell the
story, and the record of what the malware did on the first machine (the files it dropped, the processes it started, with
their times) is the search key for finding every other machine it reached.

## Containment

Containment stops the damage from growing while you work out what happened. Four ways are common, from the simplest to the
hardest:

- physical, unplugging the network cable or switching off the Wi-Fi of the machine;
- network, moving the machine into a quarantine network or blocking its address at the switch;
- perimeter, blocking an outside address, domain or port at the firewall or the proxy for the whole organisation;
- virtual, isolating a virtual machine or a container, taking a snapshot first.

Choosing one is a trade between several things, such as how much damage continues while you wait, the evidence you need (switching a
machine off destroys its memory), the service the business needs to keep, the time and people a strategy takes, and how long
it has to hold. SANS splits containment into a short-term step that stops the spread now, a backup or image of the affected
systems for the investigation, and long-term containment, a temporary fix that lets the business run while the real cleanup is
prepared. Only then come eradication, which removes the cause, and recovery, which brings the systems back (lesson 10.5).

## Telling Others

Some parties have to be told, and some are better told early, among them management, the legal adviser, the data protection officer if
personal data is touched, regulators where the law requires it (under the GDPR in Europe, within 72 hours of becoming aware of
a personal data breach, unless the breach is unlikely to put people at risk), the customers or people affected, the police
where a crime is involved, the internet provider or the national CERT for help with outside addresses, and vendors whose
product is at fault. The plan should say who decides each of these and who speaks. Information shared with outsiders is
shared deliberately, through one channel, so that the attacker does not learn from the press what the team knows.

## Lessons Learned

When an incident is closed, it is written up in full, with the timeline, every step taken, what each step found and how the problem
was finally solved. That record is the material for the lessons-learned meeting, held within days while memories are fresh.
Useful questions for it include these:

- Who noticed the incident first, a person or a system, and how long after it began?
- Was it given the right priority?
- Was the first assessment right, and was the analysis done properly?
- Was containment quick enough, and did it hold?
- Which hashes, addresses and accounts were involved, and are they now blocked everywhere?
- Was personal data touched, and were the right people told in time?
- What should change in the plan, the tools or the training?

Over many incidents, a few numbers show whether the team is getting better, such as the time from the start of an incident to its
detection, the time from detection to containment, the number of incidents per class, and how many came back because the cause
was not removed.

## Keeping the Record

Evidence and records are kept after the case closes, for as long as a court case, an insurance claim, a regulator or the
organisation's own retention rules may need them. Decide this in the plan, label what is kept with its case number, and
destroy it on schedule when the time has passed (lesson 10.5).

## Sources

- NIST SP 800-61 Revision 3, Incident Response Recommendations and Considerations for Cybersecurity Risk Management, April 2025.
- NIST SP 800-61 Revision 2, Computer Security Incident Handling Guide, August 2012 (withdrawn), for the four phases and the
  impact categories.
- NIST Cybersecurity Framework 2.0, February 2024.
- Regulation (EU) 2016/679 (GDPR), Article 33, on notifying a personal data breach.
