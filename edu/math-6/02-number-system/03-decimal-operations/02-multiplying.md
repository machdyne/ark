# Multiplying decimals

```lesson
(objective "Multiply multi-digit decimals with the standard algorithm and place the decimal point by the places in the factors, checking with an estimate, such as 3.42 x 1.6 = 5.472.")
(standards "6.NS.B.3")
(minutes 25)
```

To multiply decimals, multiply as if they were whole numbers, then place the decimal point by counting decimal places.

$3.42 * 1.6$: first find $342 * 16$ with the standard algorithm.

```text
     342
  x   16
  ------
    2052
   3420
  ------
    5472
```

3.42 has 2 decimal places and 1.6 has 1. The product has $2 + 1 = 3$ decimal places: 5.472.

Why? $3.42 = 342/100$ and $1.6 = 16/10$. Their product is $5472/1000$, which is 5.472.

```check
(text
  (ask "Find 2.5 x 1.3. (25 x 13 = 325.)")
  (accept "3.25") (accept "3.250")
  (true "2.5 * 1.3 = 3.25")
  (wrong-if "32.5" "2.5 has 1 decimal place and 1.3 has 1. The product has 2: 3.25.")
  (wrong-if "0.325" "1 + 1 = 2 decimal places, not 3. 3.25.")
  (hint "Count the decimal places in both factors."))
```

---

## Count the places

The number of decimal places in the product is the sum of the decimal places in the factors.

```check
(number
  (ask "How many decimal places does 0.27 x 4.13 have, before any zeros at the end are dropped?")
  (answer 4) (from "2 + 2")
  (true "0.27 * 4.13 = 1.1151")
  (wrong-if 2 "Each factor has 2 decimal places. Add them: hundredths times hundredths are ten-thousandths, 4 places.")
  (hint "Add the places of the two factors."))
```

---

## An estimate catches a misplaced point

Round the factors to estimate: $3.42 * 1.6$ is about $3 * 2 = 6$. The product 5.472 is near 6. A product like 54.72 or 0.5472 cannot be right.

```check
(choice
  (ask "Which is the product 23.4 x 5.6? (234 x 56 = 13,104.)")
  (right "131.04" (true "23.4 * 5.6 = 131.04"))
  (wrong "1310.4" (false "23.4 * 5.6 = 1310.4")
    "Estimate: 23 x 6 is about 140. 1,310.4 is ten times too big. 1 + 1 = 2 decimal places: 131.04.")
  (wrong "13.104" (false "23.4 * 5.6 = 13.104")
    "Estimate: 23 x 6 is about 140. 13.104 is ten times too small. The product has 2 decimal places.")
  (hint "23 x 6 = ?"))
```

---

## Zeros in the product

$0.25 * 0.04$: $25 * 4 = 100$. The product needs $2 + 2 = 4$ decimal places, so write zeros in front: 0.0100. That is 0.01.

```check
(text
  (ask "Find 0.7 x 0.08. (7 x 8 = 56.)")
  (accept "0.056") (accept ".056") (accept "0.0560")
  (true "0.7 * 0.08 = 0.056")
  (wrong-if "0.56" "1 + 2 = 3 decimal places. 56 has only 2 digits, so write a 0 in front: 0.056.")
  (wrong-if "5.6" "Tenths times hundredths are thousandths: 3 decimal places. 0.056.")
  (hint "The product needs 3 decimal places."))
```

---

## Worked example

```example
(example
  (problem "Find 12.5 x 0.32.")
  (step "Multiply whole numbers: 125 x 32 = 4,000.")
  (step "12.5 has 1 decimal place, 0.32 has 2: the product has 3.")
  (step "4.000, which is 4.")
  (step "Estimate: 12 x 0.3 is about 3.6. 4 is close.")
  (answer "12.5 x 0.32 = 4"))
```

```check
(text
  (ask "Now you: find 4.06 x 2.5. (406 x 25 = 10,150.)")
  (accept "10.15") (accept "10.150")
  (true "4.06 * 2.5 = 10.15")
  (wrong-if "101.5" "2 + 1 = 3 decimal places: 10.150. Estimate: 4 x 2.5 = 10.")
  (wrong-if "1.015" "Estimate: 4 x 2.5 = 10. 1.015 is too small. 3 places from 10150 give 10.150.")
  (hint "Count 3 places from the right of 10150."))
```

---

## Practice

```check
(text
  (ask "Find 1.25 x 8.")
  (accept "10") (accept "10.00") (accept "10.0")
  (true "1.25 * 8 = 10")
  (wrong-if "100" "1.25 has 2 decimal places: 125 x 8 = 1000, so 10.00. Estimate: 1 x 8 = 8.")
  (hint "125 x 8 = 1,000."))
```

```check
(text
  (ask "Find 6.03 x 0.9.")
  (accept "5.427")
  (true "6.03 * 0.9 = 5.427")
  (wrong-if "54.27" "2 + 1 = 3 decimal places. Estimate: 6 x 1 = 6.")
  (wrong-if "5.4027" "Multiply 603 x 9 = 5,427 as a whole number first. Then count 3 places: 5.427.")
  (hint "603 x 9 = 5,427."))
```

---

```check
(text
  (ask "Find 0.15 x 0.6.")
  (accept "0.09") (accept ".09") (accept "0.090") (accept ".090")
  (true "0.15 * 0.6 = 0.09")
  (wrong-if "0.9" "15 x 6 = 90, and the product needs 3 decimal places: 0.090. That is 0.09.")
  (hint "15 x 6 = 90."))
```

```check
(text
  (ask "Find 3.42 x 1.6.")
  (accept "5.472")
  (true "3.42 * 1.6 = 5.472")
  (wrong-if "54.72" "Estimate: 3 x 2 = 6. 54.72 is far too big. 2 + 1 = 3 decimal places.")
  (hint "342 x 16 = 5,472."))
```

Multiply as whole numbers, give the product as many decimal places as the factors have together, and check with an estimate.
