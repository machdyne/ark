# Benchmark percents

```lesson
(objective "Find 50%, 25%, 10% and 1% of a quantity with a double number line, and build other percents from them, such as 30% of 80 from 10% of 80.")
(standards "6.RP.A.3c")
(minutes 25)
```

You can find some percents of a number quickly and build others from
them.

On a double number line, put the percents on one line and the
quantity on the other. 100% lines up with the whole. For 80:

- 50% is half: 80 ÷ 2 = 40.
- 25% is a quarter: 80 ÷ 4 = 20.

```figure
(m6p1-dnl 80 290 80 4 "percent" "amount" '("0%" "25%" "50%" "75%" "100%") '("0" "20" "40" "60" "80"))
(caption "100% of 80 is 80")
```

```check
(number
  (ask "What is 50% of 64?")
  (answer 32) (from "64 ÷ 2")
  (wrong-if 50 "50% of 64 is not 50. It is half of the whole: 64 ÷ 2.")
  (wrong-if 14 "14 is 64 - 50. 50% of a number is half of it.")
  (hint "50% is half."))
```

---

## 10% and 1%

- 10% is 1 tenth: 80 ÷ 10 = 8.
- 1% is 1 hundredth: 80 ÷ 100 = 0.8.

```figure
(m6p1-dnl 80 290 80 10 "percent" "amount" '("0%" "10%" "" "30%" "" "50%" "" "" "" "" "100%") '("0" "8" "" "24" "" "40" "" "" "" "" "80"))
(caption "Each step is 10%, which is 8")
```

```check
(number
  (ask "What is 10% of 250?")
  (answer 25) (from "250 ÷ 10")
  (wrong-if 2.5 "2.5 is 1% of 250: 250 ÷ 100. 10% is 250 ÷ 10.")
  (wrong-if 240 "240 is 250 - 10. 10% of a number is a tenth of it.")
  (hint "Divide by 10."))
```

---

## Building other percents

Add or multiply the benchmarks. 30% is 3 steps of 10%:

$$ 30% * 80 = 3 * 8 = 24 $$

And 75% is 50% + 25%, so 75% of 80 is 40 + 20 = 60.

```check
(number
  (ask "Use 10% of 80, which is 8. What is 40% of 80?")
  (answer 32) (from "4 * 8")
  (true "40% * 80 = 32")
  (wrong-if 40 "40% of 80 is not 40. It is 4 steps of 10%: 4 × 8.")
  (wrong-if 12 "12 is 8 + 4. 40% is 4 times 10%: 4 × 8.")
  (hint "40% = 4 × 10%."))
```

---

## Worked example

```example
(example
  (problem "Find 60% of 45.")
  (step "10% of 45 is 45 ÷ 10 = 4.5.")
  (step "60% is 6 steps of 10%: 6 × 4.5 = 27.")
  (step "Check: 50% is 22.5, and 10% more is 22.5 + 4.5 = 27.")
  (answer "60% of 45 is 27."))
```

Now one to finish: find 15% of 60. 10% of 60 is 6, and 5% is half of
that.

```check
(number
  (ask "What is 15% of 60?")
  (answer 9) (from "6 + 3")
  (true "15% * 60 = 9")
  (wrong-if 15 "15% of 60 is not 15. It is 10% + 5%: 6 + 3.")
  (wrong-if 45 "45 is 60 - 15. Find 10% (6) and 5% (3), then add.")
  (hint "10% of 60 = 6. 5% is half of 6."))
```

---

## Practice

```check
(number
  (ask "What is 25% of 36?")
  (answer 9) (from "36 ÷ 4")
  (wrong-if 25 "25% is a quarter of the whole, not 25.")
  (wrong-if 11 "11 is 36 - 25. 25% of a number is a quarter of it.")
  (hint "Divide by 4."))
```

```check
(text
  (ask "What is 1% of 350? Give a decimal.")
  (accept "3.5") (accept "3.50")
  (true "1% * 350 = 3.5")
  (wrong-if "35" "35 is 10% of 350. 1% is 350 ÷ 100.")
  (wrong-if "349" "349 is 350 - 1. 1% is one hundredth of 350.")
  (hint "Divide by 100."))
```

---

```check
(number
  (ask "What is 90% of 50?")
  (answer 45) (from "50 - 5")
  (true "90% * 50 = 45")
  (wrong-if 40 "40 is 50 - 10. 10% of 50 is 5, not 10. So 90% is 50 - 5.")
  (wrong-if 90 "90% is less than the whole, so it is less than 50.")
  (hint "90% is 100% take away 10%."))
```

So: 50% is half, 25% a quarter, 10% a tenth and 1% a hundredth of the whole, and other percents are built from them.
