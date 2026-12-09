# Three ways to write a remainder

```lesson
(objective "Write a remainder as a whole number, as a fraction and as a decimal by writing zeros after the decimal point and dividing on, such as 47 ÷ 4 = 11 R 3 = 11 3/4 = 11.75.")
(standards "6.NS.B.2")
(minutes 25)
```

A remainder can be written as a whole number, as a fraction or as part of a decimal.

$47 ÷ 4$: 11 fours fit in 47, and 3 is left. As a whole number remainder, that is 11 R 3 (say "11 remainder 3").

```figure
(m6p2-ldiv 140 40 "4" "47" "11" 1 '(("4" 0 #t) ("07" 1 #f) ("4" 1 #t) ("3" 1 #f)))
(text 184 40 "R 3" 'left 'body 'bold)
(caption "47 = 4 x 11 + 3")
```

```check
(number
  (ask "59 ÷ 6 is 9 with a remainder. What is the remainder?")
  (answer 5) (from "59 - 6 * 9")
  (true "59 = 6 * 9 + 5")
  (wrong-if 9 "9 is the quotient. What is left: 59 - 54 = 5.")
  (wrong-if 54 "54 is 9 x 6, the part that fits. The remainder is what is left over.")
  (hint "9 x 6 = 54."))
```

---

## As a fraction

The 3 left over is still to be divided by 4. 3 shared by 4 is $3/4$. So the remainder becomes a fraction: the remainder over the divisor.

$$ 47 ÷ 4 = 11 3/4 $$

Check: $11 3/4 = 47/4$, and $47/4 = 47 ÷ 4$.

```check
(fraction
  (ask "Write 59 ÷ 6 as a mixed number.")
  (answer 59 6) (equivalent) (true "59 ÷ 6 = 59/6")
  (wrong-if (9 5) "That is the quotient over the remainder. The fraction is the remainder over the divisor: 9 5/6.")
  (hint "9 R 5: the 5 is still to be divided by 6."))
```

---

## As a decimal

Or keep dividing. Write a decimal point after 47 and zeros after it: $47 = 47.00$. Put the decimal point of the quotient straight above.

The 3 left becomes 30 tenths: $30 ÷ 4 = 7$ tenths, 2 tenths left. 2 tenths are 20 hundredths: $20 ÷ 4 = 5$ hundredths.

```figure
(m6p2-ldiv 140 24 "4" "47.00" "11.75" 4 '(("4" 0 #t) ("07" 1 #f) ("4" 1 #t) ("3 0" 3 #f) ("2 8" 3 #t) ("20" 4 #f) ("20" 4 #t) ("0" 4 #f)))
(caption "47 ÷ 4 = 11.75")
```

```check
(text
  (ask "Find 13 ÷ 4 as a decimal.")
  (accept "3.25") (accept "3.250")
  (true "13 ÷ 4 = 3.25")
  (wrong-if "3.1" "3 R 1 is not 3.1. The 1 left is 10 tenths: 10 ÷ 4 = 2, 2 left. Then 20 hundredths ÷ 4 = 5.")
  (wrong-if "3" "Keep dividing: write 13.00 and divide on past the decimal point.")
  (hint "13 ÷ 4 = 3, with 1 left. Write 13.00.")
  (hint "10 tenths ÷ 4 = 2, 2 left. 20 hundredths ÷ 4 = 5."))
```

---

## Worked example

```example
(example
  (problem "Write 27 ÷ 8 in all three ways.")
  (step "27 ÷ 8 = 3, with 3 left: 3 R 3.")
  (step "The 3 left over divided by 8 is 3/8: 3 3/8.")
  (step "Write 27.000. 30 tenths ÷ 8 = 3, 6 left. 60 hundredths ÷ 8 = 7, 4 left. 40 thousandths ÷ 8 = 5.")
  (step "So 3.375. Check: 3/8 = 0.375.")
  (answer "27 ÷ 8 = 3 R 3 = 3 3/8 = 3.375"))
```

```check
(text
  (ask "Now you: find 22 ÷ 5 as a decimal.")
  (accept "4.4") (accept "4.40")
  (true "22 ÷ 5 = 4.4")
  (wrong-if "4.2" "4 R 2 is not 4.2. The 2 left is 20 tenths: 20 ÷ 5 = 4 tenths.")
  (hint "22 ÷ 5 = 4, 2 left. 20 tenths ÷ 5 = ?"))
```

---

## Practice

```check
(fraction
  (ask "Write 85 ÷ 4 as a mixed number.")
  (answer 85 4) (equivalent) (true "85 ÷ 4 = 85/4")
  (wrong-if (21 1) "21 R 1: the 1 left over is still to be divided by 4. So 21 1/4.")
  (hint "85 ÷ 4 = 21, 1 left."))
```

```check
(text
  (ask "Find 7 ÷ 8 as a decimal.")
  (accept "0.875") (accept ".875")
  (true "7 ÷ 8 = 0.875")
  (wrong-if "1.14" "That is 8 ÷ 7, the other way round. 8 does not fit in 7: write 0 and a decimal point, then divide 70 tenths by 8.")
  (wrong-if "0.7" "Keep dividing: 70 tenths ÷ 8 = 8, 6 left. Then 60 hundredths and 40 thousandths.")
  (hint "7 = 7.000. 8 fits 0 times in 7, so start with 70 tenths."))
```

---

```check
(text
  (ask "Find 214 ÷ 8 as a decimal.")
  (accept "26.75") (accept "26.750")
  (true "214 ÷ 8 = 26.75")
  (wrong-if "26.6" "26 R 6 is not 26.6. 6 left is 60 tenths: 60 ÷ 8 = 7, 4 left. 40 hundredths ÷ 8 = 5.")
  (hint "214 ÷ 8 = 26, 6 left."))
```

```check
(number
  (ask "100 ÷ 7 = 14 R ?. What is the remainder?")
  (answer 2) (from "100 - 7 * 14")
  (true "100 = 7 * 14 + 2")
  (wrong-if 14 "14 is the quotient. 7 x 14 = 98, so 2 is left.")
  (hint "7 x 14 = 98."))
```

A remainder can stay a whole number, become the fraction remainder over divisor, or be divided on into decimal places.
