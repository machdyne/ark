# Zeros and bigger numbers

```lesson
(objective "Divide when the quotient has a zero in it, and divide 5-digit numbers and by 3-digit numbers, such as 20,604 ÷ 34 = 606.")
(standards "6.NS.B.2")
(minutes 30)
```

Sometimes the divisor does not fit at all in a step. Then that digit of the quotient is 0, and you must write it.

$6328 ÷ 7$: $63 ÷ 7 = 9$, with nothing left. Bring down 2. 7 does not fit in 2, so write 0 in the quotient. $0 * 7 = 0$, and 2 is left. Bring down 8: $28 ÷ 7 = 4$.

```figure
(m6p2-ldiv 140 30 "7" "6328" "904" 3 '(("63" 1 #t) ("02" 2 #f) ("0" 2 #t) ("28" 3 #f) ("28" 3 #t) ("0" 3 #f)))
(caption "6,328 ÷ 7 = 904")
```

```check
(choice
  (ask "Kai finds 6,328 ÷ 7 = 94. What went wrong?")
  (right "He left out the 0: 7 does not fit in 2, so the quotient is 904" (true "6328 ÷ 7 = 904"))
  (wrong "Nothing: 94 is right" (false "94 * 7 = 6328")
    "Check: 94 x 7 = 658, far less than 6,328. A step where 7 does not fit still needs a digit: 0.")
  (wrong "The answer should be 940" (false "940 * 7 = 6328")
    "940 x 7 = 6,580. The 0 belongs where 7 does not fit in 2, in the middle.")
  (hint "Every digit you bring down gives one digit of the quotient."))
```

---

## Five digits

$20604 ÷ 34$: 34 does not fit in 2 or in 20. Start with 206, so the first digit goes over the 6.

$206 ÷ 34$ is 6: $6 * 34 = 204$, 2 left. Bring down 0: 20. 34 does not fit in 20, so write 0. Bring down 4: 204, and $204 ÷ 34 = 6$.

```figure
(m6p2-ldiv 150 30 "34" "20604" "606" 4 '(("204" 2 #t) ("20" 3 #f) ("0" 3 #t) ("204" 4 #f) ("204" 4 #t) ("0" 4 #f)))
(caption "20,604 ÷ 34 = 606")
```

```check
(number
  (ask "How many digits does the quotient of 20,604 ÷ 34 have?")
  (answer 3) (from "3") (true "20604 ÷ 34 = 606")
  (wrong-if 5 "The quotient starts over the 6 of 206, not over the first 2. So it has 3 digits.")
  (wrong-if 2 "Do not forget the 0: 34 does not fit in 20, and that step still gives a digit.")
  (hint "Where does the first digit go?"))
```

---

## Three-digit divisors

$9594 ÷ 123$: 123 does not fit in 95, so use 959. Round 123 to 120: $959 ÷ 120$ is about 7.

$7 * 123 = 861$, and $959 - 861 = 98$. Bring down 4: 984. $8 * 123 = 984$.

```figure
(m6p2-ldiv 150 40 "123" "9594" "78" 3 '(("861" 2 #t) ("984" 3 #f) ("984" 3 #t) ("0" 3 #f)))
(caption "9,594 ÷ 123 = 78")
```

```check
(number
  (ask "Find 9,594 ÷ 123.")
  (answer 78) (from "9594 ÷ 123")
  (wrong-if 87 "The first step is 959 ÷ 123, which is 7. The second is 984 ÷ 123 = 8.")
  (wrong-if 780 "123 does not fit in 95, so the quotient starts over the 9 of 959. It has 2 digits.")
  (hint "959 ÷ 120 is about 7."))
```

---

## Worked example

```example
(example
  (problem "Find 24,360 ÷ 12.")
  (step "24 ÷ 12 = 2, nothing left. Bring down 3.")
  (step "12 does not fit in 3: write 0. Bring down 6: 36.")
  (step "36 ÷ 12 = 3, nothing left. Bring down 0.")
  (step "12 does not fit in 0: write 0.")
  (step "Check: 2,030 x 12 = 24,360.")
  (answer "24,360 ÷ 12 = 2,030"))
```

```check
(number
  (ask "Now you: find 18,450 ÷ 45.")
  (answer 410) (from "18450 ÷ 45")
  (wrong-if 41 "After 45 ÷ 45 = 1, bring down 0. 45 does not fit in 0: write a last 0. So 410.")
  (hint "184 ÷ 45 is 4, with 4 left.")
  (hint "Bring down 5: 45 ÷ 45 = 1. Then bring down 0."))
```

---

## Practice

```check
(number
  (ask "Find 4,212 ÷ 6.")
  (answer 702) (from "4212 ÷ 6")
  (wrong-if 72 "6 does not fit in 1: that step needs a 0. 42 ÷ 6 = 7, then 0, then 12 ÷ 6 = 2.")
  (hint "42 ÷ 6 = 7. Then bring down 1."))
```

```check
(number
  (ask "Find 31,725 ÷ 75.")
  (answer 423) (from "31725 ÷ 75")
  (wrong-if 4230 "75 does not fit in 3 or 31, so the quotient starts over the 7 of 317. It has 3 digits.")
  (hint "317 ÷ 75: round 75 to 80. About 4."))
```

---

```check
(number
  (ask "Find 50,925 ÷ 105.")
  (answer 485) (from "50925 ÷ 105")
  (wrong-if 4850 "105 does not fit in 50, so the quotient starts over the 9 of 509. It has 3 digits.")
  (hint "509 ÷ 105 is about 4: 4 x 105 = 420.")
  (hint "Bring down 2: 892. 8 x 105 = 840."))
```

```check
(choice
  (ask "Which is 6,030 ÷ 3?")
  (right "2,010" (true "6030 ÷ 3 = 2010"))
  (wrong "201" (false "6030 ÷ 3 = 201")
    "201 x 3 = 603. After 3 ÷ 3 = 1, you still bring down the last 0, and 3 does not fit: one more 0.")
  (wrong "21" (false "6030 ÷ 3 = 21")
    "21 x 3 = 63. Each step needs a digit, also where 3 does not fit: 2, 0, 1, 0.")
  (hint "Every digit after the first step gives one digit of the quotient."))
```

When the divisor does not fit in a step, write 0 in the quotient and bring down the next digit.
