# Tables of rates

```lesson
(objective "Use a unit rate to fill a table and answer questions, such as 7 hours to mow 4 lawns: how many lawns in 35 hours, and at what rate?")
(standards "6.RP.A.3b" "6.RP.A.3")
(minutes 25)
```

You can fill a table with a rate and read answers from it.

It took 7 hours to mow 4 lawns. How many lawns could be mowed in 35
hours, working the same way?

35 hours is 5 times 7 hours, so the lawns are 5 times 4: 20 lawns.

```figure
(m6p1-table 20 80 70 42 '(("hours" "7" "14" "21" "28" "35") ("lawns" "4" "8" "12" "16" "20")))
(m6p1-hop 20 80 70 42 0 4 -1 "× 5")
(m6p1-hop 20 132 70 42 0 4 1 "× 5")
(caption "7 hours for every 4 lawns")
```

```check
(number
  (ask "In the same way, how many lawns in 21 hours?")
  (answer 12) (from "4 * 3") (unit "lawns")
  (true "7 * 3 = 21")
  (wrong-if 18 "18 adds 14, as 7 + 14 = 21. 21 hours is 3 times 7 hours: 3 × 4 lawns.")
  (hint "21 = 7 × 3"))
```

---

## At what rate?

The rate of mowing is a unit rate: lawns per hour.

$$ 4 ÷ 7 = 4/7 $$

$4/7$ of a lawn per hour. The other unit rate is $7/4 = 1 3/4$ hours
per lawn. Check: in 35 hours, $35 * (4/7) = 20$ lawns.

```check
(fraction
  (ask "It took 3 hours to paint 2 rooms. At what rate were rooms painted, in rooms per hour?")
  (answer 2 3) (equivalent)
  (wrong-if (3 2) "3/2 is hours per room. Rooms per hour: rooms ÷ hours = 2 ÷ 3.")
  (hint "Rooms ÷ hours."))
```

---

## A table from a unit rate

With a unit rate, every column is quick. Grapes cost 3 dollars per
pound. The table goes up by 3 dollars for each pound.

| pounds | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| dollars | 3 | 6 | 9 | 12 | 15 |

For any number of pounds, multiply by 3.

```check
(number
  (ask "At 3 dollars per pound, what do 9 pounds of grapes cost?")
  (answer 27) (from "3 * 9") (unit "dollars")
  (wrong-if 12 "12 is 3 + 9. Each pound adds 3 dollars: 9 × 3.")
  (wrong-if 3 "3 dollars is the price of 1 pound. 9 pounds cost 9 times as much.")
  (hint "9 pounds × 3 dollars per pound."))
```

---

## Worked example

```example
(example
  (problem "A machine makes 5 toys in 2 minutes, at the same pace all the time. How many toys in 9 minutes?")
  (step "9 is not a multiple of 2, so use the unit rate.")
  (step "Toys per minute: 5 ÷ 2 = 2.5.")
  (step "In 9 minutes: 9 × 2.5 = 22.5. The machine finishes 22 toys and half of the next.")
  (answer "22 whole toys, with the 23rd half done"))
```

Now one to finish: the same machine for 12 minutes.

```check
(number
  (ask "How many toys does the machine make in 12 minutes?")
  (answer 30) (from "12 * 2.5") (unit "toys")
  (wrong-if 15 "15 adds 10 toys, as 2 + 10 = 12 minutes. Multiply: 12 × 2.5.")
  (wrong-if 60 "60 is 12 × 5. But 5 toys take 2 minutes, not 1.")
  (hint "12 minutes × 2.5 toys per minute."))
```

---

## Practice

```check
(number
  (ask "A faucet fills 3 buckets in 4 minutes. How many buckets in 20 minutes?")
  (answer 15) (from "3 * 5") (unit "buckets")
  (true "4 * 5 = 20")
  (wrong-if 19 "19 adds 16, as 4 + 16 = 20. 20 minutes is 5 times 4 minutes.")
  (hint "20 = 4 × 5"))
```

```check
(fraction
  (ask "At that pace, how many minutes does 1 bucket take? Give a fraction.")
  (answer 4 3) (equivalent)
  (wrong-if (3 4) "3/4 is buckets per minute. Minutes per bucket: 4 ÷ 3.")
  (hint "Minutes ÷ buckets = 4 ÷ 3."))
```

So: find the multiplier or the unit rate, then fill the table: every column keeps the same rate.
