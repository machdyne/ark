# Time between two times

```lesson
(objective "Work out how long it is from one time to another, also across noon and midnight.")
(minutes 20)
(keywords "duration")
```

You can work out how long something lasts from its start and end times.

How long something lasts is its **duration**. You cannot just take one time from the other, because an hour has 60 minutes, not 100. Instead, count on: first to the next whole hour, then whole hours, then the minutes left.

From 9:40 to 11:15: 20 minutes to 10:00, 1 hour to 11:00, then 15 minutes. That is 1 hour 35 minutes.

```figure
(nu2-timeline 30 290 120 0 120 5 '((0 "9:30") (30 "10:00") (90 "11:00") (120 "11:30")))
(nl-jump 10 30 'ink "20 min")
(nl-jump 30 90 'ink "1 h")
(nl-jump 90 105 'ink "15 min")
(text (nl-x 10) 160 "9:40" 'centre 'small)
(text (nl-x 105) 160 "11:15" 'centre 'small)
(caption "Counting on from 9:40 to 11:15")
```

```check
(choice
  (ask "Someone works out 11:15 - 9:40 on a calculator and gets 1.75. Why is that wrong for a time?")
  (right "An hour has 60 minutes, so time does not work like decimals")
  (wrong "The calculator made a mistake"
    "The calculator did the sum right for decimals. The trouble is that 9:40 is not 9.40 hours: 40 minutes is 40/60 of an hour.")
  (wrong "You must always add, never take away"
    "Taking away can work if you change the times to minutes first. Typing the times as decimals is what goes wrong.")
  (hint "How many minutes are there in an hour?"))
```

---

## Count on

```check
(number
  (ask "A movie runs from 7:50 p.m. to 9:20 p.m. How many minutes does it last?")
  (answer 90) (unit "minutes") (from "10 + 60 + 20")
  (wrong-if 70 "Take care with the step to the next hour: 7:50 to 8:00 is 10 minutes, then 8:00 to 9:00 is 60, then 20 more.")
  (wrong-if 170 "That takes 750 from 920 as plain numbers, as if an hour had 100 minutes. Count on instead: 10, then 60, then 20.")
  (hint "From 7:50 to 8:00 is 10 minutes.")
  (hint "Then 8:00 to 9:00, then 9:00 to 9:20."))
```

---

## Across noon

With the 24-hour clock, counting across noon is easier: there is no change from a.m. to p.m. to keep track of.

A shift from 10:30 to 14:00: 30 minutes to 11:00, then 3 hours to 14:00. That is 3 hours 30 minutes.

```check
(number
  (ask "A clinic is open from 08:45 to 13:15. For how many minutes is it open?")
  (answer 270) (unit "minutes") (from "15 + 4 * 60 + 15")
  (wrong-if 470 "That takes 845 from 1315 as if an hour had 100 minutes. Count on: 15 minutes to 09:00, 4 hours to 13:00, 15 minutes more.")
  (wrong-if 330 "Count the whole hours again: 09:00 to 13:00 is 4 hours, not 5.")
  (hint "From 08:45 to 09:00 is 15 minutes.")
  (hint "From 09:00 to 13:00 is 4 hours, which is 240 minutes."))
```

---

## Across midnight

For a time that runs past midnight, count to midnight first, then on from midnight.

A night shift from 22:00 to 06:30: 2 hours to midnight, then 6 hours 30 minutes. That is 8 hours 30 minutes.

```figure
(nu2-timeline 30 290 120 0 720 30 '((0 "20:00") (240 "00:00") (480 "04:00") (720 "08:00")))
(nl-jump 120 240 'ink "2 h")
(nl-jump 240 630 'ink "6 h 30")
(text (nl-x 120) 160 "22:00" 'centre 'small)
(text (nl-x 240) 175 "midnight" 'centre 'small)
(text (nl-x 630) 160 "06:30" 'centre 'small)
(caption "Count to midnight, then on")
```

```check
(number
  (ask "A bus leaves at 23:20 and arrives at 01:05. How many minutes is the trip?")
  (answer 105) (unit "minutes") (from "40 + 60 + 5")
  (wrong-if 75 "From 23:20 to midnight is 40 minutes, then 01:05 is 1 hour 5 minutes after midnight: 40 + 65.")
  (hint "How long from 23:20 to midnight?")
  (hint "Then add the time from midnight to 01:05."))
```

---

## A worked example

```example
(example
  (problem "You put a roast in at 4:35 p.m. and take it out at 6:10 p.m. How long did it cook?")
  (step "4:35 to 5:00 is 25 minutes.")
  (step "5:00 to 6:00 is 1 hour.")
  (step "6:00 to 6:10 is 10 minutes.")
  (step "25 + 10 = 35 minutes, plus the hour.")
  (answer "It cooked for 1 hour 35 minutes."))
```

```check
(number
  (ask "Now you: a train leaves at 14:48 and arrives at 17:05. How many minutes is the trip?")
  (answer 137) (unit "minutes") (from "12 + 2 * 60 + 5")
  (wrong-if 257 "That subtracts 1448 from 1705 as plain numbers. Count on: 12 minutes, 2 hours, 5 minutes.")
  (hint "14:48 to 15:00 is 12 minutes.")
  (hint "15:00 to 17:00 is 2 hours; then 5 minutes more."))
```

---

## Practice

```check
(number
  (ask "A parking ticket is bought at 10:25 and the car leaves at 11:10. How many minutes was it parked?")
  (answer 45) (unit "minutes") (from "35 + 10")
  (wrong-if 85 "That is 1110 - 1025 as plain numbers. Count on: 35 minutes to 11:00, then 10.")
  (hint "Count on to 11:00 first."))
```

```check
(choice
  (ask "A night shift starts at 19:00 and lasts 12 hours. When does it end?")
  (right "07:00 the next morning" (true "19 + 12 - 24 = 7"))
  (wrong "31:00"
    "There is no 31:00. After 24 hours the clock starts again at 00:00, so 31 - 24 = 7.")
  (wrong "07:00 the same evening"
    "07:00 is in the morning on the 24-hour clock. 12 hours after 19:00 is past midnight, the next morning.")
  (hint "5 hours take you to midnight. How many are left?"))
```

To find a duration, count on: to the next hour, the whole hours, then the minutes left.

# Lecture

## How long?

How long was the meeting? How long is the train ride? How long has the
car been parked?

How long something lasts is its duration. You can work it out from two
times: when it starts and when it ends.

```figure
(still
  (text 80 60 "start" 'centre 'body 'bold)
  (text 240 60 "end" 'centre 'body 'bold)
  (text 80 90 "9:40" 'centre 'big)
  (text 240 90 "11:15" 'centre 'big))
(if (>= (said) 1)
  (begin
    (arrow 110 120 210 120 'warm 2)
    (text 160 150 "duration" 'centre 'body 'bold)))
```

---

## Why not take away?

With most numbers, to find the gap you take one from the other. With
times, that goes wrong.

Take 11:15 and 9:40. As plain numbers, 1115 take away 940 is 175. On a
calculator, 11.15 take away 9.40 gives 1.75. Neither is right.

The trouble is that an hour has 60 minutes, not 100. Time does not
work like decimals.

```figure
(still (text 160 50 "from 9:40 to 11:15" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 96 "1115 - 940 = 175?" 'centre 'small)
    (text 160 120 "11.15 - 9.40 = 1.75?" 'centre 'small)))
(if (>= (said) 2) (text 160 176 "an hour: 60 minutes, not 100" 'centre 'body 'bold))
```

---

## Count on

Instead, count on, in three steps.

First, to the next whole hour. From 9:40 to 10:00 is 20 minutes.

Then the whole hours. From 10:00 to 11:00 is 1 hour.

Then the minutes left. From 11:00 to 11:15 is 15 minutes.

Put them together: 1 hour, and 20 and 15 minutes, which is 35. The
duration is 1 hour 35 minutes.

```figure
(nu2-timeline 30 290 130 0 120 5 '((10 "9:40") (105 "11:15")))
(text (nl-x 30) 168 "10:00" 'centre 'small)
(text (nl-x 90) 168 "11:00" 'centre 'small)
(if (>= (said) 1)
  (begin
    (nl-jump 10 30 'ink)
    (text (nl-x 20) 190 "20 min" 'centre 'small)))
(if (>= (said) 2) (nl-jump 30 90 'ink "1 h"))
(if (>= (said) 3)
  (begin
    (nl-jump 90 105 'ink)
    (text (nl-x 98) 190 "15 min" 'centre 'small)))
(if (>= (said) 4) (text 160 212 "1 h 35 min" 'centre 'body 'bold))
```

---

## The first step

The first step is where most slips happen. Take a loaf that goes in at
3:50 and comes out at 5:05.

From 3:50 to 4:00 is 10 minutes, not 50. You count the minutes up to
the hour, not the minutes already gone.

Then 4:00 to 5:00 is 1 hour, and 5:00 to 5:05 is 5 minutes. That makes
1 hour 15 minutes.

In minutes alone, an hour is 60. So 10 and 60 and 5 make 75 minutes.

```figure
(still (text 160 44 "3:50 to 5:05" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 84 "3:50 to 4:00 = 10 min" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 108 "4:00 to 5:00 = 1 h" 'centre 'small)
    (text 160 132 "5:00 to 5:05 = 5 min" 'centre 'small)
    (text 160 164 "1 h 15 min" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 200 "10 + 60 + 5 = 75 min" 'centre 'small))
```

---

## Across noon

On the 24-hour clock, counting across noon is easy. There is no change
from a.m. to p.m. to keep track of.

A shift runs from 10:30 to 14:00. From 10:30 to 11:00 is 30 minutes.
From 11:00 to 14:00 is 3 hours.

So the shift is 3 hours 30 minutes. On a 12-hour clock, that is 10:30
a.m. to 2 p.m.: count to noon, then on.

```figure
(nu2-timeline 30 270 130 0 240 30 '((30 "10:30") (240 "14:00")))
(text (nl-x 120) 168 "noon" 'centre 'small)
(if (>= (said) 1)
  (begin
    (nl-jump 30 60 'ink)
    (text (nl-x 45) 190 "30 min" 'centre 'small)
    (nl-jump 60 240 'ink "3 h")))
(if (>= (said) 2) (text 160 212 "3 h 30 min" 'centre 'body 'bold))
```

---

## Across midnight

A time that runs past midnight needs one more step. Count to midnight
first, then on from midnight.

A night shift runs from 22:00 to 06:30. From 22:00 to midnight is 2
hours.

From midnight to 06:30 is 6 hours 30 minutes. Together, the shift is 8
hours 30 minutes.

```figure
(nu2-timeline 30 290 130 0 720 30 '((120 "22:00") (630 "06:30")))
(text (nl-x 240) 168 "midnight" 'centre 'small)
(if (>= (said) 1) (nl-jump 120 240 'ink "2 h"))
(if (>= (said) 2)
  (begin
    (nl-jump 240 630 'ink "6 h 30")
    (text 160 206 "8 h 30 min" 'centre 'body 'bold)))
```

---

## When does it end?

The same idea works the other way: from a start and a duration to an
end time.

A shift starts at 20:30 and lasts 9 hours. Adding the hours gives 29:30.
But there is no 29:30. After 24 hours, the clock starts again at 00:00.

Take away 24: the shift ends at 05:30, the next morning. Or count it:
3 hours 30 to midnight, and the other 5 hours 30 after.

```figure
(still (text 160 44 "20:30 + 9 h" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 86 "20:30 + 9 h = 29:30?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 124 "29:30 - 24 h = 05:30" 'centre 'body 'bold)
    (text 160 152 "the next morning" 'centre 'small)
    (text 160 192 "3 h 30 + 5 h 30 = 9 h" 'centre 'small)))
```

---

## A bus, slowly

Here is one slowly. A bus leaves at 13:37 and arrives at 16:12. How
many minutes is the trip?

To the next hour: from 13:37 to 14:00 is 23 minutes.

The whole hours: 14:00 to 16:00 is 2 hours. The minutes left: 16:00 to
16:12 is 12 minutes.

So the trip is 2 hours 35 minutes. Two hours is 120 minutes, and 120
and 35 make 155 minutes. Taking 1337 from 1612 would give 275: far too
much.

```figure
(nu2-timeline 30 290 130 0 180 10 '((7 "13:37") (162 "16:12")))
(text (nl-x 30) 168 "14:00" 'centre 'small)
(text (nl-x 150) 168 "16:00" 'centre 'small)
(if (>= (said) 1)
  (begin
    (nl-jump 7 30 'ink)
    (text (nl-x 18) 190 "23 min" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (nl-jump 30 150 'ink "2 h")
    (nl-jump 150 162 'ink)
    (text (nl-x 156) 190 "12 min" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "2 h 35 min = 155 min" 'centre 'small 'bold))
```

---

## In short

To find a duration, count on. First to the next whole hour, then the
whole hours, then the minutes left.

Across midnight, count to midnight first, then on. And never take one
time from the other as a plain number.

Next, the practice: parking, and a night shift.

```figure
(still
  (text 160 60 "count on" 'centre 'big 'bold)
  (text 160 100 "next hour, whole hours, minutes" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 130 "past midnight: to midnight first" 'centre 'small)
    (text 160 154 "60 minutes, not 100" 'centre 'small 'bold)))
```
