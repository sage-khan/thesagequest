# 3.10 A case study with real data

*A morning of New York taxi trips, from download to answer*

Part of [Learn Linux with Rahim Ali](../../README.md). Video: on the SageQuest YouTube channel, link added when the lesson goes public.

## The data

Rahim closed this part of his course with a case study on New York taxi trips. We do the same with newer data. The trips are published by the city's Taxi and Limousine Commission.

Anyone may reuse them. We name the source, and we say what we changed.

This small script asks the city's data portal for one morning, the third of March, 2025, from seven to ten. Four columns. Pickup, dropoff, distance and the total paid. Run it, and wait a few seconds. Sixteen thousand eight hundred lines. The first is the header, and every value sits in quotes. tr deletes the quotes, and tail from line two drops the header.

## How long each trip took

Every line keeps its clock at the same place. Two characters from position eleven give the hour. Pickup at seven, dropoff at twenty-nine past. His case study turns both into seconds and subtracts.

**Reading the clock out of a line**

| You write | You get |
|---|---|
| ${line:11:2} | two characters from position 11: the hour |
| ${line:14:2} | the minutes |
| ${line:17:2} | the seconds |
| ${line:35:2} | the hour of the dropoff |
| 10#08 | 8, read as a decimal number |
| % 86400 | keeps a trip across midnight positive |

There is one trap, and it hit his class too. Any hour or minute written with a zero in front. Ten hash tells bash to count in tens. To bash, a leading zero means octal.

Here is his idea as a script. The rest after dividing by eighty-six thousand four hundred keeps a trip past midnight from going negative. The function reads the clock and prints the seconds. The loop reads every trip. Twenty-nine minutes and eighteen seconds is seventeen fifty-eight. Now time the whole morning.

## Why it was slow

Several seconds for sixteen thousand lines. Rahim found the same and asked why.

The second version changes only two lines. Same answers, in a fraction of the time.

## Decimals and the answer

Now speed and money, and those come with decimals. bash cannot do that. His case study deletes the dot and counts in cents. Look at the distances here. Two point seven would become twenty-seven, and one point three one would become a hundred and thirty-one. The trick only works with two decimals every time.

So paste puts the seconds beside each trip, and the awk program does the sums. The average total paid that morning. And the average speed, all miles over all hours.

## Check the odd rows

Fifty-nine miles an hour, in the morning rush in Manhattan? A strange answer is a question about the data.

Now sort by distance, longest first. Eighty-three thousand miles in eight minutes. Three trips like this. Leave out anything over a hundred miles. About eleven miles an hour. That is believable. And we can say exactly which three rows we left out.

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

## Your turn

Now answer Rahim's questions on this morning's data.

A short check. What does bash print for zero nine plus one, in double brackets?

An error. Octal has no nine. And seven divided by two?

Three. bash drops the rest. Name the source, measure, and look at the odd rows before you believe an average. Next, virtual machines.

## Your turn

1. Download the same morning and count the trips.
2. Find the average total paid per mile.
3. Count the trips that started between 8 and 9.
4. Find the most expensive trip per minute, with its line number.
5. Look at that line and decide whether to believe it.

## Check yourself

1. What does bash print?

   - 10
   - an error: value too great for base
   - 091
   - 9

   <details><summary>Answer</summary>an error: value too great for base. A leading zero makes 09 an octal number, and octal has no 9. 10#09 gives 9.</details>

2. What does bash print?

   - 3.5
   - 3
   - 4
   - an error

   <details><summary>Answer</summary>3. bash keeps whole numbers and drops the rest. awk would give 3.5.</details>

## Sources

- NYC TLC, 2025 Yellow Taxi Trip Data, NYC Open Data irx2-vgm4 (metadata and sample saved 2026-12-21)
- NYC Administrative Code 23-502 d and Local Law 251 of 2017
- TLC yellow trip data dictionary
- his case study, NYC Yellow Taxi Trip Analysis
