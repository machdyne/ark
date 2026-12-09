# Problems with units and rates

```lesson
(objective "Solve multi-step real-world problems that convert units and use rates, such as how many liters a tank fills in 1 hour at 250 milliliters per second.")
(standards "6.RP.A.3d")
(minutes 30)
```

You can solve problems where the units of a rate and the question do
not match, by converting step by step.

A pipe fills a tank at 250 milliliters per second. How many liters go
into the tank in 1 hour?

1. Seconds in 1 hour: 60 × 60 = 3,600 seconds.
2. Milliliters: 3,600 × 250 = 900,000 milliliters.
3. Liters: 900,000 ÷ 1,000 = 900 liters.

```check
(number
  (ask "How many seconds are in 1 hour?")
  (answer 3600) (from "60 * 60") (unit "seconds")
  (wrong-if 120 "120 is 60 + 60. An hour is 60 minutes, each of 60 seconds: 60 × 60.")
  (wrong-if 60 "60 is the seconds in 1 minute. An hour has 60 of those minutes.")
  (hint "60 minutes, each 60 seconds."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of liquid volume (metric)")
```

---

## Changing the order

You can also convert the rate first. 250 milliliters per second is
0.25 liter per second, since 250 ÷ 1,000 = 0.25. Then:

$$ 3600 * 0.25 = 900 $$

The same 900 liters, from either order.

```check
(number
  (ask "A faucet runs at 100 milliliters per second. How many liters in 1 minute?")
  (answer 6) (from "100 * 60 ÷ 1000") (unit "liters")
  (wrong-if 6000 "6,000 is the milliliters. A liter is 1,000 milliliters: divide by 1,000.")
  (wrong-if 0.1 "0.1 liter is what runs in 1 second. A minute is 60 seconds.")
  (hint "60 × 100 milliliters, then into liters."))
```

---

## Worked example

```example
(example
  (problem "A fence is 15 yards long. Fencing costs 4 dollars per foot. What does the fence cost?")
  (step "The price is per foot, so change yards to feet: 15 × 3 = 45 feet.")
  (step "Cost: 45 feet × 4 dollars per foot = 180 dollars.")
  (step "Units check: feet × dollars per foot leaves dollars.")
  (answer "180 dollars"))
```

Now one to finish: a cyclist rides at a constant speed of 12 miles per
hour for 45 minutes.

```check
(number
  (ask "How many miles does the cyclist ride?")
  (answer 9) (from "12 * (45/60)") (unit "miles")
  (wrong-if 540 "540 uses 45 as hours. 45 minutes is 45/60 = 3/4 of an hour.")
  (wrong-if 57 "57 is 12 + 45. Change 45 minutes to 3/4 hour, then multiply.")
  (hint "45 minutes = 3/4 hour.")
  (hint "12 × 3/4 = ?"))
```

---

## Practice

```check
(number
  (ask "A 2-liter bottle is filled at 50 milliliters per second. How many seconds does it take?")
  (answer 40) (from "2000 ÷ 50") (unit "seconds")
  (wrong-if 100 "100 is 2 × 50: it uses liters and milliliters together. 2 liters = 2,000 milliliters; 2,000 ÷ 50.")
  (wrong-if 0.04 "0.04 is 2 ÷ 50. Change 2 liters to 2,000 milliliters first.")
  (hint "2 liters = 2,000 milliliters."))
```

```check
(text
  (ask "Ribbon costs 0.30 dollar per inch. What does 2 feet of ribbon cost, in dollars?")
  (accept "7.20") (accept "7.2") (accept "$7.20") (accept "$7.2")
  (true "24 * 0.30 = 7.2")
  (wrong-if "0.60" "0.60 is 2 × 0.30, as if 2 feet were 2 inches. 2 feet = 24 inches.")
  (wrong-if "0.6" "0.6 is 2 × 0.30, as if 2 feet were 2 inches. 2 feet = 24 inches.")
  (hint "2 feet = 24 inches."))
```

---

```check
(choice
  (ask "A pump moves 3 gallons per minute. Which gives the quarts it moves in 1 hour?")
  (right "3 × 4 × 60 = 720 quarts" (true "3 * 4 * 60 = 720"))
  (wrong "3 × 60 = 180 quarts" "180 is the gallons in an hour. Each gallon is 4 quarts.")
  (wrong "3 ÷ 4 × 60 = 45 quarts" "A quart is smaller than a gallon, so there are more quarts: multiply by 4.")
  (hint "Gallons per hour first, then quarts."))
```

So: change the units so they match, one step at a time, and check that the units left are the ones the question asks for.
