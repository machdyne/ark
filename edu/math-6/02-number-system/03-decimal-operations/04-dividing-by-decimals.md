# Dividing by a decimal

```lesson
(objective "Divide by a decimal by multiplying the dividend and the divisor by the same power of ten, then using long division, such as 8.64 ÷ 0.36 = 864 ÷ 36 = 24.")
(standards "6.NS.B.3")
(minutes 25)
```

To divide by a decimal, make the divisor a whole number first: multiply the dividend and the divisor by the same power of ten.

Multiplying both by the same number keeps the quotient the same. 12 cookies in bags of 4 make 3 bags; 120 cookies in bags of 40 make 3 bags too.

$8.64 ÷ 0.36$: 0.36 has 2 decimal places, so multiply both by 100.

$$ 8.64 ÷ 0.36 = 864 ÷ 36 $$

```check
(choice
  (ask "Which division has the same quotient as 2.7 ÷ 0.09?")
  (right "270 ÷ 9" (true "2.7 ÷ 0.09 = 270 ÷ 9"))
  (wrong "27 ÷ 9" (false "2.7 ÷ 0.09 = 27 ÷ 9")
    "2.7 was multiplied by 10 and 0.09 by 100. Multiply both by the same power of ten: 100.")
  (wrong "2.7 ÷ 9" (false "2.7 ÷ 0.09 = 2.7 ÷ 9")
    "Only the divisor was multiplied by 100. Multiply the dividend by 100 too: 270.")
  (hint "0.09 has 2 decimal places: multiply both by 100."))
```

---

## Then long division

$864 ÷ 36$: round 36 to 40. 86 ÷ 40 is about 2: $2 * 36 = 72$, 14 left. Bring down 4: $144 ÷ 36 = 4$.

```figure
(m6p2-ldiv 140 40 "36" "864" "24" 2 '(("72" 1 #t) ("144" 2 #f) ("144" 2 #t) ("0" 2 #f)))
(caption "8.64 ÷ 0.36 = 864 ÷ 36 = 24")
```

```check
(number
  (ask "Find 19.5 ÷ 0.65.")
  (answer 30) (from "1950 ÷ 65") (true "19.5 ÷ 0.65 = 1950 ÷ 65")
  (wrong-if 3 "Multiply both by 100: 19.5 becomes 1,950, not 195. 1,950 ÷ 65 = 30.")
  (wrong-if 0.3 "The divisor is less than 1, so the quotient is more than 19.5.")
  (hint "Multiply both by 100: 1,950 ÷ 65."))
```

---

## Writing zeros in the dividend

$6 ÷ 0.25$: multiply both by 100. 6 becomes 600: write two zeros.

$$ 6 ÷ 0.25 = 600 ÷ 25 = 24 $$

```check
(number
  (ask "Find 1.5 ÷ 0.003.")
  (answer 500) (from "1500 ÷ 3") (true "1.5 ÷ 0.003 = 1500 ÷ 3")
  (wrong-if 5 "Multiply both by 1,000: 1.5 becomes 1,500. 1,500 ÷ 3 = 500.")
  (wrong-if 50 "0.003 has 3 decimal places, so multiply by 1,000, not 100. 1,500 ÷ 3 = 500.")
  (hint "0.003 has 3 decimal places."))
```

---

## A decimal left in the dividend

The dividend may still be a decimal. That is fine: you can divide a decimal by a whole number.

$0.672 ÷ 0.3$: multiply both by 10. $6.72 ÷ 3 = 2.24$.

```check
(text
  (ask "Find 0.84 ÷ 1.2.")
  (accept "0.7") (accept ".7") (accept "0.70")
  (true "0.84 ÷ 1.2 = 0.7")
  (true "8.4 ÷ 12 = 0.7")
  (wrong-if "7" "Multiply both by 10: 8.4 ÷ 12. 12 does not fit in 8, so the quotient is less than 1: 0.7.")
  (wrong-if "0.07" "8.4 ÷ 12: the point goes straight above the point in 8.4. 84 tenths ÷ 12 = 7 tenths.")
  (hint "Multiply both by 10: 8.4 ÷ 12."))
```

---

## Worked example

```example
(example
  (problem "Find 2.13 ÷ 0.071.")
  (step "0.071 has 3 decimal places: multiply both by 1,000.")
  (step "2.13 becomes 2,130 (write a 0). 0.071 becomes 71.")
  (step "2,130 ÷ 71: 213 ÷ 71 = 3, nothing left. Bring down 0: 0 ÷ 71 = 0.")
  (step "Check: 30 x 0.071 = 2.13.")
  (answer "2.13 ÷ 0.071 = 30"))
```

```check
(number
  (ask "Now you: find 12.6 ÷ 0.35.")
  (answer 36) (from "1260 ÷ 35") (true "12.6 ÷ 0.35 = 1260 ÷ 35")
  (wrong-if 3.6 "Multiply both by 100: 12.6 becomes 1,260. 1,260 ÷ 35 = 36.")
  (hint "1,260 ÷ 35: 126 ÷ 35 = 3, 21 left."))
```

---

## Practice

```check
(number
  (ask "Find 4.2 ÷ 0.06.")
  (answer 70) (from "420 ÷ 6") (true "4.2 ÷ 0.06 = 420 ÷ 6")
  (wrong-if 7 "Multiply both by 100: 420 ÷ 6 = 70.")
  (hint "420 ÷ 6 = ?"))
```

```check
(text
  (ask "Find 7 ÷ 0.4.")
  (accept "17.5") (accept "17.50")
  (true "7 ÷ 0.4 = 70 ÷ 4")
  (true "70 ÷ 4 = 17.5")
  (wrong-if "1.75" "Multiply both by 10: 70 ÷ 4, not 7 ÷ 4.")
  (wrong-if "17 R 2" "70 ÷ 4 = 17 R 2, but with decimals you divide on: 20 tenths ÷ 4 = 5 tenths.")
  (hint "70 ÷ 4 = 17, 2 left. Keep dividing."))
```

---

```check
(text
  (ask "Find 0.672 ÷ 0.3.")
  (accept "2.24") (accept "2.240")
  (true "0.672 ÷ 0.3 = 2.24")
  (wrong-if "0.224" "The divisor 0.3 is less than 1, so the quotient is more than 0.672. 6.72 ÷ 3 = 2.24.")
  (hint "Multiply both by 10: 6.72 ÷ 3."))
```

```check
(choice
  (ask "Why may you change 8.64 ÷ 0.36 into 864 ÷ 36?")
  (right "Both numbers are multiplied by 100, and that keeps the quotient the same" (true "8.64 ÷ 0.36 = 864 ÷ 36"))
  (wrong "Decimal points can be dropped when you divide"
    "Dropping only one point changes the answer: 864 ÷ 0.36 = 2,400. Both numbers must be multiplied by the same power of ten.")
  (wrong "864 ÷ 36 is 100 times the quotient, and you fix it at the end" (false "864 ÷ 36 = 100 * (8.64 ÷ 0.36)")
    "No fixing is needed. Bags 100 times as big for 100 times as many cookies make the same number of bags.")
  (hint "Think of 12 ÷ 4 and 120 ÷ 40."))
```

Multiply the dividend and the divisor by the same power of ten to make the divisor a whole number, then use long division.
