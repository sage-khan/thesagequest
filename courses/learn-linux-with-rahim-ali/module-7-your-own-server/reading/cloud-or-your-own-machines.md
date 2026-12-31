# The Cloud or Your Own Machines

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 7](../README.md). Goes with lesson [7.5](../7-05-servers-in-the-browser-and-in-the-cloud/).

Lesson 7.5 rents a server in the cloud and builds on it. Rahim's manual asked the question before it, which is when the cloud is
the right place at all, and this reading answers it.

## What You Rent

Cloud services are sold at three levels. With infrastructure as a service (IaaS) you rent virtual machines, disks and networks,
and you run everything on them yourself, the operating system included; a VPS or an EC2 instance is this. With platform as a
service (PaaS) the provider runs the operating system and the runtime, and you bring your application and its data. With software
as a service (SaaS) you use a finished application, such as webmail, and manage only your accounts and data. The further up you
go, the less you administer and the less you control.

Who is responsible for what follows the same line. The provider always secures the buildings, the hardware and the layer it runs
for you. You always remain responsible for your data, your accounts and who may log in. On IaaS that also means patching the
operating system, closing ports and keeping backups, which is everything Modules 2 to 6 taught.

## On Premises

Running your own machines, on premises, means buying them, housing them with power and cooling, and paying people to look after
them. In return the data stays where you can see it, the cost is known in advance, and nothing depends on a provider's prices or
its account rules.

## Choosing

The cloud tends to be the better choice when demand changes a lot (a shop before a holiday, a course launch), when you need to
start quickly without buying hardware, when the service has to be close to users in several countries, or when a small team
cannot run a machine room. Your own machines tend to win when the load is steady and high for years, when the law or a contract
requires the data to stay in a given place or under your direct control, when the machines must work without the internet, as in
a factory or on a ship, or when the bill for moving data out of a cloud would be large.

Many organisations end up with both, keeping steady work at home and renting for peaks, tests and backups in another place. The
cost model is the part people underestimate. A cloud bill grows with every hour a machine runs and every gigabyte sent out, so set
a budget alert with the provider before you start anything, as Rahim's cloud case study asks, and delete what you no longer use.

## Sources

- NIST SP 800-145, The NIST Definition of Cloud Computing, September 2011.
- Amazon Web Services, Shared Responsibility Model, aws.amazon.com/compliance/shared-responsibility-model.
