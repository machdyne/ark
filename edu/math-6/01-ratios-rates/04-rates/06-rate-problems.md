# Rate problems in steps

```lesson
(objective "Solve multi-step word problems with rates and unit rates, and check that the answer has the right units.")
(standards "6.RP.A.3b")
(minutes 30)
```

You can solve a problem with two rates in it, one step at a time, and
use the units to check each step.

A car goes 30 miles per gallon of gas. Gas costs 3.50 dollars per
gallon. What does gas for a 150-mile trip cost?

1. Gallons: 150 miles ÷ 30 miles per gallon = 5 gallons.
2. Cost: 5 gallons × 3.50 dollars per gallon = 17.50 dollars.

```check
(number
  (ask "Step 1 again, for a 240-mile trip: how many gallons does the car use at 30 miles per gallon?")
  (answer 8) (from "240 ÷ 30") (unit "gallons")
  (wrong-if 7200 "7,200 is 240 × 30. Each gallon covers 30 miles: how many 30s fit in 240?")
  (wrong-if 210 "210 is 240 - 30. Divide the miles by the miles per gallon.")
  (hint "240 ÷ 30 = ?"))
```

---

## Checking the units

The units tell you whether to multiply or divide.

- miles ÷ (miles per gallon) gives gallons.
- gallons × (dollars per gallon) gives dollars.

If the units of your answer are not what the question asks for, the
step is wrong. 150 × 30 would give "miles times miles per gallon",
which is not gallons.

```check
(choice
  (ask "You know a price in dollars per pound and a number of pounds. What gives the cost in dollars?")
  (right "multiply the pounds by the dollars per pound")
  (wrong "divide the pounds by the dollars per pound" "Pounds ÷ (dollars per pound) does not give dollars. Each pound costs the price, so multiply.")
  (wrong "add the pounds and the dollars per pound" "Pounds and dollars are different units, so adding them makes no sense.")
  (hint "Which way leaves dollars?"))
```

---

## Worked example

```example
(example
  (problem "Kai types 40 words per minute at a steady pace. He is paid 2 dollars per 100 words. How much does he earn in 30 minutes?")
  (step "Words: 40 words per minute × 30 minutes = 1,200 words.")
  (step "Hundreds of words: 1,200 ÷ 100 = 12.")
  (step "Pay: 12 × 2 dollars = 24 dollars.")
  (answer "24 dollars"))
```

Now one to finish: a garden hose gives 8 gallons per minute. A pool
holds 1,200 gallons. Water costs 1 cent per 2 gallons.

```check
(number
  (ask "How many minutes does the hose take to fill the pool?")
  (answer 150) (from "1200 ÷ 8") (unit "minutes")
  (wrong-if 9600 "9,600 is 1,200 × 8. Each minute gives 8 gallons: divide.")
  (hint "1,200 ÷ 8 = ?"))
```

```check
(number
  (ask "How many cents does the water cost?")
  (answer 600) (from "1200 ÷ 2") (unit "cents")
  (wrong-if 2400 "2,400 is 1,200 × 2. 1 cent buys 2 gallons, so divide.")
  (wrong-if 75 "75 is 150 ÷ 2. The cost goes with the gallons, not the minutes.")
  (hint "1 cent for every 2 gallons."))
```

---

## Practice

```check
(text
  (ask "Apples cost 2.40 dollars per 2 pounds. What do 5 pounds cost, in dollars?")
  (accept "6.00") (accept "6") (accept "$6.00") (accept "$6")
  (true "5 * (2.40 ÷ 2) = 6")
  (wrong-if "12.00" "12 is 5 × 2.40. But 2.40 buys 2 pounds. 1 pound costs 1.20.")
  (wrong-if "12" "12 is 5 × 2.40. But 2.40 buys 2 pounds. 1 pound costs 1.20.")
  (hint "1 pound: 2.40 ÷ 2 = 1.20 dollars."))
```

```check
(number
  (ask "A runner runs at a constant speed of 8 miles per hour for 30 minutes, then at a constant speed of 6 miles per hour for 1 hour. How many miles in all?")
  (answer 10) (from "8 * (1/2) + 6 * 1") (unit "miles")
  (wrong-if 246 "246 uses 30 as hours. 30 minutes is half an hour: 8 × 1/2 = 4 miles.")
  (wrong-if 14 "14 adds the speeds. Find each distance: 4 miles and 6 miles.")
  (hint "30 minutes is 1/2 hour."))
```

---

```check
(choice
  (ask "A printer prints 12 pages per minute. To find how long 60 pages take, Ana works out 12 ÷ 60 = 0.2 minute. What went wrong?")
  (right "She divided the wrong way: 60 pages ÷ 12 pages per minute = 5 minutes." (true "60 ÷ 12 = 5"))
  (wrong "Nothing: 12 ÷ 60 = 0.2 is right." (true "12 ÷ 60 = 0.2") "12 ÷ 60 = 0.2 is true arithmetic, but the units are wrong. Pages ÷ (pages per minute) gives minutes: 60 ÷ 12.")
  (wrong "She should multiply: 12 × 60 = 720 minutes." "720 is pages times pages per minute, not minutes. Divide the pages by the pages per minute.")
  (hint "Which division leaves minutes?"))
```

So: split a rate problem into steps, and let the units tell you whether to multiply or divide.
