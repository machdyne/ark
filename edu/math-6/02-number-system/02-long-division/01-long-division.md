# Long division

```lesson
(objective "Divide a multi-digit number by a one-digit number with long division: divide, multiply, subtract and bring down the next digit.")
(standards "6.NS.B.2")
(minutes 25)
(keywords "long division")
```

You can divide any whole number by a one-digit number one digit at a time, from the left.

**Long division** is the standard algorithm for dividing. You find the quotient one digit at a time and write each step under the dividend.

In the United States it is written like this: the divisor on the left, the dividend under the bar, and the quotient on top. Some other countries write the same steps in a different layout.

```figure
(m6p2-ldiv 150 40 "4" "852" "213" 2 '(("8" 0 #t) ("05" 1 #f) ("4" 1 #t) ("12" 2 #f) ("12" 2 #t) ("0" 2 #f)))
(text 40 40 "quotient" 'left 'small)
(text 40 62 "divisor" 'left 'small)
(text 230 62 "dividend" 'left 'small)
(caption "852 ÷ 4 = 213")
```

```check
(choice
  (ask "In the layout for 852 ÷ 4, where is 852 written?")
  (right "Under the bar, to the right of the 4")
  (wrong "On top of the bar"
    "The top is for the quotient, the answer. The dividend 852 goes under the bar.")
  (wrong "To the left of the bar"
    "The divisor, 4, goes on the left. The dividend 852 goes under the bar.")
  (hint "Look at the figure."))
```

---

## Four steps, again and again

For each digit of the quotient:

1. Divide: how many 4s fit in 8? $8 ÷ 4 = 2$, so write 2 over the 8.
2. Multiply: $2 * 4 = 8$. Write 8 under the 8.
3. Subtract: $8 - 8 = 0$.
4. Bring down the next digit, 5. Now you have 5.

Then start again: how many 4s fit in 5? 1. $1 * 4 = 4$, and $5 - 4 = 1$. Bring down the 2: 12. $12 ÷ 4 = 3$.

```check
(number
  (ask "In 852 ÷ 4, after you bring down the 2, you have 12. Which digit goes next in the quotient?")
  (answer 3) (from "12 ÷ 4")
  (wrong-if 2 "2 is the digit you brought down. Now divide: how many 4s fit in 12?")
  (hint "How many 4s fit in 12?"))
```

---

## When the first digit is too small

$3745 ÷ 5$: 3 is less than 5, so no 5s fit in 3. Use the first two digits: 37. $37 ÷ 5$ is 7, with 2 left.

The quotient starts over the 7. It has 3 digits: 749.

```figure
(m6p2-ldiv 140 30 "5" "3745" "749" 3 '(("35" 1 #t) ("24" 2 #f) ("20" 2 #t) ("45" 3 #f) ("45" 3 #t) ("0" 3 #f)))
(caption "3,745 ÷ 5 = 749")
```

```check
(number
  (ask "How many digits does the quotient of 2,916 ÷ 6 have?")
  (answer 3) (from "3")
  (true "2916 ÷ 6 = 486")
  (wrong-if 4 "6 does not fit in 2, so the first digit goes over the 9. 29 ÷ 6 starts it: 3 digits.")
  (hint "Does 6 fit in 2? If not, start with 29."))
```

---

## A remainder

Sometimes something is left at the end. $437 ÷ 6$ is 72 with 5 left over: 72 R 5. The remainder must be less than the divisor.

```figure
(m6p2-ldiv 140 40 "6" "437" "72" 2 '(("42" 1 #t) ("17" 2 #f) ("12" 2 #t) ("5" 2 #f)))
(text 198 40 "R 5" 'left 'body 'bold)
(caption "437 = 6 x 72 + 5")
```

```check
(number
  (ask "What is the remainder of 437 ÷ 6?")
  (answer 5) (from "437 - 6 * 72")
  (true "437 = 6 * 72 + 5")
  (wrong-if 72 "72 is the quotient. The remainder is what is left at the bottom: 17 - 12 = 5.")
  (hint "Look at the last subtraction."))
```

---

## Worked example

```example
(example
  (problem "Find 2,916 ÷ 6.")
  (step "6 does not fit in 2. Divide 29 by 6: 4. 4 x 6 = 24, and 29 - 24 = 5.")
  (step "Bring down 1: 51. 51 ÷ 6 is 8. 8 x 6 = 48, and 51 - 48 = 3.")
  (step "Bring down 6: 36. 36 ÷ 6 = 6. 6 x 6 = 36, and 36 - 36 = 0.")
  (step "Check: 486 x 6 = 2,916.")
  (answer "2,916 ÷ 6 = 486"))
```

```check
(number
  (ask "Now you: find 1,488 ÷ 4.")
  (answer 372) (from "1488 ÷ 4")
  (wrong-if 3720 "Too many digits: 4 does not fit in 1, so start with 14 ÷ 4.")
  (wrong-if 362 "Check the middle step: 28 ÷ 4 = 7, not 6.")
  (hint "Start with 14 ÷ 4 = 3, 2 left.")
  (hint "Bring down 8: 28 ÷ 4 = 7."))
```

---

## Practice

```check
(number
  (ask "Find 936 ÷ 3.")
  (answer 312) (from "936 ÷ 3")
  (wrong-if 32 "Each step gives a digit. 9 ÷ 3 = 3, then 3 ÷ 3 = 1, then 6 ÷ 3 = 2.")
  (hint "9 ÷ 3 first."))
```

```check
(number
  (ask "Find 5,175 ÷ 9.")
  (answer 575) (from "5175 ÷ 9")
  (wrong-if 5750 "9 does not fit in 5, so the quotient starts over the 1: 51 ÷ 9. It has 3 digits.")
  (hint "51 ÷ 9 = 5, 6 left."))
```

---

```check
(number
  (ask "850 ÷ 7 has a remainder. What is the quotient (the whole number part)?")
  (answer 121) (from "(850 - 3) ÷ 7")
  (true "850 = 7 * 121 + 3")
  (wrong-if 12 "After 8 and 15, bring down the 0: 10 ÷ 7 = 1. Every digit of 850 gives a digit of the quotient.")
  (hint "8 ÷ 7 = 1, 1 left. Bring down 5: 15."))
```

```check
(number
  (ask "And the remainder of 850 ÷ 7?")
  (answer 3) (from "850 - 7 * 121")
  (wrong-if 1 "Look at the last step: 10 - 7 = 3.")
  (hint "121 x 7 = 847."))
```

Long division repeats divide, multiply, subtract and bring down until no digits are left.
