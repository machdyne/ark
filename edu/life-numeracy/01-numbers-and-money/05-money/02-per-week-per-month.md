# Per week, per month, per year

```lesson
(objective "Change amounts between per week, per month and per year.")
(minutes 20)
```

Pay comes weekly, rent monthly and some bills yearly: to put them in
one budget, change them all to the same period.

A year has 12 months and 52 weeks (and 1 or 2 days more). So:

- per month to per year: multiply by 12;
- per week to per year: multiply by 52;
- per year to per month: divide by 12.

```check
(number
  (ask "A gym costs 35 dollars a month. How much is that per year?")
  (answer 420) (unit "dollars") (from "35 * 12")
  (wrong-if 1820 "That uses 52, the weeks in a year. The gym is paid monthly, and there are 12 months in a year.")
  (wrong-if 2.92 "Going from a month to a year makes the amount bigger: multiply by 12.")
  (hint "How many months are in a year?"))
```

---

## A month is not 4 weeks

Most months are a little longer than 4 weeks. 4 weeks is 28 days, but
months have 28 to 31 days. So weekly pay times 4 is usually a little less
than a month's pay.

To change per week to per month more closely, go through the year: multiply
by 52, then divide by 12.

```example
(example
  (problem "You earn 600 dollars a week. How much is that per month?")
  (step "Per year: 600 * 52 = 31200 dollars.")
  (step "Per month: 31200 ÷ 12 = 2600 dollars.")
  (answer "2600 dollars a month (not 2400, which is only 4 weeks)"))
```

```check
(number
  (ask "A bill is 30 dollars a week. How much is it per month? Multiply by 52, then divide by 12.")
  (answer 130) (unit "dollars") (from "30 * 52 / 12")
  (wrong-if 120 "120 is 4 weeks. Most months are longer than 4 weeks: 30 * 52 ÷ 12 = 130.")
  (hint "Per year first: 30 * 52 = 1560.")
  (hint "Then divide by 12."))
```

---

## A yearly bill, month by month

A bill paid once a year can be planned for each month: divide it by
12 and put that much aside every month.

```example
(example
  (problem "Car insurance is 900 dollars a year. How much should you put aside each month?")
  (step "900 ÷ 12 = 75.")
  (answer "75 dollars a month"))
```

```example
(example
  (problem "A yearly license costs 156 dollars. How much is that per week?")
  (step "Per week: divide by the 52 weeks in a year.")
  (step (number (ask "156 ÷ 52 = ?") (answer 3) (unit "dollars") (from "156 / 52")
    (wrong-if 13 "13 is 156 ÷ 12, the amount per month. Per week, divide by 52.")))
  (answer "3 dollars a week"))
```

---

## Practice

```check
(number
  (ask "Rent is 1200 dollars a month. How much is it per year?")
  (answer 14400) (unit "dollars") (from "1200 * 12")
  (wrong-if 100 "Going from a month to a year makes the amount bigger. Multiply by 12.")
  (hint "Multiply by 12."))
```

```check
(number
  (ask "A streaming service is 120 dollars a year. How much is that per month?")
  (answer 10) (unit "dollars") (from "120 / 12")
  (wrong-if 1440 "A month is less than a year, so the amount per month is smaller. Divide by 12.")
  (hint "Divide by 12."))
```

```check
(choice
  (ask "Job A pays 500 dollars a week. Job B pays 2100 dollars a month. Which pays more over a year?")
  (right "Job A: 26000 dollars a year" (true "500 * 52 > 2100 * 12"))
  (wrong "Job B, because 4 weeks of A is only 2000 dollars" (false "2100 * 12 > 500 * 52") "A month is more than 4 weeks. By the year, A pays 500 * 52 = 26000 and B pays 2100 * 12 = 25200, so A pays more.")
  (wrong "They pay the same" (false "500 * 52 = 2100 * 12") "500 * 52 = 26000 and 2100 * 12 = 25200: they differ by 800 dollars a year.")
  (hint "Work out each per year."))
```

Change amounts to the same period before you compare or add them:
times 12 for months to a year, times 52 for weeks.

# Lecture

## Different clocks

Money moves on different clocks. Pay may come every week. Rent is due
every month. Some bills, such as insurance, come once a year.

To put them in one budget, or to compare them, change them all to the
same period first. Adding a weekly amount to a monthly one gives a
number that means nothing.

```figure
(still
  (text 40 70 "pay" 'left 'body)
  (text 280 70 "per week" 'right 'small)
  (text 40 104 "rent" 'left 'body)
  (text 280 104 "per month" 'right 'small)
  (text 40 138 "insurance" 'left 'body)
  (text 280 138 "per year" 'right 'small))
(if (>= (said) 1) (text 160 196 "first: the same period" 'centre 'body 'bold))
```

---

## The year in the middle

The easiest way is to go through the year. A year has 12 months.

It also has 52 weeks. Fifty-two times 7 is 364 days, so a year is 52
weeks and 1 or 2 days more. For money, 52 is close enough.

```figure
(still
  (text 160 46 "one year" 'centre 'small 'bold)
  (for-range 0 12 (lambda (i) (frame (+ 40 (* 20 i)) 56 20 30 'ink 1)))
  (text 300 76 "12" 'right 'small))
(if (>= (said) 1)
  (begin
    (line 40 120 280 120 'ink 1.5)
    (for-range 0 53 (lambda (i) (line (+ 40 (* (/ 240 52) i)) 112 (+ 40 (* (/ 240 52) i)) 120 'ink 1)))
    (text 160 144 "52 weeks" 'centre 'small)
    (text 160 190 "52 x 7 = 364: 1 or 2 days more" 'centre 'small)))
```

---

## Up to a year: multiply

From a month to a year, multiply by 12. From a week to a year,
multiply by 52.

A gym costs 35 dollars a month. Over a year that is 35 times 12: 420
dollars.

A common slip is to use the wrong number. The gym is paid monthly, so
use 12, the months in a year. Using 52 would give 1820 dollars, far too
much.

```figure
(still
  (text 160 50 "month to year: x 12" 'centre 'body)
  (text 160 76 "week to year: x 52" 'centre 'body))
(if (>= (said) 1) (text 160 130 "35 x 12 = 420 a year" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 180 "not 35 x 52: it is monthly" 'centre 'small))
```

---

## Down from a year: divide

Going the other way, divide. From a year to a month, divide by 12.
From a year to a week, divide by 52.

Car insurance is 900 dollars a year. Divided by 12, that is 75 dollars
a month. Put 75 aside every month, and the bill is covered when it
comes.

A yearly license of 156 dollars is 156 divided by 52: 3 dollars a week.

```figure
(still
  (text 160 50 "year to month: / 12" 'centre 'body)
  (text 160 76 "year to week: / 52" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 124 "900 / 12 = 75 a month" 'centre 'body 'bold)
    (for-range 0 12 (lambda (i) (rect (+ 40 (* 20 i)) 140 16 16 'warm)))))
(if (>= (said) 2) (text 160 196 "156 / 52 = 3 a week" 'centre 'body))
```

---

## Bigger or smaller?

If you forget whether to multiply or divide, ask one question. Should
the answer be bigger or smaller?

A year is longer than a month, so a yearly amount is bigger. A
streaming service at 120 dollars a year is 10 dollars a month, not 1440.

Longer period, bigger amount: multiply. Shorter period, smaller amount:
divide.

```figure
(still
  (rect 40 60 240 24 'grey) (frame 40 60 240 24 'ink 1)
  (text 160 52 "a year: 120" 'centre 'small))
(if (>= (said) 1)
  (begin
    (rect 40 120 20 24 'warm) (frame 40 120 20 24 'ink 1)
    (text 70 137 "a month: 10" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 160 180 "longer: multiply" 'centre 'small 'bold)
    (text 160 202 "shorter: divide" 'centre 'small 'bold)))
```

---

## A month is not 4 weeks

Here is a trap. It is tempting to think of a month as 4 weeks.

But 4 weeks is only 28 days, and months have 28 to 31 days. Most months
are a little longer than 4 weeks.

On average, a month is 52 divided by 12 weeks: about 4 and a third. So
a weekly amount times 4 comes out a little short of a month.

```figure
(still
  (grid 104 36 7 4 16)
  (text 160 140 "4 weeks = 28 days" 'centre 'small))
(if (>= (said) 1)
  (begin
    (for-range 0 3 (lambda (i) (rect (+ 104 (* 16 i)) 100 16 16 'warm)))
    (frame 104 100 48 16 'ink 1)
    (text 160 164 "most months: a few days more" 'centre 'small)))
(if (>= (said) 2) (text 160 202 "52 / 12 = about 4.33 weeks" 'centre 'body 'bold))
```

---

## Weekly pay, slowly

Here is one slowly. You earn 600 dollars a week. How much is that a
month?

First, the year: 600 times 52. That is 30,000 for 50 weeks and 1200
for the other 2: 31,200 dollars.

Then the month: 31,200 divided by 12 is 2600 dollars.

Times 4 would have given 2400, which is 200 dollars short. That is the
pay for the few days that 4 weeks leaves out.

```figure
(still (text 160 44 "600 a week" 'centre 'body))
(if (>= (said) 1) (text 160 84 "600 x 52 = 31,200 a year" 'centre 'body))
(if (>= (said) 2) (text 160 124 "31,200 / 12 = 2600 a month" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 170 "not 600 x 4 = 2400" 'centre 'small)
    (text 160 192 "4 weeks leaves days out" 'centre 'small)))
```

---

## Comparing two jobs

The year is also the fair way to compare. Job A pays 450 dollars a
week. Job B pays 1900 dollars a month.

Four weeks of A is only 1800, so B can look better. But take each to a
year. A: 450 times 52 is 23,400. B: 1900 times 12 is 22,800.

Over a year, A pays 600 dollars more. Whatever you choose, compare
over the same period.

```figure
(still
  (text 30 60 "A: 450 a week" 'left 'small)
  (text 30 124 "B: 1900 a month" 'left 'small))
(if (>= (said) 1)
  (begin
    (rect 30 68 234 20 'warm) (frame 30 68 234 20 'ink 1)
    (text 30 104 "x 52 = 23,400" 'left 'small)
    (rect 30 132 228 20 'grey) (frame 30 132 228 20 'ink 1)
    (text 30 168 "x 12 = 22,800" 'left 'small)))
(if (>= (said) 2) (text 160 204 "A: 600 more a year" 'centre 'body 'bold))
```

---

## In short

To add or compare amounts, change them to the same period first.

Up to a year, multiply: by 12 from months, by 52 from weeks. Down from
a year, divide. For a weekly amount per month, go through the year:
times 52, then divided by 12.

Next, the practice: rent, streaming, and two more jobs.

```figure
(still (text 160 60 "the same period first" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "to a year: x 12 or x 52" 'centre 'small)
    (text 160 124 "from a year: / 12 or / 52" 'centre 'small)
    (text 160 148 "week to month: x 52 / 12" 'centre 'small 'bold)))
```
