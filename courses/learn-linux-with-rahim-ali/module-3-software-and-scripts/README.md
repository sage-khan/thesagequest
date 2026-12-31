# Module 3. Day four, first half: software and scripts

Part of [Learn Linux with Rahim Ali](../README.md). Take the lessons in this order, then the [module quiz](quiz.md).

| Lesson | Topic | Tasks | Quiz questions | Rahim on film |
|---|---|---|---|---|
| [3.1](3-01-packages-and-updates/) | Packages and why updates matter: `apt`, `dpkg`, `apt-cache`, `apt download` | 4 | 2 | 7.4 min |
| [3.2](3-02-variables/) | Shell scripts: variables, quotes, arithmetic, slices | 5 | 2 | 24.2 min |
| [3.3](3-03-input-and-conditions/) | Reading input and testing conditions: `read`, `readarray`, `[[ ]]` | 5 | 2 | 14.6 min |
| [3.4](3-04-case-loops-functions/) | Case, loops and functions | 5 | 2 | 8.7 min |
| [3.5](3-05-running-your-own-scripts/) | Running your own scripts: `chmod u+x`, `/usr/local/bin`, `PATH` | 5 | 2 | 7.7 min |
| [3.6](3-06-text-tools/) | Text tools: `grep`, `cut`, `sort`, `uniq`, `sed`, `awk`, `tr`, regular expressions | 5 | 2 |  |
| [3.7](3-07-chaining-and-jobs/) | Chaining commands and jobs: `;` `&&` `\|\|`, `&`, `jobs`, `fg` | 5 | 2 |  |
| [3.8](3-08-make-the-shell-your-own/) | Make the shell your own: `.bashrc`, aliases, history | 5 | 2 |  |
| [3.9](3-09-finding-files/) | Finding files: `find`, `locate` | 5 | 2 |  |
| [3.10](3-10-a-case-study-with-real-data/) | A case study with real data (his taxi and payroll exercises, with a public data set we download ourselves) | 5 | 2 |  |

## What you practise

**[3.1](3-01-packages-and-updates/) Packages and why updates matter: `apt`, `dpkg`, `apt-cache`, `apt download`**

1. Run apt list --upgradable. How many updates are waiting?
2. Search for tree with apt search and read apt show tree.
3. Download it with apt download and install the file with sudo apt install ./
4. List its files with dpkg -L tree, then remove it with sudo apt remove tree.

**[3.2](3-02-variables/) Shell scripts: variables, quotes, arithmetic, slices**

1. Work out 2 + 255 with $(( )).
2. Put your name into a variable and print it with ${...} right before other text.
3. Cut a word out of a sentence with ${var:start:count}.
4. Make a list of four numbers and add three of them.
5. Store the output of a command, such as date +%Y, in a variable.

**[3.3](3-03-input-and-conditions/) Reading input and testing conditions: `read`, `readarray`, `[[ ]]`**

1. Read your name with read and greet yourself.
2. Read three lines with readarray, end with Ctrl+D, and look at them with declare -p.
3. Do it again with readarray -t.
4. Test /etc with -d and -f.
5. Compare 10 and 9 with < and with -lt.

**[3.4](3-04-case-loops-functions/) Case, loops and functions**

1. Write a case that answers red, yellow or unknown for a fruit.
2. Count from 1 to 5 with for, then with while.
3. Stop a loop at 4 with break.
4. Write a function that greets the name you give it.
5. Write a function that prints a number twice as big, and catch its answer in a variable.

**[3.5](3-05-running-your-own-scripts/) Running your own scripts: `chmod u+x`, `/usr/local/bin`, `PATH`**

1. Write rolls.sh in nano and run it with bash.
2. Make it executable and run it with ./rolls.sh.
3. Copy it to /usr/local/bin and make it run for every user.
4. Seed RANDOM with the same number twice and compare.
5. Read the first line of /usr/bin/debconf.

**[3.6](3-06-text-tools/) Text tools: `grep`, `cut`, `sort`, `uniq`, `sed`, `awk`, `tr`, regular expressions**

1. Count the users whose shell is nologin.
2. List only the user names, one per line.
3. Count how many users have each shell, biggest first.
4. Find the files in a folder that really end in .zip.
5. Print the users with a number of 1000 or more, with awk.

**[3.7](3-07-chaining-and-jobs/) Chaining commands and jobs: `;` `&&` `||`, `&`, `jobs`, `fg`**

1. Make a folder and copy a file into it, in one line that stops at the first failure.
2. Print a message only when a folder is missing.
3. Start two long sleeps behind, then list them.
4. Pause a sleep with Ctrl+Z and let it go on behind.
5. Bring one job to the front and end it, then end the other.

**[3.8](3-08-make-the-shell-your-own/) Make the shell your own: `.bashrc`, aliases, history**

1. Find the aliases Ubuntu already gives you in ~/.bashrc.
2. Make an alias c for clear, and check it with type.
3. Make it stay, and prove that a new bash knows it.
4. Run the last command again with !!.
5. Type a command with a space in front and look for it in history.

**[3.9](3-09-finding-files/) Finding files: `find`, `locate`**

1. Find every file named passwd on the disk, without the errors.
2. Find every .conf file below /etc, and count them.
3. Make two zip files and see find fail without quotes.
4. Find files older than 30 days in a test folder, print them, then delete them.
5. Find the programs in /usr/bin bigger than 5 megabytes.

**[3.10](3-10-a-case-study-with-real-data/) A case study with real data (his taxi and payroll exercises, with a public data set we download ourselves)**

1. Download the same morning and count the trips.
2. Find the average total paid per mile.
3. Count the trips that started between 8 and 9.
4. Find the most expensive trip per minute, with its line number.
5. Look at that line and decide whether to believe it.

## Reading and exercises

Written material for this module, beyond the lesson notes. Each says which lessons it goes with.

**Reading**

- [How the shell runs a command, and how to watch it](reading/how-the-shell-runs-a-command.md), lessons 3.2 and 3.5

**Exercises**

- [What the shell fills in before a command runs](exercises/expansions.md), lesson 3.2
- [Functions, loops and a little game](exercises/functions-and-input.md), lessons 3.3 and 3.4
- [A morning of New York taxis: pipes, filters and joins](exercises/nyc-taxi-trips.md), lessons 3.6 and 3.10

## Quiz

Answer every question of [quiz.md](quiz.md) on paper first, without the notes, then check yourself with [answers.md](answers.md).
