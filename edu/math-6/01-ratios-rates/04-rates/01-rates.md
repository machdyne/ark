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
