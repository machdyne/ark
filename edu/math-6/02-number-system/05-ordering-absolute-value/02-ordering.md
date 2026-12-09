# Putting numbers in order

```lesson
(objective "Order three to five rational numbers, including negative fractions and decimals, from least to greatest, such as -2.5 < -1 3/4 < 0 < 0.6.")
(standards "6.NS.C.7a" "6.NS.C.7")
(minutes 25)
```

To put rational numbers in order, place them on a number line and read them from left to right.

Order -1 3/4, 0.6, -2.5 and 0. On the number line, -2.5 is farthest left, then -1 3/4, then 0, then 0.6. From least to greatest: -2.5 < -1 3/4 < 0 < 0.6.

```figure
(number-line 20 300 140 -3 1 0.25 1)
(nl-mark -2.5 'warm "-2.5")
(nl-mark -1.75 'warm "-1 3/4")
(nl-mark 0.6 'cool "0.6")
(caption "least on the left, greatest on the right")
```

```check
(choice
  (ask "Which list is in order from least to greatest?")
  (right "-3, -1 1/2, 0, 2" (true "-3 < (-3/2)") (true "-3/2 < 0"))
  (wrong "0, -1 1/2, 2, -3"
    "0 is not the least: every negative number is less than 0. Start with the number farthest left, -3.")
  (wrong "-1 1/2, -3, 0, 2" (false "-3/2 < (-3)")
    "-1 1/2 is to the right of -3, so it is greater. -3 comes first.")
  (hint "Start with the number farthest to the left."))
```

---

## Negative decimals

Two negative numbers: the one farther from 0 is less. -2.5 is 2.5 steps from 0 and -1.75 is 1.75 steps, so -2.5 is less.

With decimals, compare place by place, as you know: 2.5 > 1.75. For negative numbers the order turns around: -2.5 < -1.75.

```check
(choice
  (ask "Which is the least?")
  (right "-0.8" (true "-0.8 < (-0.75)") (true "-0.8 < (-0.08)"))
  (wrong "-0.75" (false "-0.75 < (-0.8)")
    "0.75 has more digits, but 0.80 > 0.75. So -0.8 is farther left than -0.75.")
  (wrong "-0.08" (false "-0.08 < (-0.8)")
    "-0.08 is only 8 hundredths from 0, so it is the greatest of the three, not the least.")
  (hint "Which is farthest from 0? It is farthest left."))
```

---

## Negative fractions

Write fractions with a common denominator, or as decimals, to see which is farther from 0.

-1/2 and -2/3: $1/2 = 3/6$ and $2/3 = 4/6$. -2/3 is farther left, so -2/3 < -1/2.

```check
(choice
  (ask "Which is true?")
  (right "-3/4 < -2/3" (true "-3/4 < (-2/3)"))
  (wrong "-2/3 < -3/4" (false "-2/3 < (-3/4)")
    "3/4 = 9/12 and 2/3 = 8/12. -3/4 is farther from 0, so it is the less one.")
  (wrong "They are equal" (false "-3/4 = (-2/3)")
    "With twelfths, 3/4 = 9/12 and 2/3 = 8/12. They are not equal.")
  (hint "Write both in twelfths."))
```

---

## Worked example

```example
(example
  (problem "Order 1.2, -0.5, -1 1/4 and -3/4 from least to greatest.")
  (step "Negative numbers first: -0.5, -1 1/4 and -3/4.")
  (step "As decimals: -0.5, -1.25 and -0.75.")
  (step "Farthest from 0 is least: -1.25, then -0.75, then -0.5.")
  (step "Then the positive number, 1.2.")
  (answer "-1 1/4 < -3/4 < -0.5 < 1.2"))
```

```check
(choice
  (ask "Now you: which list is in order from least to greatest?")
  (right "-2.1, -1.9, -1/2, 0.3" (true "-2.1 < (-1.9)") (true "-1.9 < (-1/2)"))
  (wrong "-1/2, -1.9, -2.1, 0.3" (false "-1/2 < (-1.9)")
    "That orders them by distance from 0. For negative numbers, farther from 0 is less: -2.1 first.")
  (wrong "0.3, -1/2, -1.9, -2.1"
    "That is from greatest to least. Least first: -2.1.")
  (hint "Which is farthest left?"))
```

---

## Practice

```check
(text
  (ask "Which number is the greatest: -4, -0.4, -4.4? Type it.")
  (accept "-0.4") (accept "-.4") (accept "- 0.4")
  (true "-0.4 > (-4)")
  (wrong-if "-4.4" "-4.4 is farthest from 0 on the left, so it is the least, not the greatest.")
  (hint "The greatest is farthest right. Here that is the one closest to 0."))
```

```check
(text
  (ask "Which number is the least: -2/5, -1/2, -3/10? Type it.")
  (accept "-1/2") (accept "-0.5") (accept "-.5") (accept "- 1/2")
  (true "-1/2 < (-2/5)") (true "-1/2 < (-3/10)")
  (wrong-if "-3/10" "In tenths: -4/10, -5/10, -3/10. -3/10 is closest to 0, so it is the greatest.")
  (hint "Write each in tenths."))
```

---

```check
(choice
  (ask "Which list is in order from least to greatest?")
  (right "-5, -2 1/2, 0, 1/4, 3" (true "-5 < (-5/2)"))
  (wrong "0, 1/4, -2 1/2, 3, -5" "Negative numbers come before 0 and the positive ones. Start at the left: -5.")
  (wrong "-2 1/2, -5, 0, 1/4, 3" (false "-5/2 < (-5)")
    "-5 is farther left than -2 1/2, so -5 is least.")
  (hint "Place them on a number line."))
```

```check
(choice
  (ask "At 6 a.m. it is -3.5 °C. At 8 a.m. it is -2 °C. At 7 a.m. it is between them. Which could the 7 a.m. temperature be?")
  (right "-2.8 °C" (true "-3.5 < (-2.8)") (true "-2.8 < (-2)"))
  (wrong "-4 °C" (false "-3.5 < (-4)")
    "-4 is less than -3.5, so it is not between -3.5 and -2.")
  (wrong "2.8 °C" (false "2.8 < (-2)")
    "2.8 is greater than 0, so it is not between two negative numbers.")
  (hint "Between -3.5 and -2 on the number line."))
```

To order rational numbers, place them on a number line and list them from left to right: among negative numbers, the one farther from 0 is less.
