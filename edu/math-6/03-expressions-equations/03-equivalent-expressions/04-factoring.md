# Writing a sum as a product

```lesson
(objective "Use the distributive property and the greatest common factor to write a sum as a product, such as 24x + 18y = 6(4x + 3y).")
(standards "6.EE.A.3")
(minutes 25)
```

You can use the distributive property backward, to write a sum as a
product of a number and a sum.

As in part 1, a sum of numbers can be written with its greatest common
factor: $36 + 8 = 4(9 + 2)$. The same works with variables.

Look at $24x + 18y$. The greatest common factor of 24 and 18 is 6:

- $24x = 6 * 4x$
- $18y = 6 * 3y$

So $24x + 18y = 6(4x + 3y)$.

```figure
(m6p3-rects 70 70 90 '(130 100) '("4x" "3y") "6" '("24x" "18y"))
(label 175 30 "24x + 18y = 6(4x + 3y)" 'body 'bold)
(caption "Not to scale: x and y can be any numbers")
```

```check
(number
  (ask "12x + 8 = ?(3x + 2). What number goes in front of the parentheses?")
  (answer 4) (true "12 = 4 * 3") (true "8 = 4 * 2")
  (wrong-if 2 "2(3x + 2) is 6x + 4, not 12x + 8. The greatest common factor of 12 and 8 is 4.")
  (wrong-if 12 "12 does not divide 8. Find the greatest number that divides both 12 and 8.")
  (hint "The greatest common factor of 12 and 8."))
```

---

## Check by multiplying out

You can check a product by multiplying it out again:

$$ 6(4x + 3y) = 24x + 18y $$

The sum inside should have no common factor left. $24x + 18y$ is also
$2(12x + 9y)$, which is true, but 12 and 9 still share 3: use the
greatest common factor.

```check
(choice
  (ask "Which writes" (math "15a + 10b") "with the greatest common factor?")
  (right "5(3a + 2b)")
  (wrong "5(3a + 10b)" "Divide both terms by 5: 10b ÷ 5 = 2b. Multiply out to check: 5 · 10b is 50b.")
  (wrong "15(a + 10b)" "15 does not divide 10. The greatest common factor of 15 and 10 is 5.")
  (hint "Divide each term by the greatest common factor of 15 and 10."))
```

---

## A term that is all factor

In $7x + 7$, the greatest common factor is 7. The term 7 is $7 * 1$,
so a 1 is left inside:

$$ 7x + 7 = 7(x + 1) $$

```check
(choice
  (ask "Which is equivalent to" (math "9n + 9") "?")
  (right "9(n + 1)")
  (wrong "9(n)" "Multiply out: 9 · n is only 9n. The term 9 is 9 · 1, so a 1 stays inside.")
  (wrong "9(n + 9)" "Multiply out: 9 · 9 = 81, not 9. 9 ÷ 9 = 1.")
  (hint "9 = 9 · 1."))
```

---

## Worked example

```example
(example
  (problem "Write $20x + 30$ as a product with the greatest common factor.")
  (step "The greatest common factor of 20 and 30 is 10.")
  (step "$20x ÷ 10 = 2x$ and $30 ÷ 10 = 3$.")
  (step "Check: $10(2x + 3) = 20x + 30$.")
  (answer "$20x + 30 = 10(2x + 3)$"))
```

Now you finish one: $16y + 40$. The greatest common factor of 16 and
40 is 8.

```text
16y ÷ 8 = 2y
40 ÷ 8 = ?
```

```check
(text
  (ask "Write 16y + 40 as a product.")
  (accept "8(2y+5)") (accept "8(2y + 5)") (accept "8(5+2y)") (accept "8(5 + 2y)")
  (accept "8*(2y+5)") (accept "8 * (2y + 5)")
  (wrong-if "4(4y+10)" "4(4y + 10) is equivalent, but 4 and 10 still share 2. Use the greatest common factor, 8.")
  (wrong-if "8(2y+40)" "Divide both terms by 8: 40 ÷ 8 = 5.")
  (hint "40 ÷ 8 = 5."))
```

---

## Practice

```check
(number
  (ask "What is the greatest common factor you use to write" (math "18m + 27") "as a product?")
  (answer 9)
  (wrong-if 3 "3 divides both, but 9 is greater and divides both: 18 = 9 · 2 and 27 = 9 · 3.")
  (hint "List the factors of 18 and 27."))
```

```check
(choice
  (ask "Which is equivalent to" (math "24x + 18y") "?")
  (right "6(4x + 3y)")
  (wrong "6(4x + 18y)" "Both terms are divided by 6. 18y ÷ 6 = 3y.")
  (wrong "3(8x + 18y)" "Multiply out: 3 · 18y = 54y, not 18y. And 6 is the greatest common factor.")
  (hint "24 = 6 · 4 and 18 = 6 · 3."))
```

---

```check
(choice
  (ask "Is 4(3x + 6) the product with the greatest common factor for 12x + 24?")
  (right "No: 3 and 6 still share 3, so use 12(x + 2)." (true "4 * 3 = 12") (true "12 * 2 = 24"))
  (wrong "Yes: multiplying out gives 12x + 24." "It is equivalent, but 3x + 6 still has a common factor, 3. The greatest common factor of 12 and 24 is 12.")
  (hint "Do 3 and 6 share a factor?"))
```

So: to write a sum as a product, divide each term by the greatest common factor, put what is left in parentheses, and check by multiplying out.
