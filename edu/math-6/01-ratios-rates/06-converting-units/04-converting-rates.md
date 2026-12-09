# Converting rates

```lesson
(objective "Convert a rate to other units, such as 60 miles per hour = 1 mile per minute, or 3 dollars per pound to cents per ounce.")
(standards "6.RP.A.3d" "6.RP.A.3b")
(minutes 30)
```

You can write a rate in other units by converting one unit at a time.

A car goes at a constant speed of 60 miles per hour. What is that in
miles per minute?

- 60 miles per hour is 60 miles per 60 minutes.
- Divide both by 60: 1 mile per 1 minute.

```figure
(m6p1-dnl 90 290 80 4 "miles" "minutes" '("0" "15" "30" "45" "60") '("0" "15" "30" "45" "60"))
(caption "60 miles per 60 minutes")
```

```check
(number
  (ask "A train goes at a constant speed of 120 miles per hour. How many miles per minute is that?")
  (answer 2) (from "120 ÷ 60") (unit "miles per minute")
  (wrong-if 7200 "7,200 is 120 × 60. In 1 minute the train goes less than in 1 hour: divide by 60.")
  (wrong-if 60 "60 is the minutes in an hour. 120 miles per 60 minutes is 2 miles per minute.")
  (hint "120 miles per 60 minutes."))
```

---

## Converting the top unit

3 dollars per pound in cents per pound: 1 dollar is 100 cents, so 3
dollars is 300 cents. That is 300 cents per pound.

Then the bottom unit: 1 pound is 16 ounces. 300 cents per 16 ounces is

$$ 300 ÷ 16 = 18.75 $$

18.75 cents per ounce.

```check
(number
  (ask "Cheese costs 4 dollars per pound. How many cents per ounce is that?")
  (answer 25) (from "400 ÷ 16") (unit "cents")
  (wrong-if 0.25 "0.25 is dollars per ounce, 4 ÷ 16. In cents: 400 cents ÷ 16 = 25.")
  (wrong-if 64 "64 is 4 × 16. An ounce is a part of a pound, so it costs less: divide.")
  (hint "4 dollars = 400 cents. Share among 16 ounces."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of weight (avoirdupois): 1 pound = 16 ounces")
```

---

## Going up to a bigger unit of time

A hose gives 2 liters per minute. In liters per hour: 1 hour is 60
minutes, so the hose gives 60 times as much in an hour.

$$ 2 * 60 = 120 $$

120 liters per hour.

```check
(number
  (ask "A runner goes at a constant speed of 5 meters per second. How many meters per minute is that?")
  (answer 300) (from "5 * 60") (unit "meters per minute")
  (wrong-if 12 "12 is 60 ÷ 5. In a minute, 60 seconds, the runner goes 60 times as far as in 1 second.")
  (wrong-if 65 "65 is 5 + 60. Each of the 60 seconds adds 5 meters: 5 × 60.")
  (hint "60 seconds in a minute."))
```

---

## Worked example

```example
(example
  (problem "A snail moves at a constant speed of 3 feet per minute. How many inches per second is that?")
  (step "Top unit: 3 feet = 3 × 12 = 36 inches. So 36 inches per minute.")
  (step "Bottom unit: 1 minute = 60 seconds. So 36 inches per 60 seconds.")
  (step "Per 1 second: 36 ÷ 60 = 0.6.")
  (answer "0.6 inch per second"))
```

Now one to finish: a printer prints 180 pages per hour.

```check
(number
  (ask "How many pages per minute is 180 pages per hour?")
  (answer 3) (from "180 ÷ 60") (unit "pages per minute")
  (wrong-if 10800 "10,800 is 180 × 60. A minute is shorter than an hour, so fewer pages: divide.")
  (hint "180 pages per 60 minutes."))
```

---

## Practice

```check
(text
  (ask "A car goes at a constant speed of 90 kilometers per hour. How many kilometers per minute is that? Give a decimal.")
  (accept "1.5") (accept "1.50")
  (true "90 ÷ 60 = 1.5")
  (wrong-if "5400" "5,400 is 90 × 60. In 1 minute the car goes less than in 1 hour: divide.")
  (hint "90 kilometers per 60 minutes."))
```

```check
(number
  (ask "Rice costs 2 dollars per kilogram. How many cents per 100 grams is that?")
  (answer 20) (from "200 ÷ 10") (unit "cents")
  (wrong-if 0.2 "0.2 is in dollars. In cents: 200 cents per 1,000 grams, so 20 cents per 100 grams.")
  (wrong-if 2 "1 kilogram is 1,000 grams, which is 10 groups of 100 grams. 200 cents ÷ 10 = 20.")
  (hint "2 dollars = 200 cents per 1,000 grams."))
```

So: convert a rate one unit at a time, keeping the quantities in step, as in a ratio table, and check that the number makes sense.
