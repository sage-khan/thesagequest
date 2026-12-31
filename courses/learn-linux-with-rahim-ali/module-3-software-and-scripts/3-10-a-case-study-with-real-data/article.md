# Taxi Driver, by the Numbers

*An article to go with lesson 3.10 of Learn Linux with Rahim Ali. By Dan Sage Khan.*

Rahim closed the scripting part of his course with a case study on New York taxi trips. We read a large file line by line in Bash, worked out how long each trip took, then the average speed and the average fare, and then tried to make the script fast. His sheet came from a published book, so neither its text nor its data is used here. What we kept are his teaching points, and we put them to work on newer data that anyone may download, the trips of one Monday morning, 3 March 2025.

Everything below was run on my own laptop, and the numbers are the ones it printed. If the city corrects its data later, a count may move by a few, while the commands stay right.

## Whose Data, and on What Terms

The trips are the 2025 Yellow Taxi Trip Data of the New York City Taxi and Limousine Commission, published on NYC Open Data as data set `irx2-vgm4` [1]. New York's own law sets the terms. Public data sets "shall be made available without any registration requirement, license requirement or restrictions on their use", and the City may ask anyone who passes the data on "to explicitly identify the source and version of the public data set, and a description of any modifications made" (NYC Administrative Code, section 23-502) [2]. So we name the source, and we say what we changed. We kept four columns of three morning hours and removed the quotes, and that is all.

## Download, Then Keep the Original

The lesson's `get.sh` asks the portal for every trip that started between 07:00 and 09:59, with four columns, pickup time, dropoff time, distance in miles and the total paid.

```
./get.sh
wc -l morning.csv
head -3 morning.csv
sha256sum morning.csv > morning.sha256
```

16,825 lines, the first being the header. Before touching anything, take a hash of the original. Every later step reads `morning.csv` and writes a new file, and `sha256sum -c morning.sha256` at the end proves the original was never changed. It is a small habit from forensics that costs one line, and it answers the first question anybody asks about your results, which is whether you edited the data.

```
tr -d '"' < morning.csv | tail -n +2 > trips.csv
head -2 trips.csv
```

`tr -d` deletes every double quote and `tail -n +2` starts at line 2, which drops the header. Each line of `trips.csv` now reads like `2025-03-03T07:00:00.000,2025-03-03T07:29:18.000,2.7,20.0`.

## Reading the Clock Out of a Line

Every line keeps its times at the same positions, so a substring is enough. `${line:11:2}` takes two characters starting at position 11, counting from 0, which is the hour of the pickup. The minutes start at 14, the seconds at 17, and the same three fields of the dropoff start at 35, 38 and 41.

```
line=$(head -1 trips.csv)
echo ${line:11:8} ${line:35:8}
```

Turning a clock into seconds is then plain arithmetic, hours times 3600, minutes times 60, plus the seconds. That is where the trap waits, the one that caught his class too.

```
echo $(( 08 + 1 ))
echo $(( 10#08 + 1 ))
```

The first line stops with "value too great for base". The bash manual explains that in arithmetic, constants "with a leading 0 are interpreted as octal numbers" (GNU Bash, bash(1)) [3], and octal has no digit 8 or 9. The same paragraph gives the way out, the form `base#n`. Every clock writes 08 and 09, so the script would break at eight in the morning and at every eighth and ninth minute. `10#` in front of a number tells bash to read it in base ten.

The second trick is `% 86400`, the remainder after dividing by the number of seconds in a day. A trip that starts at 23:50 and ends at 00:10 gives a negative difference, and adding 86400 before taking the remainder turns it into the right 1200 seconds. It also has a limit worth knowing. A trip longer than a full day wraps round and looks short, because the remainder forgets whole days. This morning has one trip that ended at 09:08 the next day, which the formula gives as about 23 hours. Keep that row in mind for later.

## Why the First Script Was Slow

`dur1.sh` puts the arithmetic in a function and calls it for every line as `secs=$(duration "$line")`. On my laptop it took 12.3 seconds for 16,824 trips. Rahim found the same slowness and asked his class why.

The answer is the `$( )`. Bash performs command substitution, the manual says, "by executing command in a subshell environment" [3]. That is a new process for every single trip, almost seventeen thousand of them. `dur2.sh` changes two lines, so that the function sets `secs` itself and the loop just calls it.

```
diff dur1.sh dur2.sh
time ./dur2.sh < trips.csv > d2.txt
cmp d1.txt d2.txt && echo same
```

0.57 seconds, with the same answers, about twenty times faster. There is a third step his class did not take, which is to hand the whole job to a tool built for columns. awk reads the file once, in a single process.

```
awk -F, '{ s = substr($1,12,2)*3600 + substr($1,15,2)*60 + substr($1,18,2)
           e = substr($2,12,2)*3600 + substr($2,15,2)*60 + substr($2,18,2)
           print (e - s + 86400) % 86400 }' trips.csv > d3.txt
cmp d1.txt d3.txt && echo same
```

0.04 seconds. awk counts its positions from 1, not from 0 as bash does, which is why every number is one higher, and it reads `08` as the number 8 without complaint. Bash loops are fine for a few hundred lines, and for anything bigger the shell is best at gluing the tools together, not at doing the sums itself.

## Decimals Are Not Bash's Job

`echo $(( 7 / 2 ))` prints 3, because bash keeps only whole numbers. His case study got round this by deleting the decimal point and counting in cents. That works only if every value has exactly two decimals, and this data writes `2.7` and `1.31` side by side.

```
cut -d, -f3 trips.csv | grep -vc '\.[0-9][0-9]$'
```

5,580 of the 16,824 distances do not end in two decimals, so the trick would have misread a third of the morning. awk counts with decimals, so we let it.

```
paste -d, trips.csv d2.txt > trips2.csv
awk -F, '{ f += $4 } END { print f / NR, "USD" }' trips2.csv
awk -F, '{ d += $3; t += $5 } END { print d / (t / 3600), "mph" }' trips2.csv
```

`paste` puts the seconds beside each trip as a fifth column. The average total came out at 24.35 USD, and the average speed at 59.3 miles an hour.

## A Strange Answer Is a Question

Nobody drives across Manhattan at 59 miles an hour in the morning rush. When an average looks wrong, look at the rows that pull it.

```
sort -t, -k3 -rn trips2.csv | head -4
awk -F, '$3 >= 100' trips2.csv | wc -l
```

The top three trips claim 83,715, 69,735 and 67,142 miles, each in under twenty minutes. They are errors in the data, and three rows out of 16,824 were enough to multiply the average speed by five. Leave out anything over 100 miles and say so.

```
awk -F, '$3 < 100 { d += $3; t += $5 } END { print d / (t / 3600), "mph" }' trips2.csv
```

11.1 miles an hour, which is believable for New York traffic. The same look finds more rows that need a decision before anybody quotes a number. On this morning 204 trips have a distance of zero, 39 last zero seconds, 3 last more than three hours, including the one that ended the next day, and 145 have a total below zero, which is not a fare anyone paid. There is no single right answer for each of these. The right habit is to decide, write the decision down beside the result, and let a reader repeat it. "11.1 mph, from 16,821 trips, leaving out three with distances over 100 miles" is a finding. "11 mph" alone is a guess dressed as a fact.

```
sha256sum -c morning.sha256
```

## Exercises

Allow forty minutes. Work in `~/taxi`, as the lesson's Get ready lines set it up.

1. Download the morning, count the trips, and take a hash of `morning.csv` before you do anything else.
2. Find the average total paid per mile, first over all trips, then without the three that claim over 100 miles and without the trips of zero miles.
3. Count the trips that started between 08:00 and 08:59.
4. Time `dur1.sh`, `dur2.sh` and the awk version on your machine, and check with `cmp` that all three agree.
5. Find the most expensive trip per minute, with its line number in `trips2.csv`, then look at the line and decide whether to believe it.
6. Count the rows with a negative total, and say in one sentence how you would treat them in an average fare.
7. Check at the end that `morning.csv` is unchanged.

The answers to these exercises are in [article-answers.md](article-answers.md).

## Check yourself

1. What does `echo $(( 09 + 1 ))` print?
   <details><summary>Answer</summary>An error, value too great for base. A leading zero makes 09 octal, and octal has no 9. Write 10#09.</details>
2. Why is `secs=$(duration "$line")` inside the loop slow?
   <details><summary>Answer</summary>Each $( ) runs in a subshell, a new process for every one of the 16,824 lines.</details>
3. The average speed comes out at 59 mph. What do you do before you report it?
   <details><summary>Answer</summary>Look at the rows that pull it, here three trips of over 60,000 miles, decide what to leave out, and say what you left out.</details>

## Henceforth

The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial), and the lesson notes with every slide are in [README.md](README.md) in this folder. The exercise sheet of this module, [A morning of New York taxis](../exercises/nyc-taxi-trips.md), takes the same morning further with zones and payment types. Name the source, keep the original, measure, then look at the odd rows. In the next module we turn to the hardware and to how Linux starts.

## References

1. NYC Taxi and Limousine Commission (TLC), "2025 Yellow Taxi Trip Data," NYC Open Data, data set irx2-vgm4, https://data.cityofnewyork.us/Transportation/2025-Yellow-Taxi-Trip-Data/irx2-vgm4. Rows of 3 March 2025, 07:00 to 09:59, downloaded 31 December 2026.
2. New York City Administrative Code, title 23, chapter 5, section 23-502 (d), https://nycadmincode.readthedocs.io/t23/c05/. Accessed 21 December 2026.
3. GNU Bash, "bash(1): GNU Bourne-Again SHell," sections ARITHMETIC EVALUATION and Command Substitution, Linux manual page, as installed with Ubuntu. Accessed 31 December 2026.

*Dedicated to my late mentor Rahim Ali.*
