# Dividing a decimal by a whole number

```lesson
(objective "Divide a decimal by a whole number with long division, keeping the decimal point of the quotient above the decimal point of the dividend, such as 45.36 ÷ 12 = 3.78.")
(standards "6.NS.B.3")
(minutes 25)
```

You divide a decimal by a whole number with long division, as with whole numbers. Put the decimal point of the quotient straight above the decimal point of the dividend.

$45.36 ÷ 12$: $45 ÷ 12 = 3$, with 9 left. Write the decimal point above. Bring down 3: $93 ÷ 12 = 7$, 9 left. Bring down 6: $96 ÷ 12 = 8$.

```figure
(m6p2-ldiv 140 30 "12" "45.36" "3.78" 4 '(("36" 1 #t) ("9 3" 3 #f) ("8 4" 3 #t) ("96" 4 #f) ("96" 4 #t) ("0" 4 #f)))
(caption "45.36 ÷ 12 = 3.78")
```

```check
(text
  (ask "Find 45.36 ÷ 12.")
  (accept "3.78") (accept "3.780")
  (true "45.36 ÷ 12 = 3.78")
  (wrong-if "378" "The quotient needs a decimal point straight above the one in 45.36. Estimate: 45 ÷ 12 is a little under 4.")
  (wrong-if "37.8" "The point goes above the point of the dividend, after the 3. Estimate: 45 ÷ 12 is about 4.")
  (hint "Estimate first: 48 ÷ 12 = 4."))
```

---

## Quotients less than 1

$2.94 ÷ 7$: 7 does not fit in 2, so write 0 over the 2 and the decimal point above. Then $29 ÷ 7 = 4$, 1 left, and $14 ÷ 7 = 2$.

$$ 2.94 ÷ 7 = 0.42 $$

```check
(text
  (ask "Find 3.6 ÷ 24.")
  (accept "0.15") (accept ".15") (accept "0.150")
  (true "3.6 ÷ 24 = 0.15")
  (wrong-if "1.5" "24 does not fit in 3, so the ones digit is 0: 0.1... The quotient is less than 1.")
  (wrong-if "0.015" "The decimal point goes straight above the point in 3.6. 36 tenths ÷ 24 = 1 tenth, 12 left.")
  (hint "24 does not fit in 3: write 0. Then 36 ÷ 24 = 1, 12 left.")
  (hint "Write a 0 after 3.6 and bring it down: 120 ÷ 24 = 5."))
```

---

## Writing zeros

When something is left after the last digit, write a 0 after it and keep dividing. A 0 at the end of a decimal does not change its value.

$5.4 ÷ 8$: write 5.400. $54 ÷ 8 = 6$, 6 left. $60 ÷ 8 = 7$, 4 left. $40 ÷ 8 = 5$. So 0.675.

```check
(text
  (ask "Find 5.4 ÷ 8.")
  (accept "0.675") (accept ".675")
  (true "5.4 ÷ 8 = 0.675")
  (wrong-if "0.6" "6 tenths are left after 0.6. Write zeros and keep dividing: 60 hundredths ÷ 8.")
  (wrong-if "0.6 R 6" "With decimals, write zeros and divide on instead of stopping with a remainder.")
  (hint "Write 5.400 and keep dividing."))
```

---

## Worked example

```example
(example
  (problem "Find 61.2 ÷ 18.")
  (step "18 does not fit in 6. 61 ÷ 18 = 3: 3 x 18 = 54, 7 left.")
  (step "Write the decimal point above. Bring down 2: 72 ÷ 18 = 4, nothing left.")
  (step "Estimate: 60 ÷ 20 = 3. 3.4 is close.")
  (answer "61.2 ÷ 18 = 3.4"))
```

```check
(text
  (ask "Now you: find 9.03 ÷ 3.")
  (accept "3.01") (accept "3.010")
  (true "9.03 ÷ 3 = 3.01")
  (wrong-if "3.1" "3 does not fit in 0 tenths: that place needs a 0. 3.01.")
  (wrong-if "0.301" "The decimal point goes straight above the point in 9.03. 9 ÷ 3 = 3 ones.")
  (hint "9 ÷ 3 = 3. Then 0 ÷ 3 = 0, then 3 ÷ 3 = 1."))
```

---

## Practice

```check
(text
  (ask "Find 7.65 ÷ 5.")
  (accept "1.53") (accept "1.530")
  (true "7.65 ÷ 5 = 1.53")
  (wrong-if "15.3" "The point goes straight above the point in 7.65. Estimate: 7.65 ÷ 5 is a little over 1.")
  (hint "7 ÷ 5 = 1, 2 left."))
```

```check
(text
  (ask "Find 0.396 ÷ 12.")
  (accept "0.033") (accept ".033")
  (true "0.396 ÷ 12 = 0.033")
  (wrong-if "0.33" "12 does not fit in 3 tenths: write 0 in the tenths. 39 hundredths ÷ 12 = 3, 3 left.")
  (hint "12 does not fit in 0 or 3. Start with 39 hundredths."))
```

---

```check
(text
  (ask "Find 104.5 ÷ 22.")
  (accept "4.75") (accept "4.750")
  (true "104.5 ÷ 22 = 4.75")
  (wrong-if "4.7" "1.1 is left after 4.7. Write a 0 and keep dividing: 110 ÷ 22 = 5.")
  (hint "104 ÷ 22 = 4, 16 left.")
  (hint "Bring down 5: 165 ÷ 22 = 7, 11 left. Write a 0."))
```

```check
(choice
  (ask "Where does the decimal point of the quotient go in long division by a whole number?")
  (right "Straight above the decimal point of the dividend")
  (wrong "After the last digit of the quotient"
    "That gives a whole number, which is often far too big. Estimate to see: 45.36 ÷ 12 is about 4, not 378.")
  (wrong "Count the decimal places of the dividend and the divisor and add them"
    "That rule is for multiplying. For dividing by a whole number, the point goes straight up.")
  (hint "Each digit of the quotient sits above the place it came from."))
```

When you divide a decimal by a whole number, the quotient's decimal point goes straight above the dividend's, and you write zeros to divide on.
