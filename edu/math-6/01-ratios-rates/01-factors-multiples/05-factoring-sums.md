# Writing a sum as a product

```lesson
(objective "Use the distributive property to write a sum of two whole numbers with a common factor as a multiple of a sum with no common factor, such as 36 + 8 = 4 x (9 + 2).")
(standards "6.NS.B.4")
(minutes 25)
```

You can write a sum like 36 + 8 as a number times a smaller sum.

A reminder of the distributive property: to multiply a sum, multiply
each part and add.

$$ 4 * (9 + 2) = 4 * 9 + 4 * 2 = 36 + 8 $$

So 36 + 8 and $4 * (9 + 2)$ are the same number, 44.

```check
(number
  (ask "Use the distributive property: 5 × (3 + 4) = 5 × 3 + 5 × 4 = ?")
  (answer 35) (from "5 * 3 + 5 * 4")
  (wrong-if 19 "19 is 5 × 3 + 4: the 5 must multiply the 4 too.")
  (wrong-if 12 "12 is 5 + 3 + 4. The 5 multiplies each part.")
  (hint "5 × 3 = 15 and 5 × 4 = 20."))
```

---

## The other way

Now go from the sum to the product. In 36 + 8, both numbers have the
factor 4: 36 = 4 × 9 and 8 = 4 × 2. Take the 4 out:

$$ 36 + 8 = 4 * 9 + 4 * 2 $$

$$ 4 * 9 + 4 * 2 = 4 * (9 + 2) $$

The picture shows it. A rectangle 4 rows high has 36 squares on one
side and 8 on the other: 4 rows of 9 + 2.

```figure
(grid 50 90 11 4 20)
(frame 50 90 180 80 'ink 2.5)
(frame 230 90 40 80 'ink 2.5)
(label 140 80 "9" 'body 'bold)
(label 250 80 "2" 'body 'bold)
(text 42 135 "4" 'right 'body 'bold)
(caption "36 + 8 = 4 × (9 + 2)")
```

```check
(number
  (ask "Fill in the box: 18 + 30 = 6 × (? + 5)")
  (answer 3) (from "18 ÷ 6")
  (true "6 * (3 + 5) = 18 + 30")
  (wrong-if 12 "12 is 18 - 6. The 6 is a factor: 18 = 6 × 3.")
  (wrong-if 18 "6 × (18 + 5) = 138, not 48. Divide 18 by 6.")
  (hint "18 = 6 × ?"))
```

---

## Take out the greatest

36 + 8 = 2 × (18 + 4) is also true. But 18 and 4 still have a common
factor, 2. When you take out the greatest common factor, the sum left
has no common factor but 1. That is the form we want here.

```check
(choice
  (ask "Which writes 24 + 36 with the greatest common factor taken out?")
  (right "12 × (2 + 3)" (true "12 * (2 + 3) = 24 + 36"))
  (wrong "6 × (4 + 6)" (true "6 * (4 + 6) = 24 + 36")
    "This is true, but 4 and 6 still share the factor 2. The greatest common factor of 24 and 36 is 12.")
  (wrong "4 × (6 + 9)" (true "4 * (6 + 9) = 24 + 36")
    "This is true, but 6 and 9 still share the factor 3. Take out 12, the greatest common factor.")
  (wrong "12 × (2 + 36)" (false "12 * (2 + 36) = 24 + 36")
    "Both numbers must be divided by 12: 36 ÷ 12 = 3, so the sum is 2 + 3.")
  (hint "Find the greatest common factor of 24 and 36 first."))
```

---

## Worked example

```example
(example
  (problem "Write 42 + 28 as the greatest common factor times a sum.")
  (step "The greatest common factor of 42 and 28 is 14.")
  (step "42 ÷ 14 = 3 and 28 ÷ 14 = 2.")
  (step "So 42 + 28 = 14 × (3 + 2). 3 and 2 have no common factor but 1.")
  (step "Check: 14 × 5 = 70 and 42 + 28 = 70.")
  (answer "42 + 28 = 14 × (3 + 2)"))
```

$$ 42 + 28 = 14 * (3 + 2) $$

Now one to finish: 45 + 60 = ? × (3 + 4).

```check
(number
  (ask "45 + 60 = ? × (3 + 4). What number goes outside the parentheses?")
  (answer 15) (from "45 ÷ 3")
  (true "15 * (3 + 4) = 45 + 60")
  (wrong-if 5 "5 × (3 + 4) = 35, not 105. 45 ÷ 3 = 15.")
  (wrong-if 3 "3 × (3 + 4) = 21. The number outside is the greatest common factor, 15.")
  (hint "45 = ? × 3"))
```

---

## Practice

```check
(number
  (ask "27 + 63 = 9 × (3 + ?). What is the missing number?")
  (answer 7) (from "63 ÷ 9")
  (true "9 * (3 + 7) = 27 + 63")
  (wrong-if 54 "54 is 63 - 9. Divide: 63 = 9 × 7.")
  (hint "63 = 9 × ?"))
```

```check
(choice
  (ask "Which writes 16 + 40 with the greatest common factor taken out?")
  (right "8 × (2 + 5)" (true "8 * (2 + 5) = 16 + 40"))
  (wrong "4 × (4 + 10)" (true "4 * (4 + 10) = 16 + 40")
    "This is true, but 4 and 10 still share the factor 2. The greatest common factor of 16 and 40 is 8.")
  (wrong "2 × (8 + 20)" (true "2 * (8 + 20) = 16 + 40")
    "This is true, but 8 and 20 still share 4. Take out 8.")
  (wrong "8 × (2 + 40)" (false "8 * (2 + 40) = 16 + 40")
    "Divide both numbers by 8: 40 ÷ 8 = 5.")
  (hint "What is the greatest common factor of 16 and 40?"))
```

---

```check
(choice
  (ask "Which sum can NOT be written as a whole number greater than 1 times a sum?")
  (right "7 + 9")
  (explain "The greatest common factor of 7 and 9 is 1, so there is no greater factor to take out.")
  (wrong "6 + 9" (true "3 * (2 + 3) = 6 + 9") "6 and 9 share 3: 6 + 9 = 3 × (2 + 3).")
  (wrong "10 + 25" (true "5 * (2 + 5) = 10 + 25") "10 and 25 share 5: 10 + 25 = 5 × (2 + 5).")
  (wrong "14 + 21" (true "7 * (2 + 3) = 14 + 21") "14 and 21 share 7: 14 + 21 = 7 × (2 + 3).")
  (hint "Look for a pair whose only common factor is 1."))
```

```check
(number
  (ask "20 + 50 = ? × (2 + 5). What number goes outside the parentheses?")
  (answer 10) (from "20 ÷ 2")
  (true "10 * (2 + 5) = 20 + 50")
  (wrong-if 5 "5 × (2 + 5) = 35. 20 ÷ 2 = 10.")
  (hint "20 = ? × 2"))
```

So: find the greatest common factor, divide each number by it, and write the sum as that factor times the sum of the quotients.
