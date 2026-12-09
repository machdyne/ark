# Finding the whole

```lesson
(objective "Find the whole when a part and its percent are known, such as 12 is 30% of what number, with a double number line or a ratio table.")
(standards "6.RP.A.3c")
(minutes 25)
```

You can find the whole when you know a part and what percent it is.

12 is 30% of what number? Put 30% over 12 on a double number line.
Then:

- 30% is 3 steps of 10%, so 10% is 12 ÷ 3 = 4.
- 100% is 10 steps of 10%: 10 × 4 = 40.

So 12 is 30% of 40.

```figure
(m6p1-dnl 80 290 80 10 "percent" "amount" '("0%" "10%" "" "30%" "" "" "" "" "" "" "100%") '("0" "4" "" "12" "" "" "" "" "" "" "?"))
(caption "30% is 12. What is 100%?")
```

```check
(number
  (ask "8 is 20% of what number?")
  (answer 40) (from "(8 ÷ 2) * 10")
  (true "20% * 40 = 8")
  (wrong-if 1.6 "1.6 is 20% of 8. Here 8 is the part, and the whole is bigger.")
  (wrong-if 28 "28 is 8 + 20. 20% is 2 steps of 10%, so 10% is 4 and 100% is 40.")
  (hint "20% is 8, so 10% is 4.")
  (hint "100% is 10 steps of 10%."))
```

---

## With a ratio table

A ratio table works the same way. Percent on top, amount below:

| percent | 30 | 10 | 100 |
|---|---|---|---|
| amount | 12 | 4 | 40 |

Divide both by 3, then multiply both by 10.

```check
(number
  (ask "15 is 25% of what number?")
  (answer 60) (from "15 * 4")
  (true "25% * 60 = 15")
  (wrong-if 3.75 "3.75 is 25% of 15. Here 15 is the part: 25 : 15, and 100 is 4 times 25.")
  (wrong-if 40 "40 is 15 + 25. 25% is a quarter, so the whole is 4 × 15.")
  (hint "100% is 4 times 25%."))
```

---

## Is it the part or the whole?

Read carefully. "30% of 40 is what?" asks for the part: 12. "12 is 30%
of what?" asks for the whole: 40. The whole is the number that is 100%.

```check
(choice
  (ask "\"18 is 50% of what number?\" What is the question looking for?")
  (right "the whole, which is 36" (true "50% * 36 = 18"))
  (wrong "the part, which is 9" "9 is 50% of 18. The question says 18 is the part, 50% of an unknown whole.")
  (wrong "the percent, which is 50%" "The percent is given: 50%. The unknown is the whole.")
  (hint "Which number is 100% here?"))
```

---

## Worked example

```example
(example
  (problem "21 students walk to school. That is 35% of the class. How many students are in the class?")
  (step "35% is 21. Divide both by 7: 5% is 3.")
  (step "100% is 20 steps of 5%: 20 × 3 = 60.")
  (step "Check: 35% of 60 is 0.35 × 60 = 21.")
  (answer "60 students"))
```

Now one to finish: you have saved 45 dollars, which is 75% of the price
of a bike. 75% is 3 steps of 25%.

```check
(number
  (ask "What is the price of the bike, in dollars?")
  (answer 60) (from "(45 ÷ 3) * 4") (unit "dollars")
  (true "75% * 60 = 45")
  (wrong-if 33.75 "33.75 is 75% of 45. Here 45 is the part: 25% is 15, so 100% is 60.")
  (wrong-if 120 "120 is 45 + 75. 25% is 45 ÷ 3 = 15, so 100% is 4 × 15.")
  (hint "25% is 45 ÷ 3 = 15."))
```

---

## Practice

```check
(number
  (ask "6 is 10% of what number?")
  (answer 60) (from "6 * 10")
  (true "10% * 60 = 6")
  (wrong-if 0.6 "0.6 is 10% of 6. Here 6 is the part, and the whole is 10 times it.")
  (hint "100% is 10 times 10%."))
```

```check
(number
  (ask "A tank is 40% full. It has 200 liters of water in it now. How many liters does it hold when full?")
  (answer 500) (from "(200 ÷ 4) * 10") (unit "liters")
  (true "40% * 500 = 200")
  (wrong-if 80 "80 is 40% of 200. Here 200 liters is 40% of the whole tank.")
  (wrong-if 240 "240 is 200 + 40. 10% is 200 ÷ 4 = 50, so 100% is 500.")
  (hint "40% is 200, so 10% is 50."))
```

So: to find the whole from a part and its percent, go down to a benchmark such as 10% or 1%, then up to 100%.
