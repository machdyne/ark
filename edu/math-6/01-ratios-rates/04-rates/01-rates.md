# Rates

```lesson
(objective "Describe a rate as a ratio of two quantities in different units, with rate language such as \"60 miles per 2 hours\" and \"5 dollars per hamburger\".")
(standards "6.RP.A.2")
(minutes 20)
(keywords "rate")
```

You can describe a ratio of two different kinds of measures as a rate.

Some ratios compare quantities in the same unit, such as 2 cups of
flour to 3 cups of sugar. Others compare quantities in different units:

- 60 miles in 2 hours (miles and hours)
- 12 dollars for 3 pounds (dollars and pounds)

A **rate** is a ratio of two quantities measured in different units.

```check
(choice
  (ask "Which is a rate?")
  (right "12 dollars for 3 pounds of cheese")
  (wrong "2 cups of flour to 3 cups of sugar" "Both quantities are in cups, the same unit. A rate compares quantities in different units, such as dollars and pounds.")
  (wrong "5 meters to 8 meters" "Both are meters. A rate compares two different units.")
  (hint "Look for two different units."))
```

---

## Rate language

Rates use the word **per**, which says "for each" or "for every".

- "60 miles per 2 hours": 60 miles for every 2 hours.
- "5 dollars per hamburger": 5 dollars for each hamburger.

The units go with their numbers, in the order of the words: 60 with
miles, 2 with hours.

```check
(choice
  (ask "A pump moves 30 gallons in 5 minutes. Which says the same?")
  (right "30 gallons per 5 minutes")
  (wrong "5 gallons per 30 minutes" "The numbers are swapped. 30 goes with gallons and 5 with minutes.")
  (wrong "30 minutes per 5 gallons" "The units are swapped. The pump moves 30 gallons, in 5 minutes.")
  (hint "Keep each number with its unit."))
```

---

## A rate is still a ratio

A rate works like any ratio. You can make equivalent rates with a ratio
table. 60 miles per 2 hours is the same as 120 miles per 4 hours, and
30 miles per 1 hour.

| miles | 30 | 60 | 120 |
|---|---|---|---|
| hours | 1 | 2 | 4 |

```check
(number
  (ask "A bus goes 60 miles per 2 hours and keeps that up for 6 hours. How many miles does it go?")
  (answer 180) (from "60 * 3") (unit "miles")
  (true "2 * 3 = 6")
  (wrong-if 64 "64 adds 4 miles, as 2 + 4 = 6. 6 hours is 3 times 2 hours, so the miles are 3 times 60.")
  (wrong-if 360 "360 is 60 × 6. But 60 miles take 2 hours, not 1.")
  (hint "6 hours is 2 hours × 3."))
```

---

## Worked example

```example
(example
  (problem "Describe \"8 dollars for 2 tickets\" as a rate in two ways.")
  (step "The units are dollars and tickets: different units, so it is a rate.")
  (step "With per: 8 dollars per 2 tickets.")
  (step "Divide both by 2: 4 dollars for every 1 ticket.")
  (answer "8 dollars per 2 tickets, or 4 dollars per ticket"))
```

Now one to finish: 15 dollars for 3 notebooks.

```check
(number
  (ask "15 dollars for 3 notebooks is how many dollars per notebook?")
  (answer 5) (from "15 ÷ 3") (unit "dollars")
  (wrong-if 45 "45 is 15 × 3. Per notebook is for 1 notebook: divide 15 by 3.")
  (wrong-if 12 "12 is 15 - 3. Share 15 dollars among 3 notebooks.")
  (hint "Divide both numbers by 3."))
```

---

## Practice

```check
(choice
  (ask "Which is NOT a rate?")
  (right "3 boys to 4 girls in a class")
  (wrong "48 words per 2 minutes" "Words and minutes are different units, so this is a rate.")
  (wrong "9 dollars per 3 pounds" "Dollars and pounds are different units, so this is a rate.")
  (wrong "100 meters per 20 seconds" "Meters and seconds are different units, so this is a rate.")
  (hint "Which one counts the same kind of thing on both sides: people?"))
```

```check
(number
  (ask "A faucet drips 10 cups per 4 hours. How many cups per 12 hours?")
  (answer 30) (from "10 * 3") (unit "cups")
  (true "4 * 3 = 12")
  (wrong-if 18 "18 adds 8, as 4 + 8 = 12. 12 hours is 3 times 4 hours.")
  (hint "12 = 4 × 3."))
```

So: a rate is a ratio of quantities in different units, said with "per", which says "for each" or "for every".

# Lecture

## On the road

A car drives 60 miles in 2 hours. That compares two amounts, so it is
a ratio.

But look at the units. One amount is in miles. The other is in hours.
They measure different things.

A ratio of two amounts in different units has a special name. It is
called a rate.

```figure
(still
  (line 30 120 290 120 'ink 1.5)
  (text 160 30 "60 miles in 2 hours" 'centre 'body 'bold))
(define t (modulo (seconds) 5))
(define cx (+ 40 (* 220 (/ (min t 4) 4))))
(rect (- cx 14) 102 28 12 'grey)
(circle (- cx 8) 116 4 'ink)
(circle (+ cx 8) 116 4 'ink)
(if (>= (said) 1)
  (begin
    (text 80 160 "miles" 'centre 'body)
    (text 240 160 "hours" 'centre 'body)
    (text 160 160 "and" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "a rate" 'centre 'big 'bold))
```

---

## The same unit or not

2 cups of flour to 3 cups of sugar is a ratio. Both amounts are in
cups. It is not a rate.

12 dollars for 3 pounds of cheese is a rate. Dollars and pounds are
different units.

So to spot a rate, look for two different units.

```figure
(text 160 50 "2 cups to 3 cups" 'centre 'body 'bold)
(text 160 72 "the same unit: a ratio" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 120 "12 dollars for 3 pounds" 'centre 'body 'bold)
    (text 160 142 "different units: a rate" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "look for two different units" 'centre 'small 'bold))
```

---

## The word per

Rates often use the word "per". Per means "for each" or "for every".

5 dollars per hamburger means 5 dollars for each hamburger.

60 miles per 2 hours means 60 miles for every 2 hours.

```figure
(text 160 50 "per = for each, for every" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "5 dollars per hamburger" 'centre 'body)
    (text 160 120 "5 dollars for each hamburger" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 165 "60 miles per 2 hours" 'centre 'body)
    (text 160 185 "60 miles for every 2 hours" 'centre 'small)))
```

---

## Keep each number with its unit

A pump moves 30 gallons in 5 minutes. As a rate, that is 30 gallons per
5 minutes.

It is easy to mix them up. "5 gallons per 30 minutes" swaps the
numbers. That is a much slower pump.

So keep each number glued to its unit: 30 with gallons, 5 with minutes.

```figure
(text 160 60 "30 gallons per 5 minutes" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 110 "5 gallons per 30 minutes" 'centre 'body)
    (line 60 106 260 106 'bad 2)
    (text 160 132 "swapped: a much slower pump" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "30 with gallons, 5 with minutes" 'centre 'small 'bold))
```

---

## A rate is a ratio

A rate works just like any ratio. You can make equivalent rates.

Look at two number lines that line up. Miles are on top, hours below.
Every 2 hours, the car adds 60 miles.

60 miles per 2 hours is the same as 120 miles per 4 hours. It is also
the same as 30 miles per 1 hour.

```figure
(define t (modulo (seconds) 6))
(define f (/ (min t 4) 4))
(m6p1-dnl 70 290 80 4 "miles" "hours"
  (if (>= (said) 2) '("0" "30" "60" "90" "120") '("0" "" "60" "" "120"))
  (if (>= (said) 2) '("0" "1" "2" "3" "4") '("0" "" "2" "" "4")))
(if (>= (said) 1)
  (begin
    (circle (lerp 70 290 f) 80 5 'warm)
    (circle (lerp 70 290 f) 130 5 'warm)))
(if (>= (said) 2) (text 160 220 "30 miles per 1 hour" 'centre 'body 'bold))
```

---

## Per one

A rate is often easiest to use for just one. 8 dollars for 2 tickets is
a rate.

Divide both numbers by 2. You get 4 dollars for 1 ticket.

So you can say 8 dollars per 2 tickets, or 4 dollars per ticket. They
mean the same thing.

```figure
(m6p1-table 40 70 90 70 (if (>= (said) 1) '(("dollars" "8" "4") ("tickets" "2" "1")) '(("dollars" "8") ("tickets" "2"))))
(if (>= (said) 1)
  (begin
    (m6p1-hop 40 70 90 70 0 1 -1 "/ 2")
    (m6p1-hop 40 122 90 70 0 1 1 "/ 2")))
(if (>= (said) 2) (text 160 205 "4 dollars per ticket" 'centre 'body 'bold))
```

---

## An example, slowly

A bus goes 60 miles per 2 hours. It keeps that up for 6 hours. How far
does it go?

6 hours is 3 times 2 hours. So the miles are 3 times 60.

3 times 60 is 180 miles.

Watch out for 360. That is 60 times 6. But 60 miles takes 2 hours, not
1.

```figure
(m6p1-table 40 70 90 70 '(("miles" "60" "?") ("hours" "2" "6")))
(if (>= (said) 1)
  (begin
    (m6p1-hop 40 70 90 70 0 1 -1 "x 3")
    (m6p1-hop 40 122 90 70 0 1 1 "x 3")))
(if (>= (said) 2) (text 160 190 "3 x 60 = 180 miles" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 220 "not 60 x 6 = 360" 'centre 'small))
```

---

## Rates all around

You see rates every day. A speed sign in miles per hour is a rate.

A price in dollars per pound, at the store, is a rate.

Even your heartbeat is a rate: beats per minute.

Each one says how much of one thing goes with each one of another.

```figure
(still
  (frame 30 40 70 86 'ink 2)
  (text 65 62 "SPEED" 'centre 'tiny 'bold)
  (text 65 76 "LIMIT" 'centre 'tiny 'bold)
  (text 65 110 "30" 'centre 'big 'bold))
(text 65 145 "miles per hour" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (frame 125 60 70 50 'ink 1.5)
    (text 160 82 "apples" 'centre 'tiny)
    (text 160 100 "$2 / lb" 'centre 'small 'bold)
    (text 160 145 "dollars per pound" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (circle (+ 255 0) 85 (+ 14 (* 3 (abs (sin (* 4 (seconds)))))) 'bad)
    (text 255 145 "beats per minute" 'centre 'tiny)))
(if (>= (said) 3) (text 160 200 "how much for each one" 'centre 'body 'bold))
```

---

## In short

A rate is a ratio of two amounts in different units.

You say it with "per", which means "for each" or "for every".

And it works like any ratio: multiply or divide both numbers by the
same number.

```figure
(text 160 60 "a rate: two different units" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 110 "per = for each, for every" 'centre 'body))
(if (>= (said) 2) (text 160 160 "x or / both by the same number" 'centre 'body))
```
