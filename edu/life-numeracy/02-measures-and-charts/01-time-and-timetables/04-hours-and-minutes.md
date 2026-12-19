# Hours and minutes

```lesson
(objective "Convert between hours and minutes, including times written as decimals of an hour.")
(minutes 20)
(keywords "unit (of measure)" "convert")
```

You can change hours into minutes and back, even when the hours are written as a decimal like 1.5.

A **unit** of measure is a fixed amount we count in, like an hour or a minute. To **convert** a measure is to write the same amount in a different unit. 1 hour is 60 minutes, so:

- hours to minutes: multiply by 60;
- minutes to hours: divide by 60.

$$ 3 * 60 = 180 $$

```check
(number
  (ask "A course takes 4 hours. How many minutes is that?")
  (answer 240) (unit "minutes") (from "4 * 60")
  (wrong-if 400 "That treats an hour as 100 minutes. An hour is 60 minutes: 4 * 60.")
  (hint "Multiply by 60."))
```

---

## Decimal hours

Work records and some apps write time in decimal hours: 1.5 hours, 7.25 hours. The part after the point is a fraction of an hour, not minutes.

- 0.5 hour is half of 60 minutes: 30 minutes.
- 0.25 hour is a quarter: 15 minutes.
- 0.75 hour is three quarters: 45 minutes.

```figure
(clock-dial 160 115 90)
(wedge 160 115 60 90 -180 'cool)
(clock-hands 160 115 90 0 45)
(caption "0.75 of an hour is 45 minutes")
```

```check
(choice
  (ask "A job sheet says 2.5 hours. How long is that?")
  (right "2 hours 30 minutes" (true "0.5 * 60 = 30"))
  (wrong "2 hours 50 minutes"
    "The .5 is half an hour, not 50 minutes. Half of 60 minutes is 30.")
  (wrong "2 hours 5 minutes"
    "The .5 is a fraction of an hour: 0.5 * 60 = 30 minutes.")
  (hint "What is half of an hour?"))
```

---

## Any decimal

For any decimal, multiply the part after the point by 60.

$$ 0.2 * 60 = 12 $$

So 1.2 hours is 1 hour 12 minutes.

```check
(number
  (ask "How many minutes are in 0.4 of an hour?")
  (answer 24) (unit "minutes") (from "0.4 * 60")
  (wrong-if 40 "0.4 is 4 tenths of an hour, not 40 minutes. 0.4 * 60 = 24.")
  (hint "Multiply 0.4 by 60."))
```

---

## Minutes to decimal hours

To go the other way, divide the minutes by 60. 45 minutes is 45/60 = 0.75 hour.

```example
(example
  (problem "You worked 7 hours 20 minutes. Write it in decimal hours.")
  (step "The 7 whole hours stay 7.")
  (step "20 minutes is 20/60 of an hour.")
  (step "20 ÷ 60 = 0.333..., about 0.33.")
  (answer "About 7.33 hours."))
```

```check
(number
  (ask "Now you: write 3 hours 45 minutes in decimal hours.")
  (answer 3.75) (unit "hours") (from "3 + 45/60")
  (wrong-if 3.45 "The 45 is minutes, not hundredths of an hour. 45/60 = 0.75.")
  (hint "Divide 45 by 60, then add the 3 hours."))
```

---

## Practice

```check
(number
  (ask "A video is 150 minutes long. How many hours is that, as a decimal?")
  (answer 2.5) (unit "hours") (from "150 / 60")
  (wrong-if 1.5 "Divide 150 by 60: 60 goes into 150 two and a half times.")
  (wrong-if 2.3 "That reads 150 minutes as 2 hours 30 minutes, which is right, but 30 minutes is 0.5 hour, not 0.3.")
  (hint "Divide by 60."))
```

```check
(number
  (ask "A phone says you walked for 1.2 hours. How many minutes is that?")
  (answer 72) (unit "minutes") (from "1.2 * 60")
  (wrong-if 80 "That reads 1.2 hours as 1 hour 20 minutes. 0.2 hour is 0.2 * 60 = 12 minutes, so 60 + 12.")
  (hint "Multiply by 60."))
```

---

```check
(choice
  (ask "Which is longer: 1.3 hours or 1 hour 25 minutes?")
  (right "1 hour 25 minutes" (true "25 > 0.3 * 60"))
  (wrong "1.3 hours"
    "0.3 hour is only 18 minutes, so 1.3 hours is 1 hour 18 minutes. That is less than 1 hour 25.")
  (wrong "They are the same"
    "They would be the same only if 0.3 hour were 25 minutes. It is 0.3 * 60 = 18 minutes.")
  (hint "Change 0.3 hour into minutes."))
```

To convert, multiply hours by 60 to get minutes, and divide minutes by 60 to get hours.

# Lecture

## The same time, two ways

A film is 2 hours long. Or is it 120 minutes? Both are true. They are
the same amount of time, written in different units.

A unit of measure is a fixed amount we count in, such as an hour or a
minute. To convert a measure is to write the same amount in a
different unit.

For time, one fact does all the work: 1 hour is 60 minutes.

```figure
(still
  (text 160 60 "2 hours" 'centre 'big 'bold)
  (text 160 88 "=" 'centre 'body)
  (text 160 116 "120 minutes" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 160 "the same amount, a different unit" 'centre 'small))
(if (>= (said) 2) (text 160 200 "1 hour = 60 minutes" 'centre 'body 'bold))
```

---

## Hours to minutes

To change hours into minutes, multiply by 60. Three hours is 3 times
60: 180 minutes.

A minute is smaller than an hour, so it takes more of them. The number
of minutes is always bigger than the number of hours.

The slip is to think in hundreds. Three hours is not 300 minutes. An
hour has 60 minutes, not 100.

```figure
(still
  (text 160 50 "hours x 60 = minutes" 'centre 'body 'bold)
  (text 160 90 "3 x 60 = 180" 'centre 'body))
(if (>= (said) 1)
  (begin
    (rect 40 116 240 16 'grey) (frame 40 116 240 16 'ink 1)
    (text 160 150 "smaller unit, bigger number" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "not 300: 60, not 100" 'centre 'small 'bold))
```

---

## Minutes to hours

To go the other way, divide by 60.

A long drive takes 210 minutes. 210 divided by 60 is 3 and a half: 3.5
hours, or 3 hours 30 minutes.

Check with the other direction. Three and a half times 60 is 180 and
30: 210 minutes.

```figure
(still (text 160 50 "minutes / 60 = hours" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "210 / 60 = 3.5" 'centre 'body)
    (text 160 122 "3 h 30 min" 'centre 'small)))
(if (>= (said) 2) (text 160 176 "check: 3.5 x 60 = 210" 'centre 'small))
```

---

## Decimal hours

Work records and some apps write time in decimal hours, such as 1.5
hours or 7.25 hours.

The part after the point is a fraction of an hour, not minutes. Half an
hour, 0.5, is half of 60 minutes: 30 minutes.

A quarter of an hour, 0.25, is 15 minutes. Three quarters, 0.75, is 45
minutes.

```figure
(still (clock-dial 160 104 76))
(define q (if (= (said) 2) (if (< (modulo (seconds) 4) 2) 0.25 0.75) 0.5))
(if (>= (said) 1)
  (begin
    (wedge 160 104 52 90 (- 90 (* 360 q)) 'cool)
    (clock-hands 160 104 76 0 (* 60 q))))
(if (= (said) 0) (text 160 206 "1.5 h   7.25 h" 'centre 'body))
(if (= (said) 1) (text 160 206 "0.5 h = 30 min" 'centre 'body 'bold))
(if (= (said) 2) (text 160 206 "0.25 h = 15 min   0.75 h = 45 min" 'centre 'small 'bold))
```

---

## Any decimal

For any decimal, multiply the part after the point by 60.

It helps to know one tenth. A tenth of an hour, 0.1, is 6 minutes.
So 0.2 of an hour is 12 minutes, and 1.2 hours is 1 hour 12 minutes.

And 0.6 of an hour is 6 tenths: 36 minutes.

```figure
(define n (if (>= (said) 2) 6 (if (>= (said) 1) 2 0)))
(still
  (text 160 50 "one hour, in tenths" 'centre 'small)
  (text 52 122 "6 min" 'centre 'small)
  (text 160 204 "part after the point x 60" 'centre 'small))
(nu1-strip 40 66 240 32 n (- 10 n) 'warm 'paper)
(if (= (said) 1) (text 160 170 "0.2 h = 2 x 6 = 12 min" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 170 "0.6 h = 6 x 6 = 36 min" 'centre 'body 'bold))
```

---

## The slip

The common slip is to read the digits after the point as minutes.

A job sheet says 2.5 hours. That is not 2 hours 50 minutes. It is 2
hours and half an hour: 2 hours 30 minutes.

And 7.25 hours is not 7 hours 25 minutes. A quarter of an hour is 15
minutes, so it is 7 hours 15.

```figure
(still (text 160 50 "after the point: part of an hour" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "2.5 h = 2 h 30 min" 'centre 'body 'bold)
    (text 160 120 "not 2 h 50" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 164 "7.25 h = 7 h 15 min" 'centre 'body 'bold)
    (text 160 188 "not 7 h 25" 'centre 'small)))
```

---

## Minutes to decimal hours

To write minutes as decimal hours, divide the minutes by 60.

Fifteen minutes is 15 over 60: 0.25 of an hour. Forty-five minutes
is 0.75.

Say you worked 6 hours 40 minutes. The 6 whole hours stay 6. Then 40
divided by 60 is 0.666, and so on: about 0.67. So the time is
about 6.67 hours.

```figure
(still (text 160 50 "minutes / 60" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 90 "15 min = 0.25 h   45 min = 0.75 h" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 138 "6 h 40 min" 'centre 'body)
    (text 160 162 "40 / 60 = 0.666..." 'centre 'small)
    (text 160 192 "about 6.67 h" 'centre 'body 'bold)))
```

---

## A time sheet, slowly

Here is one slowly. A time sheet says 4.8 hours. How long is that in
hours and minutes?

The whole hours: 4. The part after the point: 0.8 times 60 is 48. So
it is 4 hours 48 minutes.

In minutes alone, 4 hours is 240 minutes. Add the 48: 288 minutes.

Check: 288 divided by 60 is 4.8. It agrees.

```figure
(still (text 160 44 "4.8 hours" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 84 "0.8 x 60 = 48" 'centre 'small)
    (text 160 108 "4 h 48 min" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 148 "240 + 48 = 288 min" 'centre 'body))
(if (>= (said) 3) (text 160 190 "check: 288 / 60 = 4.8" 'centre 'small))
```

---

## In short

To convert hours to minutes, multiply by 60. To convert minutes to
hours, divide by 60.

In decimal hours, the part after the point is a fraction of an hour.
Multiply it by 60 for the minutes.

Next, the practice: a video, a walk, and which of two times is longer.

```figure
(still
  (text 160 60 "hours x 60 = minutes" 'centre 'body 'bold)
  (text 160 88 "minutes / 60 = hours" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 140 "0.5 h = 30 min, not 50" 'centre 'small))
```
