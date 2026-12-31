# 3.10 A case study with real data: answers to the exercises of the article

For the exercises in [article.md](article.md). Do them first, then compare.

We ran every answer on an Ubuntu 24.04 laptop on 31 December 2026, on the morning as the portal served it that day, 16,824 trips. If the city has corrected its data since, your counts may differ by a few.

1. `./get.sh`, then `wc -l morning.csv` gives 16,825 lines, the header and 16,824 trips. `sha256sum morning.csv > morning.sha256` keeps the hash.

2. Over all trips, `awk -F, '{ f += $4; d += $3 } END { print f / d }' trips2.csv` gives 1.51 USD a mile, far too low, because three trips claim tens of thousands of miles. Leaving those out and the 204 trips of zero miles:

   ```
   awk -F, '$3 > 0 && $3 < 100 { f += $4; d += $3; n++ } END { print f / d, n }' trips2.csv
   ```

   7.95 USD a mile, from 16,617 trips. Report the number with the rule that made it.

3. `awk -F, 'substr($1,12,2) == "08"' trips.csv | wc -l` gives 6,329. `cut -c12-13 trips.csv | grep -c '^08'` gives the same, reading the two characters of the hour by position.

4. On our laptop `dur1.sh` took 12.3 seconds, `dur2.sh` 0.57 seconds and the awk version 0.04 seconds, and `cmp` found the three outputs identical. Your times will differ, while the order stays the same, since dur1 starts a subshell for every line, dur2 runs in one bash, and awk does all of it in one process built for columns.

5. ```
   awk -F, '$5 > 0 { r = $4 / ($5 / 60); if (r > m) { m = r; l = NR; row = $0 } } END { print l, m, row }' trips2.csv
   ```

   Line 5623, 2,151 USD a minute, a trip of 3 seconds and 0 miles that cost 107.57 USD. It is not a ride. It may be a fixed charge, a trip cancelled at once or a typing error, and the data alone cannot tell which, so it stays out of any figure per minute and the report says so. Requiring at least one minute, `$5 >= 60`, the top is line 14223, 85 seconds and 0 miles for 102.09 USD, which raises the same doubt.

6. `awk -F, '$4 < 0' trips2.csv | wc -l` gives 145 rows, together minus 4,214 USD. A negative total is not a fare anybody paid, so for an average fare we would leave them out and say so. The average over the other 16,679 trips is 24.82 USD, against 24.35 with them in.

7. `sha256sum -c morning.sha256` prints `morning.csv: OK`, since every step read the original and wrote a new file.
