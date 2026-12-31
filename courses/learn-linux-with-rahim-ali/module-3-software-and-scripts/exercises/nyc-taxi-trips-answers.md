# A Morning of New York Taxis, Answers

Part of [Learn Linux with Rahim Ali](../../README.md), [Module 3](../README.md).

The counts below come from the rows the portal served on 31 December 2026. Your own may differ by a few if the TLC has
corrected its data since; what matters is that your command is the same kind of command.

1. 16,824 trips and 265 zones.

   ```
   wc -l trips.csv zones.csv
   ```

2. Nine names, from `TPEP_PICKUP_DATETIME` to `TOTAL_AMOUNT`.

   ```
   head -1 morning.csv | tr -d '"' | tr ',' '\n' | tr '[:lower:]' '[:upper:]'
   ```

3. ```
   head -5 trips.csv | cut -d, --complement -f3 --output-delimiter=$'\t'
   ```

   The tabs do not line up perfectly, because a tab moves to the next tab stop rather than printing a fixed number of spaces.

4. 70 lines, with or without `-w`. The word Manhattan stands alone in every one of them, so matching whole words changes
   nothing here.

5. `150,Brooklyn,Manhattan Beach,Boro Zone`. Manhattan Beach is a neighbourhood of Brooklyn.

6. 69 zones.

   ```
   grep -c ',Manhattan,' zones.csv
   ```

   The lesson is the one Rahim taught with every data file. `grep` searches lines, not columns, so either anchor the pattern
   to the field with its separators or pick the column first with `cut`.

7. ```
   cut -d, -f5 trips.csv | sort | uniq -c | sort -rn | head -5
   ```

   Zone 236 had 1,163 pickups, 237 had 863, 186 had 804, 239 had 564 and 162 had 561.

8. 226.

   ```
   cut -d, -f5 trips.csv | sort -u | wc -l
   ```

9. 19.

   ```
   cut -d, -f5 trips.csv | sort | uniq -u | wc -l
   ```

10. ```
    cut -d, -f5,6 trips.csv | sort | uniq -c | sort -rn | head -3
    ```

    236 to 161 (157 trips), 230 to 246 (147) and 236 to 237 (136). After question 12 you will know these as Upper East Side
    North to Midtown Center, Times Square to West Chelsea and Hudson Yards, and one end of the Upper East Side to the other.

11. ```
    cut -c12-15 trips.csv | sort | uniq -c | sort -rn | head -1
    cut -c12-15 trips.csv | sort | uniq -c | sort -rn | tac | head -1
    ```

    08:40 to 08:49 was the busiest slot with 1,126 pickups, and 07:00 to 07:09 the quietest with 542.

12. ```
    cut -d, -f5 trips.csv | sort | uniq -c | sed 's/^ *//; s/ /,/' | sort -t, -k2,2 > pickups.csv
    sort -t, -k1,1 zones.csv > zones-sorted.csv
    join -t, -1 2 -2 1 pickups.csv zones-sorted.csv | sort -t, -k2,2 -rn | head -3
    ```

    Upper East Side North, Manhattan, with 1,163 pickups, then Upper East Side South (863) and Penn Station and Madison
    Square West (804). If `join` warns that a file is not sorted, the two `sort` commands did not use the same key or the
    same locale.

13. 39 zones had no pickup.

    ```
    join -t, -1 2 -2 1 -a2 -e 0 -o auto pickups.csv zones-sorted.csv | grep -c '^[0-9]*,0,'
    join -t, -1 2 -2 1 -v2 pickups.csv zones-sorted.csv | wc -l
    ```

    226 zones with pickups and 39 without make the 265 of the table. Twelve of the empty ones are on Staten Island, which
    has few yellow cabs at all.

14. Manhattan 14,464, Queens 1,316, Brooklyn 733, Bronx 259, Unknown 37, Staten Island 10, and 5 trips started outside
    the city (borough N/A).

    ```
    join -t, -1 2 -2 1 pickups.csv zones-sorted.csv | awk -F, '{ n[$3] += $2 } END { for (b in n) print n[b], b }' | sort -rn
    ```

15. Credit card, 11,138 trips. Then flex fare (0) with 3,842, cash 1,588, dispute 183 and no charge 73.

    ```
    cut -d, -f7 trips.csv | sort | uniq -c | sort -rn
    ```

16. 1,587 of the 1,588 cash trips show a tip of 0.0.

    ```
    grep -c ',2,0.0,' trips.csv
    ```

    That is not proof that cash passengers do not tip. The meter never learns about a cash tip, so the column is empty for
    them by design. Any comparison of card and cash tips from this column would be wrong, and a report built on it would be
    wrong in a way that looks precise. Read the data dictionary before you trust a column.

17. 3,842 trips have no passenger count, and every one of them is a flex fare trip (payment type 0).

    ```
    cut -d, -f3 trips.csv | sort | uniq -c | sort -rn
    awk -F, '$3 == "" && $7 == 0' trips.csv | wc -l
    ```

18. The first prints 1 and the second 2. The error message of `ls` goes to standard error, and a plain `|` carries only
    standard output, so `wc` never sees it. `|&` sends both streams into the pipe (lesson 2.9 on the two streams).

19. One way to write it:

    ```
    #!/bin/bash
    # busiest.sh BOROUGH: the five zones of BOROUGH with the most pickups
    borough="$1"
    if ! cut -d, -f2 zones.csv | grep -qx -- "$borough"; then
        echo "No borough called '$borough' in zones.csv" >&2
        exit 1
    fi
    cut -d, -f5 trips.csv | sort | uniq -c | sed 's/^ *//; s/ /,/' | sort -t, -k2,2 > pickups.csv
    sort -t, -k1,1 zones.csv |
        join -t, -1 2 -2 1 pickups.csv - |
        grep -- ",$borough," |
        sort -t, -k2,2 -rn | head -5 | cut -d, -f2,4
    ```

    For Queens it prints JFK Airport (443 pickups) and LaGuardia Airport (355) far ahead of the rest, the morning arrivals heading into town.
    `grep -x` matches the whole line, so "Queen" alone is refused, and `--` stops a borough name that begins with a minus from
    being read as an option.
