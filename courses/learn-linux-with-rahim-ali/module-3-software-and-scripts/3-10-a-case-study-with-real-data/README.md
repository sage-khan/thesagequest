# 3.10 A case study with real data

*A morning of New York taxi trips, from download to answer*

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). The video of this lesson is on the [SageQuest YouTube channel](https://www.youtube.com/@sagequestofficial).

## Get ready

Paste these lines into the terminal of your practice machine ([lab set-up](../../lab-setup.md)). They make the folders and files this lesson starts from, and remove what an earlier try left behind.

```bash
cd; rm -rf taxi; mkdir taxi; cd taxi
cat > get.sh <<'X'
#!/bin/bash
# 2025 Yellow Taxi Trip Data, NYC Taxi and Limousine Commission, NYC Open Data (irx2-vgm4)
url='https://data.cityofnewyork.us/resource/irx2-vgm4.csv'
curl -s -G "$url" \
  --data-urlencode '$select=tpep_pickup_datetime,tpep_dropoff_datetime,trip_distance,total_amount' \
  --data-urlencode "\$where=tpep_pickup_datetime between '2025-03-03T07:00:00' and '2025-03-03T09:59:59'" \
  --data-urlencode '$limit=100000' -o morning.csv
X
cat > dur1.sh <<'X'
#!/bin/bash
# seconds from pickup to dropoff, for every trip
duration() {
  local line=$1
  local start=$(( 10#${line:11:2} * 3600 + 10#${line:14:2} * 60 + 10#${line:17:2} ))
  local stop=$((  10#${line:35:2} * 3600 + 10#${line:38:2} * 60 + 10#${line:41:2} ))
  echo $(( (stop - start + 86400) % 86400 ))
}
while IFS= read -r line; do
  secs=$(duration "$line")
  echo "$secs"
done
X
sed -e 's/  echo \$(( (stop/  secs=$(( (stop/' -e 's/  secs=\$(duration "\$line")/  duration "$line"/' dur1.sh > dur2.sh
chmod +x get.sh dur1.sh dur2.sh
cd ~/taxi
```

## The data

Rahim closed this part of his course with a case study on New York taxi trips. We do the same with newer data. The trips are published by the city's Taxi and Limousine Commission. Anyone may reuse them. We name the source, and we say what we changed.

> **Public data, with its source named**  
> 2025 Yellow Taxi Trip Data, NYC Taxi and Limousine Commission, on NYC Open Data. Free to reuse. We kept four columns of one morning, 3 March 2025, and removed the quotes.

This small script asks the city's data portal for one morning, the third of March, 2025, from seven to ten. Four columns. Pickup, dropoff, distance and the total paid.

```bash
cd ~/taxi
cat get.sh
```

Run it, and wait a few seconds.

```bash
./get.sh
```

Sixteen thousand eight hundred lines. The first is the header, and every value sits in quotes.

```bash
wc -l morning.csv
head -3 morning.csv
```

tr deletes the quotes, and tail from line two drops the header.

```bash
tr -d '"' < morning.csv | tail -n +2 > trips.csv
head -2 trips.csv
```

## How long each trip took

Every line keeps its clock at the same place. Two characters from position eleven give the hour.

```bash
line=$(head -1 trips.csv)
echo ${line:11:8}
echo ${line:35:8}
```

Pickup at seven, dropoff at twenty-nine past. His case study turns both into seconds and subtracts.

**Reading the clock out of a line**

| You write | You get |
|---|---|
| ${line:11:2} | two characters from position 11: the hour |
| ${line:14:2} | the minutes |
| ${line:17:2} | the seconds |
| ${line:35:2} | the hour of the dropoff |
| 10#08 | 8, read as a decimal number |
| % 86400 | keeps a trip across midnight positive |

There is one trap, and it hit his class too. Any hour or minute written with a zero in front.

```bash
echo $(( 08 + 1 ))
```

Ten hash tells bash to count in tens.

```bash
echo $(( 10#08 + 1 ))
```

To bash, a leading zero means octal.

> **To bash, a leading zero means octal**  
> Octal has no 8 or 9, so 08 and 09 stop the script. Write 10# in front of each number taken from a clock.

Here is his idea as a script. The rest after dividing by eighty-six thousand four hundred keeps a trip past midnight from going negative. The function reads the clock and prints the seconds. The loop reads every trip.

```bash
cat dur1.sh
```

Twenty-nine minutes and eighteen seconds is seventeen fifty-eight. Now time the whole morning.

```bash
./dur1.sh < trips.csv | head -3
time ./dur1.sh < trips.csv > d1.txt
```

## Why it was slow

Several seconds for sixteen thousand lines. Rahim found the same and asked why.

> **A capture inside a loop starts a new shell every time**  
> secs=$(duration ...) runs once per trip. Setting secs inside the function does the same work without the extra shell.

The second version changes only two lines.

```bash
diff dur1.sh dur2.sh
```

Same answers, in a fraction of the time.

```bash
time ./dur2.sh < trips.csv > d2.txt
cmp d1.txt d2.txt && echo same
```

## Decimals and the answer

Now speed and money, and those come with decimals. bash cannot do that.

```bash
echo $(( 7 / 2 ))
```

His case study deletes the dot and counts in cents. Look at the distances here.

```bash
cut -d, -f3 trips.csv | head -4
```

Two point seven would become twenty-seven, and one point three one would become a hundred and thirty-one. The trick only works with two decimals every time.

> **bash counts in whole numbers, awk does not**  
> Deleting the dot to count in cents only works when every value has two decimals. This data writes 2.7 and 1.31.

So paste puts the seconds beside each trip, and the awk program does the sums.

```bash
paste -d, trips.csv d2.txt > trips2.csv
head -2 trips2.csv
```

The average total paid that morning.

```bash
awk -F, '{ f += $4 } END { print f / NR, "USD" }' trips2.csv
```

And the average speed, all miles over all hours.

```bash
awk -F, '{ d += $3; t += $5 } END { print d / (t / 3600), "mph" }' trips2.csv
```

## Check the odd rows

Fifty-nine miles an hour, in the morning rush in Manhattan? A strange answer is a question about the data.

> **A strange answer is a question about the data**  
> Three trips claim more than 60,000 miles in a few minutes. Look at the rows, decide what to keep, and say what you left out.

Now sort by distance, longest first.

```bash
sort -t, -k3 -rn trips2.csv | head -3
```

Eighty-three thousand miles in eight minutes. Three trips like this. Leave out anything over a hundred miles.

```bash
awk -F, '$3 < 100 { d += $3; t += $5 } END { print d / (t / 3600), "mph" }' trips2.csv
```

About eleven miles an hour. That is believable. And we can say exactly which three rows we left out.

**From download to answer**

| Step | Makes |
|---|---|
| ./get.sh | morning.csv |
| tr -d '"' \| tail -n +2 | trips.csv |
| ./dur2.sh | the seconds of each trip |
| paste -d, | trips2.csv |
| awk | the answer |

Download, clean, measure, then check. Each step leaves a file you can open.

## The original stays untouched

Before we touch real data, one habit worth keeping for life.

> **Work on a copy, never on the original data**  
> Hash the original with sha256sum, copy it, and do all your sorting on the copy. The same hash at the end proves you changed nothing.

Name the source, measure, and look at the odd rows before you believe an average. Next, virtual machines.

## Your turn

Do these in your practice machine, not on a computer you depend on.

1. Download the same morning and count the trips.
2. Find the average total paid per mile.
3. Count the trips that started between 8 and 9.
4. Find the most expensive trip per minute, with its line number.
5. Look at that line and decide whether to believe it.

## Check yourself

1. What does bash print?

   ```
   echo $(( 09 + 1 ))
   ```

   - 10
   - an error, "value too great for base"
   - 091
   - 9

   <details><summary>Answer</summary>an error, "value too great for base". A leading zero makes 09 an octal number, and octal has no 9. 10#09 gives 9.</details>

2. What does bash print?

   ```
   echo $(( 7 / 2 ))
   ```

   - 3.5
   - 3
   - 4
   - an error

   <details><summary>Answer</summary>3. bash keeps whole numbers and drops the rest. awk would give 3.5.</details>

## Read and practise more

- [The article for this lesson](article.md), with exercises
- [A morning of New York taxis: pipes, filters and joins](../exercises/nyc-taxi-trips.md) (exercises with answers)
- Rahim's case study [NYC taxi trips](../../rahim-ali/case-studies.md#nyc-taxi-trips)

## Sources

- NYC TLC, 2025 Yellow Taxi Trip Data, NYC Open Data irx2-vgm4 (metadata and sample saved 2026-12-21)
- NYC Administrative Code 23-502 d and Local Law 251 of 2017
- TLC yellow trip data dictionary
- his case study, NYC Yellow Taxi Trip Analysis

---

Previous: [3.9 Finding files](../../module-3-software-and-scripts/3-09-finding-files/) · Next: [4.1 Virtual machines](../../module-4-hardware-and-start/4-01-virtual-machines/)
