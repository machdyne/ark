# How many groups fit?

```lesson
(objective "Divide a fraction by a fraction as \"how many groups\", with fraction bars and a number line, such as (3/4) ÷ (1/8) = 6 because six 1/8s fit in 3/4.")
(standards "6.NS.A.1")
(minutes 25)
```

You can divide a fraction by a fraction by asking how many groups of one fit in the other.

$12 ÷ 3$ asks: how many 3s fit in 12? In the same way, $(3/4) ÷ (1/8)$ asks: how many 1/8s fit in 3/4?

The top bar shows 3/4. The bar under it is the same whole, cut into eighths. 3/4 is the same as 6/8, so six 1/8s fit.

$$ (3/4) ÷ (1/8) = 6 $$

```figure
(frac-bar-at 40 30 240 26 4 3 'warm)
(text 290 48 "3/4" 'left 'small)
(m6p2-fit 40 90 240 1 8 6 1)
(text 290 108 "1/8s" 'left 'small)
(caption "six groups of 1/8 fit in 3/4")
```

```check
(number
  (ask "How many 1/4s fit in 3/4? That is" (math "(3/4) ÷ (1/4)") ".")
  (answer 3) (from "(3/4) ÷ (1/4)")
  (wrong-if 0.1875 "That is (3/4) x (1/4), a part of 3/4. The question asks how many 1/4s fit in 3/4.")
  (wrong-if 1 "1 is the whole. Count the fourths in 3/4: there are 3 of them.")
  (hint "3/4 is 3 fourths."))
```

---

## Jumps on a number line

A number line shows the same idea. Start at 0 and jump by 1/6 until you reach 1/2.

$(1/2) ÷ (1/6)$: 3 jumps of 1/6 reach 1/2, so the quotient is 3.

```figure
(m6p2-line 30 290 150 1 6 'frac)
(nl-jump 0 (/ 1 6) 'cool "1")
(nl-jump (/ 1 6) (/ 2 6) 'cool "2")
(nl-jump (/ 2 6) (/ 3 6) 'cool "3")
(caption "3 jumps of 1/6 from 0 to 1/2 (that is, 3/6)")
```

```check
(number
  (ask "How many jumps of 1/6 reach 2/3? That is" (math "(2/3) ÷ (1/6)") ".")
  (answer 4) (from "(2/3) ÷ (1/6)")
  (wrong-if 0.1111111111 "That is (2/3) x (1/6). Count jumps instead: 2/3 is the same as 4/6.")
  (wrong-if 2 "2 is the numerator of 2/3. In sixths, 2/3 is 4/6, so 4 jumps of 1/6 fit.")
  (hint "Write 2/3 in sixths.")
  (hint "2/3 = 4/6."))
```

---

## Groups bigger than one part

The groups do not have to be unit fractions. How many 3/8s fit in 3/4?

3/4 is 6 eighths. A group of 3/8 is 3 eighths. Two groups of 3 eighths make 6 eighths.

$$ (3/4) ÷ (3/8) = 2 $$

```figure
(frac-bar-at 40 30 240 26 4 3 'warm)
(text 290 48 "3/4" 'left 'small)
(m6p2-fit 40 90 240 1 8 6 3)
(text 290 108 "3/8s" 'left 'small)
(caption "two groups of 3/8 fit in 3/4")
```

```check
(number
  (ask "How many 2/9s fit in 2/3? That is" (math "(2/3) ÷ (2/9)") ".")
  (answer 3) (from "(2/3) ÷ (2/9)")
  (wrong-if 6 "6 is the number of ninths in 2/3. Each group is 2 ninths, so count groups of 2: 6 ÷ 2.")
  (wrong-if 1 "The two numerators are both 2, but the parts are not the same size. In ninths, 2/3 is 6/9.")
  (hint "Write 2/3 in ninths.")
  (hint "6 ninths in groups of 2 ninths."))
```

---

## A quotient can be bigger

$(3/4) ÷ (1/8) = 6$, and 6 is much bigger than 3/4. That is right: the groups are small, so many of them fit.

Dividing does not always give a smaller number. When you divide by a fraction less than 1, the quotient is bigger than the number you started with (if that number is greater than 0).

```check
(choice
  (ask "Without working it out: is" (math "(1/2) ÷ (1/10)") "more or less than 1/2?")
  (right "More: many tenths fit in 1/2" (true "(1/2) ÷ (1/10) > 1/2"))
  (wrong "Less: dividing makes numbers smaller"
    "That is true when you divide by a number greater than 1. Here the groups are tenths, and 5 of them fit in 1/2.")
  (wrong "Equal to 1/2"
    "Only dividing by 1 keeps a number the same. 1/10 is less than 1.")
  (hint "How many tenths are in 1/2?"))
```

---

## Check by multiplying

A quotient can be checked by multiplying. If six 1/8s fit in 3/4, then 6 groups of 1/8 make 3/4:

$$ 6 * (1/8) = 6/8 = 3/4 $$

```check
(choice
  (ask "Which multiplication checks" (math "(2/3) ÷ (1/6) = 4") "?")
  (right "4 x (1/6) = 2/3" (true "4 * (1/6) = 2/3"))
  (wrong "4 x (2/3) = 8/3" (false "4 * (2/3) = 2/3")
    "That multiplies by the number you divided. Check the groups: 4 groups of 1/6 should make 2/3.")
  (wrong "(2/3) x (1/6) = 1/9" (false "(2/3) * (1/6) = 4")
    "That multiplies the two fractions you started with. The check is the quotient times the group size.")
  (hint "Quotient x group size = the number you divided."))
```

---

## Worked example

```example
(example
  (problem "Find (5/6) ÷ (1/12).")
  (step "The question: how many 1/12s fit in 5/6?")
  (step "Write 5/6 in twelfths: 5/6 = 10/12.")
  (step "10/12 is 10 twelfths, so ten 1/12s fit.")
  (step "Check: 10 x (1/12) = 10/12 = 5/6.")
  (answer "(5/6) ÷ (1/12) = 10"))
```

```check
(number
  (ask "Now you: how many 1/10s fit in 3/5? Find" (math "(3/5) ÷ (1/10)") ".")
  (answer 6) (from "(3/5) ÷ (1/10)")
  (wrong-if 3 "3 is the numerator of 3/5. In tenths, 3/5 is 6/10, so six 1/10s fit.")
  (wrong-if 0.06 "That is (3/5) x (1/10). Count how many tenths are in 3/5 instead.")
  (hint "3/5 = ?/10"))
```

---

## Practice

```check
(number
  (ask "Find" (math "(1/2) ÷ (1/8)") ".")
  (answer 4) (from "(1/2) ÷ (1/8)")
  (wrong-if 0.0625 "That is (1/2) x (1/8). How many eighths fit in 1/2? 1/2 = 4/8.")
  (hint "1/2 = 4/8."))
```

```check
(number
  (ask "Find" (math "(4/5) ÷ (2/5)") ".")
  (answer 2) (from "(4/5) ÷ (2/5)")
  (wrong-if 0.32 "That is (4/5) x (2/5). Count groups: 4 fifths in groups of 2 fifths.")
  (hint "4 fifths in groups of 2 fifths."))
```

---

```check
(number
  (ask "A lesson is 1/4 hour long. How many lessons fit in 3/4 hour?")
  (answer 3) (from "(3/4) ÷ (1/4)")
  (wrong-if 4 "4 is the denominator. 3/4 hour is 3 quarter hours, so 3 lessons fit.")
  (hint "How many 1/4s are in 3/4?"))
```

```check
(number
  (ask "Find" (math "(2/3) ÷ (1/9)") ".")
  (answer 6) (from "(2/3) ÷ (1/9)")
  (wrong-if 3 "3 is the denominator of 2/3. In ninths, 2/3 is 6/9, so six 1/9s fit.")
  (hint "2/3 = ?/9"))
```

To divide a fraction by a fraction, ask how many groups of the divisor fit in the dividend.
