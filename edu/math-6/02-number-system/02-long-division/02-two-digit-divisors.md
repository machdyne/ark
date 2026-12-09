# Two-digit divisors

```lesson
(objective "Divide by a two-digit number with long division, estimating each digit of the quotient and fixing a guess that is too big or too small, such as 7,848 ÷ 24 = 327.")
(standards "6.NS.B.2")
(minutes 30)
```

Long division by a two-digit number uses the same four steps, but each digit of the quotient starts as an estimate.

$7848 ÷ 24$: 24 does not fit in 7, so use 78. How many 24s fit in 78? Round 24 to 20: $78 ÷ 20$ is about 3. Try 3: $3 * 24 = 72$, and $78 - 72 = 6$. That works, since 6 is less than 24.

```figure
(m6p2-ldiv 140 30 "24" "7848" "327" 3 '(("72" 1 #t) ("64" 2 #f) ("48" 2 #t) ("168" 3 #f) ("168" 3 #t) ("0" 3 #f)))
(caption "7,848 ÷ 24 = 327")
```

```check
(number
  (ask "Find the first digit of the quotient of 2,688 ÷ 32. (32 does not fit in 2 or 26, so start with 268.)")
  (answer 8) (from "(268 - 12) ÷ 32")
  (true "8 * 32 < 268")
  (true "9 * 32 > 268")
  (wrong-if 9 "9 x 32 = 288, more than 268. That guess is too big: try 8.")
  (wrong-if 2 "2 is the first digit of 268. Divide: 268 ÷ 30 is about 8.")
  (hint "Round 32 to 30: how many 30s fit in 268?"))
```

---

## A guess that is too big

In $7848 ÷ 24$, the last step is 168. Round 24 to 20: $168 ÷ 20$ is about 8. But $8 * 24 = 192$, and 192 is more than 168. The guess is too big.

Try one less: $7 * 24 = 168$. That fits exactly.

When the product is more than the number you are dividing, make the digit smaller.

```check
(choice
  (ask "In a long division you try 6 and multiply: 6 x 47 = 282. You are dividing 270. What do you do?")
  (right "Try 5: 282 is more than 270" (true "6 * 47 > 270") (true "5 * 47 < 270"))
  (wrong "Keep 6 and write 270 - 282" (false "6 * 47 < 270")
    "You cannot take 282 from 270 here. The product is too big, so the digit is too big. Try 5.")
  (wrong "Try 7"
    "7 x 47 is even bigger than 282. The product must not be more than 270, so go down to 5.")
  (hint "Is 282 more or less than 270?"))
```

---

## A guess that is too small

$92 ÷ 18$: round 18 to 20, and $92 ÷ 20$ is about 4. $4 * 18 = 72$, and $92 - 72 = 20$.

But 20 is more than 18: another 18 fits. The guess is too small. Try 5: $5 * 18 = 90$, and $92 - 90 = 2$.

When what is left is as big as the divisor or bigger, make the digit bigger.

```check
(number
  (ask "In 92 ÷ 18 you tried 4 and had 20 left. What is the right digit?")
  (answer 5) (from "(92 - 2) ÷ 18")
  (true "5 * 18 < 92")
  (wrong-if 4 "20 is left, and 20 is more than 18. Another 18 fits, so the digit is 5.")
  (wrong-if 6 "6 x 18 = 108, more than 92. That is too big.")
  (hint "One more 18 fits in the 20 left over."))
```

---

## Worked example

```example
(example
  (problem "Find 5,712 ÷ 42.")
  (step "42 fits in 57 once. 1 x 42 = 42, and 57 - 42 = 15.")
  (step "Bring down 1: 151. Round 42 to 40: 151 ÷ 40 is about 3. 3 x 42 = 126, and 151 - 126 = 25.")
  (step "Bring down 2: 252. 252 ÷ 40 is about 6. 6 x 42 = 252, and 252 - 252 = 0.")
  (step "Check: 136 x 42 = 5,712.")
  (answer "5,712 ÷ 42 = 136"))
```

```check
(number
  (ask "Now you: find 3,995 ÷ 85.")
  (answer 47) (from "3995 ÷ 85")
  (wrong-if 470 "85 does not fit in 3 or 39, so the quotient starts over the 9 of 399. It has 2 digits.")
  (wrong-if 46 "After 46 x 85 = 3,910, 85 is left, and 85 fits once more. The guess is too small.")
  (hint "Round 85 to 90: 399 ÷ 90 is about 4.")
  (hint "4 x 85 = 340, and 399 - 340 = 59. Bring down 5: 595."))
```

---

## Practice

```check
(number
  (ask "Find 936 ÷ 18.")
  (answer 52) (from "936 ÷ 18")
  (wrong-if 62 "6 x 18 = 108, more than 93. The first digit is 5.")
  (hint "93 ÷ 18: round 18 to 20.")
  (hint "5 x 18 = 90, 3 left. Bring down 6: 36."))
```

```check
(number
  (ask "Find 2,688 ÷ 32.")
  (answer 84) (from "2688 ÷ 32")
  (wrong-if 94 "9 x 32 = 288, more than 268. The first digit is 8.")
  (hint "268 ÷ 32: 8 x 32 = 256."))
```

---

```check
(number
  (ask "Find 6,059 ÷ 73.")
  (answer 83) (from "6059 ÷ 73")
  (wrong-if 82 "After 82 x 73 = 5,986, 73 is left, and 73 fits once more.")
  (hint "Round 73 to 70: 605 ÷ 70 is about 8.")
  (hint "8 x 73 = 584, 21 left. Bring down 9: 219."))
```

```check
(number
  (ask "1,000 ÷ 27 has a remainder. What is the quotient (the whole number part)?")
  (answer 37) (from "(1000 - 1) ÷ 27")
  (true "1000 = 27 * 37 + 1")
  (wrong-if 38 "38 x 27 = 1,026, more than 1,000. That is too big.")
  (hint "100 ÷ 27 is 3, with 19 left. Bring down 0: 190."))
```

To divide by a two-digit number, estimate each digit by rounding the divisor, then make it smaller or bigger if the product or what is left shows it is wrong.
