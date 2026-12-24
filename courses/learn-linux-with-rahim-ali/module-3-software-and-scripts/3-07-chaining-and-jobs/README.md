# 3.7 Chaining commands and jobs

*Run one thing after another, or many at once*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## One after another

So far we typed one command and waited. One line can hold several. A semicolon runs them in order, whatever happens. ls failed, and echo ran all the same. How does the shell know that ls failed? Every command leaves a number behind. Two means an error. A command that worked leaves zero. Every command ends with a number, and zero means it worked.

## Only if it worked

Two ampersands read that number. The second command runs only if the first one worked. No after this time. Two bars do the opposite. The second runs only if the first failed. A chain stops at its first failure. Make a folder, copy a file into it, and say so, but only if each step worked. Rahim used it to install software. Update the list of packages, and install only when that worked.

That makes four joins. The last one, a single ampersand, sends a command to run behind.

**Four ways to join commands**

| You type | What happens |
|---|---|
| a ; b | b runs anyway |
| a && b | b runs only if a worked |
| a \|\| b | b runs only if a failed |
| a & | a runs behind, the prompt comes back at once |

## Jobs

Some tasks run for hours. Sleep waits a number of seconds, so it stands in for a long task here. Start two of them behind. Each gets a job number in brackets and a process number. jobs lists them. A job can be in one of these states.

![jobs](images/jobs-5.png)

Now start one in front. The prompt does not come back. Control and Z pauses it. Stopped. It still sits in memory, but it is not running. The command bg lets it go on in the background. All three are running and the prompt is ours.

## Front and end

kill with a percent sign and a job number ends that job. fg brings a job back to the front. The prompt waits again, and Control and C ends it. From behind to the front, and from either one to the end. Stop the last one, and the list is empty. A whole chain can go behind too. The shell tells you when it is done. Output from a job behind lands in the middle of whatever you are typing, so send it to a file when it matters. The keys and commands for jobs.

**Keys and commands for jobs**

| You type | What it does |
|---|---|
| Ctrl+C | ends the program in front |
| Ctrl+Z | pauses it |
| jobs | lists the jobs of this shell |
| bg | lets a paused job go on behind |
| fg %2 | brings job 2 to the front |
| kill %1 | ends job 1 |

## What jobs does not show

One warning about jobs before you rely on it.

## Your turn

Now try it yourself. Chain, fail on purpose, and move jobs between front and behind.

A short check. ls slash nosuch, two ampersands, echo found. What do you see?

Only the error. ls failed, so echo never ran. You paused a long copy with Control and Z. How does it go on while you keep typing?

bg. It resumes behind, and the prompt stays yours. Two ampersands for steps that depend on each other, one for work that can wait. Next, we make the shell our own.

## Your turn

1. Make a folder and copy a file into it, in one line that stops at the first failure.
2. Print a message only when a folder is missing.
3. Start two long sleeps behind, then list them.
4. Pause a sleep with Ctrl+Z and let it go on behind.
5. Bring one job to the front and end it, then end the other.

## Check yourself

1. What do you see?

   - found
   - the error, then found
   - only the error
   - nothing at all

   <details><summary>Answer</summary>only the error. The listing failed, so && skips the echo.</details>

2. You paused a long copy with Ctrl+Z. How does it go on while you keep typing?

   - fg
   - bg
   - jobs
   - Ctrl+C

   <details><summary>Answer</summary>bg. bg resumes it behind. fg would take the prompt away.</details>

## Sources

- his manual 2.3 Command Listing and 2.4 Job Control; bash manual: Lists of Commands, Job Control
