# Time sheets and pay

```lesson
(objective "Add up hours worked on a time sheet and work out the pay.")
(minutes 25)
(keywords "time sheet" "hourly rate" "overtime")
```

You can add up the hours on a time sheet and check the pay for them.

A **time sheet** is a record of when someone starts and stops work each day. Many jobs pay an **hourly rate**: an amount of money for each hour worked. Pay is the hours worked times the hourly rate.

$$ 8 * 15 = 120 $$

So 8 hours at \$15 an hour is \$120 (before any taxes or other deductions).

```check
(number
  (ask "You work 6 hours at \$18 an hour. What is the pay before deductions, in dollars?")
  (answer 108) (unit "dollars") (from "6 * 18")
  (wrong-if 24 "That adds 6 + 18. Pay is hours times the rate: 6 * 18.")
  (hint "Multiply the hours by the hourly rate."))
```

---

## One day on a time sheet

Each day: work out the time from start to finish, then take away any unpaid break. This made-up time sheet has a 30-minute unpaid lunch each day.

| Day | Start | Finish | Unpaid break |
|---|---|---|---|
| Mon | 08:00 | 16:30 | 30 min |
| Tue | 09:15 | 17:45 | 30 min |
| Wed | 07:30 | 13:30 | none |

Monday: 08:00 to 16:30 is 8 hours 30 minutes. Take away 30 minutes: 8 hours.

```check
(number
  (ask "How many hours were worked on Tuesday, after the break?")
  (answer 8) (unit "hours") (from "8.5 - 0.5")
  (wrong-if 8.5 "8.5 hours is the time from start to finish. Take away the 30-minute unpaid break.")
  (hint "09:15 to 17:45 is how long?")
  (hint "8 hours 30 minutes, then take away the 30-minute break."))
```

---

## The week

Add the days. Monday 8 hours, Tuesday 8 hours, Wednesday 6 hours (no break).

$$ 8 + 8 + 6 = 22 $$

```check
(number
  (ask "The hourly rate is \$16.50. What is the pay for the 22 hours, in dollars?")
  (answer 363) (unit "dollars") (from "22 * 16.5")
  (wrong-if 352 "That uses \$16 an hour. Don't drop the 50 cents: 22 * 16.50.")
  (hint "Multiply 22 by 16.50. A calculator helps."))
```

---

## Estimate to check

Before you trust a calculator, estimate. 22 hours at about \$16 is about 20 * 16 = \$320, plus a bit. So \$363 is about right, and \$3630 or \$36.30 would be a typing slip.

```try
(try (app "calc") (task "Work out 37.5 hours at \$14.20 an hour with the calculator. Then come back to learn.")
  (check (number (ask "What is the pay, in dollars?") (answer 532.5) (from "37.5 * 14.2"))))
```

```check
(choice
  (ask "A payslip says 37.5 hours at \$14.20 is \$5325. What do you think?")
  (right "Too big: about 40 * 14 = 560, so it should be about \$530" (true "40 * 14 = 560"))
  (wrong "It is right"
    "Estimate first: 40 hours at \$14 is \$560. \$5325 is ten times that, so the point is in the wrong place.")
  (wrong "Too small"
    "Round both: 40 hours at \$14 is about \$560. \$5325 is far more than that, not less.")
  (hint "Round 37.5 to 40 and 14.20 to 14."))
```

---

## Overtime

Some jobs pay more for **overtime**, hours over a set number in a week. A made-up example: the first 40 hours at \$20, and each hour after that at 1.5 times the rate, \$30.

```example
(example
  (problem "You work 44 hours. The first 40 are at \$20, the rest at \$30. What is the pay?")
  (step "40 hours at \$20: 40 * 20 = \$800.")
  (step "Overtime: 44 - 40 = 4 hours.")
  (step "4 hours at \$30: \$120.")
  (answer "\$800 + \$120 = \$920."))
```

```check
(number
  (ask "Now you: 46 hours, the first 40 at \$20 and the rest at \$30. Pay in dollars?")
  (answer 980) (unit "dollars") (from "40 * 20 + 6 * 30")
  (wrong-if 920 "That is the pay for 44 hours. This time there are 46 - 40 = 6 overtime hours.")
  (wrong-if 1380 "All 46 hours are not at \$30. Only the hours over 40 are.")
  (hint "Pay the first 40 hours at \$20.")
  (hint "Then 6 hours at \$30."))
```

---

## Practice

```check
(number
  (ask "A shift runs 13:00 to 21:30 with a 30-minute unpaid break. How many hours are paid?")
  (answer 8) (unit "hours") (from "8.5 - 0.5")
  (wrong-if 8.5 "Take away the 30-minute unpaid break.")
  (hint "13:00 to 21:30 is 8 hours 30 minutes."))
```

```check
(number
  (ask "You are paid \$15 an hour and work 7 hours 15 minutes. What is the pay, in dollars?")
  (answer 108.75) (unit "dollars") (from "7.25 * 15")
  (wrong-if 107.25 "15 minutes is 0.25 hour, not 0.15. 7.25 * 15 = 108.75.")
  (hint "Write 7 hours 15 minutes as decimal hours first."))
```

Pay is hours times the hourly rate: add the hours from the time sheet, then multiply, and estimate to check.

# Lecture

## Hours into pay

Many jobs pay an hourly rate: an amount of money for each hour worked.
A time sheet is the record of when someone starts and stops work each
day.

Put the two together, and pay is the hours worked times the hourly
rate. Eight hours at 15 dollars an hour is 8 times 15: 120 dollars.

That is the pay before any taxes or other deductions. What reaches you
can be less.

```figure
(still (text 160 50 "pay = hours x rate" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "8 h at 15 an hour" 'centre 'small)
    (text 160 124 "8 x 15 = 120" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 180 "before deductions" 'centre 'small))
```

---

## One day

To find the hours for one day, work out the time from start to finish.
Then take away any unpaid break.

Here is a made-up time sheet. On Monday, work starts at 08:00 and
finishes at 16:30. Counting on, that is 8 hours 30 minutes.

There was a 30-minute unpaid lunch. Take it away, and Monday is 8 paid
hours.

```figure
(still
  (text 30 50 "Day" 'left 'small 'bold) (text 120 50 "Start" 'centre 'small 'bold)
  (text 190 50 "Finish" 'centre 'small 'bold) (text 260 50 "Break" 'centre 'small 'bold)
  (text 30 80 "Mon" 'left 'small) (text 120 80 "08:00" 'centre 'small)
  (text 190 80 "16:30" 'centre 'small) (text 260 80 "30 min" 'centre 'small)
  (text 30 104 "Tue" 'left 'small) (text 120 104 "09:15" 'centre 'small)
  (text 190 104 "17:45" 'centre 'small) (text 260 104 "30 min" 'centre 'small)
  (text 30 128 "Wed" 'left 'small) (text 120 128 "07:30" 'centre 'small)
  (text 190 128 "13:30" 'centre 'small) (text 260 128 "none" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 22 66 270 20 'warm 2)
    (text 160 170 "08:00 to 16:30 = 8 h 30 min" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "- 30 min break = 8 h" 'centre 'body 'bold))
```

---

## Not every day has a break

Each day is worked out the same way, but read the break column every
time.

On Wednesday, work runs from 07:30 to 13:30. That is 6 hours, and
there is no break to take off. So Wednesday is 6 paid hours.

The slip is to take 30 minutes off every day out of habit. Only take
off the breaks the sheet shows.

```figure
(still
  (text 30 50 "Day" 'left 'small 'bold) (text 120 50 "Start" 'centre 'small 'bold)
  (text 190 50 "Finish" 'centre 'small 'bold) (text 260 50 "Break" 'centre 'small 'bold)
  (text 30 80 "Mon" 'left 'small) (text 120 80 "08:00" 'centre 'small)
  (text 190 80 "16:30" 'centre 'small) (text 260 80 "30 min" 'centre 'small)
  (text 30 104 "Tue" 'left 'small) (text 120 104 "09:15" 'centre 'small)
  (text 190 104 "17:45" 'centre 'small) (text 260 104 "30 min" 'centre 'small)
  (text 30 128 "Wed" 'left 'small) (text 120 128 "07:30" 'centre 'small)
  (text 190 128 "13:30" 'centre 'small) (text 260 128 "none" 'centre 'small)
  (frame 236 66 50 68 'cool 2))
(if (>= (said) 1)
  (begin
    (frame 22 114 270 20 'warm 2)
    (text 160 176 "07:30 to 13:30 = 6 h, no break" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 204 "only the breaks shown" 'centre 'small))
```

---

## The week

For the week, add the days. Monday is 8 hours. Tuesday works out the
same way: 8 hours. Wednesday is 6.

Eight and 8 and 6 make 22 hours for the week.

Keep the hours for each day in a column of their own. Then a slip on
one day is easy to find later.

```figure
(still
  (text 60 50 "Day" 'left 'small 'bold) (text 240 50 "paid hours" 'right 'small 'bold)
  (text 60 80 "Mon" 'left 'small) (text 60 104 "Tue" 'left 'small) (text 60 128 "Wed" 'left 'small)
  (text 240 80 "8" 'right 'body)
  (text 240 104 "8" 'right 'body)
  (text 240 128 "6" 'right 'body))
(if (>= (said) 1)
  (begin
    (line 60 140 250 140 'ink 1.5)
    (text 60 164 "week" 'left 'small 'bold)
    (text 240 164 "22" 'right 'body 'bold)))
(if (>= (said) 2) (text 160 204 "one column per day's hours" 'centre 'small))
```

---

## A rate with cents

Now the pay. Say the rate is 15 dollars 50 an hour, for the 22 hours.

Split the rate. 22 times 15 is 330. And 22 times 50 cents is 11
dollars. Together, the pay is 341 dollars.

The slip is to drop the cents and work out 22 times 15 alone. That
gives 330: 11 dollars short.

```figure
(still (text 160 50 "22 h at 15.50" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 92 "22 x 15 = 330" 'centre 'small)
    (text 160 116 "22 x 0.50 = 11" 'centre 'small)
    (text 160 148 "330 + 11 = 341" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 196 "not 330: keep the cents" 'centre 'small))
```

---

## Estimate to check

Before you trust a calculator, estimate. Round 22 hours to 20, and the
rate to 15. Twenty times 15 is 300, plus a bit.

So 341 dollars is about right. An answer of 3410, or 34 dollars 10,
would be a typing slip: the point in the wrong place.

A payslip is worth the same quick check.

```figure
(still
  (text 160 50 "about 20 x 15 = 300" 'centre 'body 'bold)
  (text 160 74 "plus a bit" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 116 "341: about right" 'centre 'body 'bold)
    (text 160 146 "3410 or 34.10: a slip" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "check a payslip the same way" 'centre 'small))
```

---

## Minutes in the hours

Hours are not always whole. Say you work 6 hours 45 minutes at 16
dollars an hour.

First write the time in decimal hours. Forty-five minutes is three
quarters of an hour, so the time is 6.75 hours.

Then 6 times 16 is 96, and three quarters of 16 is 12. The pay is 108
dollars.

Typing 6.45 instead treats 45 minutes as 45 hundredths of an hour. It
gives 103 dollars 20, which is too little.

```figure
(still (text 160 46 "6 h 45 min at 16" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 84 "45 min = 0.75 h: 6.75 h" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 112 "6 x 16 = 96   0.75 x 16 = 12" 'centre 'small)
    (text 160 144 "pay: 108" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 190 "6.45 x 16 = 103.20: too little" 'centre 'small))
```

---

## Overtime

Some jobs pay more for overtime: hours over a set number in a week.
Here is a made-up example. The first 40 hours are paid at 20 dollars.
Each hour after that is paid at 1.5 times the rate: 30 dollars.

Say you work 43 hours. The first 40 at 20 dollars make 800.

The overtime is 43 take away 40: 3 hours. At 30 dollars, that is 90.

The pay is 800 and 90: 890 dollars. Only the hours over 40 are paid at
the higher rate, not all 43.

```figure
(still
  (rect 30 70 200 30 'grey) (frame 30 70 200 30 'ink 1)
  (text 130 90 "40 h at 20" 'centre 'small))
(if (>= (said) 1) (text 130 126 "800" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (rect 230 70 15 30 'warm) (frame 230 70 15 30 'ink 1)
    (text 250 60 "3 h" 'centre 'small)
    (text 250 126 "90" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 180 "800 + 90 = 890" 'centre 'big 'bold))
```

---

## In short

Pay is hours times the hourly rate. For each day, count from start to
finish, and take off any unpaid break.

Add the days. Then multiply by the rate, keeping the cents, and
estimate to check.

Next, the practice: a late shift, and a day with 15 extra minutes.

```figure
(still
  (text 160 60 "pay = hours x rate" 'centre 'body 'bold)
  (text 160 100 "each day: finish - start - break" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 124 "add the days" 'centre 'small)
    (text 160 148 "multiply, then estimate" 'centre 'small 'bold)))
```
