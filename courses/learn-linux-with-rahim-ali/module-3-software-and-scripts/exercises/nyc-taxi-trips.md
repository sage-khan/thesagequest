# A Morning of New York Taxis

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md). Goes with lessons [3.6](../3-06-text-tools/) and [3.10](../3-10-a-case-study-with-real-data/).

Rahim liked to end his text-processing classes on real data, because a file of 16,000 lines shows at once which command is
fast, which is wrong and which only looks right. In lesson 3.10 we timed trips from one Monday morning in New York. Here we
use the same morning again, with three more columns, and answer questions about it with nothing but pipes, using `tr`, `grep`,
`cut`, `sort`, `uniq`, `wc`, `head`, `tail`, `tac`, `paste` and `join`. Two of them, `tac` and `join`, are new; each is
explained where it first comes up.

The trips are the 2025 Yellow Taxi Trip Data of the New York City Taxi and Limousine Commission (TLC), published on NYC Open
Data as data set `irx2-vgm4`. The names of the taxi zones come from the TLC's own zone lookup table. Both are public, and the
City asks only that you name the source, which this sheet does at the end.

## Getting the Data

Make a folder and save this script in it as `get.sh`. It asks the Open Data portal for every trip that started between 07:00
and 09:59 on Monday 3 March 2025, nine columns of each, and downloads the zone table.

```
#!/bin/bash
# Trips: NYC TLC, 2025 Yellow Taxi Trip Data, NYC Open Data irx2-vgm4.  Zones: TLC taxi zone lookup.
url='https://data.cityofnewyork.us/resource/irx2-vgm4.csv'
curl -s -G "$url" \
  --data-urlencode '$select=tpep_pickup_datetime,tpep_dropoff_datetime,passenger_count,trip_distance,pulocationid,dolocationid,payment_type,tip_amount,total_amount' \
  --data-urlencode "\$where=tpep_pickup_datetime between '2025-03-03T07:00:00' and '2025-03-03T09:59:59'" \
  --data-urlencode '$limit=100000' -o morning.csv
curl -s -o zones-raw.csv https://d37ci6vzurychx.cloudfront.net/misc/taxi_zone_lookup.csv
```

```
mkdir -p ~/taxi2 && cd ~/taxi2
nano get.sh
chmod +x get.sh && ./get.sh
head -3 morning.csv
head -3 zones-raw.csv
```

Both files put every value in double quotes and start with a line of column names. We take both away once, so that the
rest of the work is on plain lines.

```
tr -d '"' < morning.csv | tail -n +2 > trips.csv
tr -d '"' < zones-raw.csv | tail -n +2 > zones.csv
```

Each line of `trips.csv` now reads pickup time, drop-off time, passengers, miles, pickup zone, drop-off zone, payment type,
tip and total, in that order. Each line of `zones.csv` is zone number, borough, zone name and service zone. The payment type
is a number, and the TLC's data dictionary says what each means, with 0 for a flex fare trip, 1 credit card, 2 cash, 3 no charge,
4 dispute, 5 unknown and 6 voided.

Your numbers should match the answers if the portal still serves the same rows. If the TLC corrects its data, a count may
move by a few; the commands stay right.

## Look Before You Count

1. How many trips are in `trips.csv`, and how many zones in `zones.csv`?
2. Print the column names of `morning.csv` one per line, in capitals. One `head`, one `tr` to turn commas into new lines and
   one more `tr` will do it.
3. Show the first five trips with the passenger count left out, and with a tab between the columns instead of a comma, so
   that they are easier to read. `cut` has two options for this, `--complement` and `--output-delimiter`. In bash, `$'\t'` is
   a tab.

## A Word That Is Not a Field

4. How many lines of `zones.csv` contain the word Manhattan? Now try `grep -w`. Did the count change?
5. One of those lines is not in the borough of Manhattan at all. Which one, and in which borough is it?
6. Write a `grep` that counts only the zones whose borough field is Manhattan. The commas around the field are the clue.

## Where New York Gets In

7. Which five zones had the most pickups that morning? Give the zone numbers and the counts. You need `cut`, `sort`,
   `uniq -c`, a second `sort` and `head`.
8. How many different zones had at least one pickup?
9. How many zones had exactly one pickup? `uniq -u` prints only the lines that are not repeated.
10. Which three pickup and drop-off pairs were the most common? `cut` can take two fields at once.
11. Cut the pickup time down to its ten-minute slot, so that 07:03:41 becomes `07:0`. The time starts at the twelfth character
    of the line. Which ten-minute slot had the most pickups, and which the fewest? `tac` prints a file from its last line to
    its first, which is another way to reach the bottom of a sorted list.

## Numbers Need Names

A zone number tells you little. `join` puts two files side by side wherever their key matches, the way a database joins two
tables (lesson 7.1). Both files must be sorted on that key, and `join` compares text, so sort them as text, not as numbers.

12. Make a file `pickups.csv` with one line per zone, `count,zone`, sorted on the zone. `uniq -c` puts spaces in front of
    each count and one space after it; `sed 's/^ *//; s/ /,/'` turns that into a comma. Then join it with `zones.csv`. The key
    is field 2 of the first file and field 1 of the second, which `join` takes as `-1 2 -2 1`, and `-t,` tells it that fields
    are split by commas. Which zone name had the most pickups?
13. Add `-a2 -e 0 -o auto` so that zones with no pickup at all appear too, with a count of 0. How many zones had none? `-v2`
    prints only the lines of the second file that found no partner, which gives the same answer more directly.
14. Using the joined file, how many pickups were there in each borough? A `sort` and a loop of your own, or the `awk` you met
    in lesson 3.6, will add them up.

## Money and Missing Values

15. Count the trips by payment type. Which way of paying was most common?
16. The tip column is filled in by the meter for card payments only, so cash tips are missing from it. How many cash trips
    show a tip of exactly 0.0? What does that tell you about using this column to compare how well card and cash passengers
    tip?
17. Count the trips by passenger count. One group has no number at all. How many trips is it, and what do they have in
    common? Look at their payment type.
18. Run `ls trips.csv nosuch | wc -l` and then `ls trips.csv nosuch |& wc -l`. Why do the two counts differ?

## A Harder One

19. Write a script `busiest.sh` that takes a borough name as its first argument and prints the five zones of that borough
    with the most pickups, by name, most first. `./busiest.sh Queens` should list the airports among them. Quote the
    argument wherever you use it (lesson 3.2), and make the script say so if the borough is not in `zones.csv`.

## Sources

- NYC Taxi and Limousine Commission (TLC), 2025 Yellow Taxi Trip Data, NYC Open Data, data set irx2-vgm4,
  https://data.cityofnewyork.us/Transportation/2025-Yellow-Taxi-Trip-Data/irx2-vgm4. Rows of 3 March 2025, 07:00 to 09:59,
  downloaded 31 December 2026.
- NYC TLC, Taxi Zone Lookup Table, https://d37ci6vzurychx.cloudfront.net/misc/taxi_zone_lookup.csv, linked from
  https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page. Downloaded 31 December 2026.
- NYC TLC, Data Dictionary, Yellow Taxi Trip Records, for the payment type codes and the tip column.
- GNU coreutils manual pages for `cut`, `sort`, `uniq`, `tac`, `paste` and `join`.

The answers are in [nyc-taxi-trips-answers.md](nyc-taxi-trips-answers.md). Try every task first.
