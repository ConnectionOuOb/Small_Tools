# Date counting rules

Small Tools counts calendar days, not elapsed 24-hour periods in the local timezone.

## Why UTC dates

`DateTime.difference().inDays` uses the exact hour span and truncates toward zero. In a timezone that observes daylight saving time, two local midnights can be 23 or 47 hours apart. A local span from 9 March 2024 to 11 March 2024 in America/New_York is 47 hours, so `inDays` becomes `1` even though two calendar days passed.

The app converts each value to a UTC calendar date (`year`, `month`, `day`) before subtracting. UTC dates are always 24 hours apart, so leap years and DST offsets cannot change the day count.

## Inclusive and exclusive counts

| Measure | 1 Jan to 1 Jan | 1 Jan to 3 Jan |
| --- | ---: | ---: |
| Elapsed days | 0 | 2 |
| Inclusive days | 1 | 3 |

Elapsed days answer "how many midnights passed". Inclusive days answer "how many calendar dates are in the closed range".

## Boundaries

- 28 February to 1 March is 2 elapsed days in a leap year and 1 elapsed day otherwise.
- 1900 is not a leap year. 2000 is a leap year.
- 31 December to 1 January is 1 elapsed day.
- The day counter only accepts a start date on or before today.
- The duration tool reports an error when the end date is earlier than the start date.

## License

This repository does not currently include a LICENSE file.
