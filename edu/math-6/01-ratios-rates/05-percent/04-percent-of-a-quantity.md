# A percent of a quantity

```lesson
(objective "Find a percent of a quantity by multiplying, such as 30% of 40 = (30/100) x 40 = 12.")
(standards "6.RP.A.3c")
(minutes 25)
```

You can find any percent of a quantity by multiplying.

30% of a quantity is 30 per 100 of it: $30/100$ of it. So multiply the
quantity by $30/100$. For 40:

$$ (30/100) * 40 = 1200/100 = 12 $$

30% of 40 is 12.

```figure
(m6p1-dnl 80 290 80 10 "percent" "amount" '("0%" "" "" "30%" "" "" "" "" "" "" "100%") '("0" "" "" "12" "" "" "" "" "" "" "40"))
(caption "30% of 40 lines up with 12")
```

```check
(number
  (ask "Find 20% of 35 by multiplying by 20/100.")
  (answer 7) (from "(20/100) * 35")
  (wrong-if 700 "700 is 20 × 35. 20% is 20/100, so divide by 100 too: 700 ÷ 100 = 7.")
  (wrong-if 15 "15 is 35 - 20. 20% is a part of 35: (20/100) × 35.")
  (hint "20 × 35 = 700. Then divide by 100."))
```

---

## With a decimal

30/100 is 0.30, so you can also multiply by the decimal:

$$ 0.3 * 40 = 12 $$

Choose whichever is easier. Simplifying first helps too:
$30/100 = 3/10$, and $(3/10) * 40 = 12$.

```check
(text
  (ask "Find 15% of 70 by multiplying by 0.15. Give a decimal.")
  (accept "10.5") (accept "10.50")
  (true "0.15 * 70 = 10.5")
  (wrong-if "1050" "15 × 70 = 1,050, but 0.15 is 15 hundredths. Divide by 100: 10.5.")
  (wrong-if "105" "105 is 1.5 × 70. 15% is 0.15, not 1.5.")
  (hint "15 × 70 = 1,050. Then 1,050 hundredths."))
```

---

## Checking the size

A percent less than 100% gives less than the whole. 30% of 40 is less
than 40, and less than half of 40, since 30% is less than 50%. Use this
to check your answer.

```check
(choice
  (ask "Jen says 40% of 60 is 150. Why is that not right?")
  (right "40% is less than the whole, so the answer must be less than 60." (true "40% * 60 = 24"))
  (wrong "It is right: 60 ÷ 0.4 = 150." (true "60 ÷ 0.4 = 150") "60 ÷ 0.4 = 150 is true, but a percent of a quantity multiplies: 0.4 × 60 = 24.")
  (wrong "It should be 100, because 40 + 60 = 100." "Adding is not finding a percent. 40% of 60 is 0.4 × 60 = 24.")
  (hint "Is 40% more or less than the whole?"))
```

---

## Worked example

```example
(example
  (problem "A class of 25 students: 60% ride a bus. How many ride a bus?")
  (step "60% of 25 is (60/100) × 25.")
  (step "60/100 = 3/5, and (3/5) × 25 = 15.")
  (step "Check: 60% is a bit more than half, and 15 is a bit more than half of 25.")
  (answer "15 students ride a bus."))
```

Now one to finish: a 120-page book, and you have read 35% of it.

```check
(number
  (ask "How many pages have you read?")
  (answer 42) (from "(35/100) * 120") (unit "pages")
  (wrong-if 85 "85 is 120 - 35. 35% is a part of the book: 0.35 × 120.")
  (wrong-if 4200 "4,200 is 35 × 120. Divide by 100: 42.")
  (hint "0.35 × 120 = ?"))
```

---

## Practice

```check
(number
  (ask "What is 80% of 45?")
  (answer 36) (from "0.8 * 45")
  (wrong-if 9 "9 is 20% of 45, the part left over. 80% is 0.8 × 45.")
  (wrong-if 125 "80% is less than the whole, so the answer is less than 45.")
  (hint "80% = 4/5. 45 ÷ 5 = 9."))
```

```check
(text
  (ask "A jacket weighs 2 pounds. 45% of its weight is wool. How many pounds of wool? Give a decimal.")
  (accept "0.9") (accept ".9") (accept "0.90") (accept ".90")
  (true "0.45 * 2 = 0.9")
  (wrong-if "90" "45 × 2 = 90 hundredths, which is 0.9.")
  (wrong-if "1.55" "1.55 is 2 - 0.45. 45% of 2 is 0.45 × 2.")
  (hint "0.45 × 2 = ?"))
```

So: to find n% of a quantity, multiply the quantity by n/100 (or by the decimal for n%).
