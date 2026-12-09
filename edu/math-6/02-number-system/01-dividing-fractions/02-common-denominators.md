# Dividing with common denominators

```lesson
(objective "Divide fractions by writing them with a common denominator and dividing the numerators, such as (3/4) ÷ (1/2) = (3/4) ÷ (2/4) = 3/2, and explain the 1/2 of a group in the answer.")
(standards "6.NS.A.1")
(minutes 25)
```

You can divide fractions by giving them the same denominator and then dividing the numerators.

When the denominators are the same, the parts are the same size. Then you only count parts. $(6/8) ÷ (2/8)$ asks: how many groups of 2 eighths fit in 6 eighths? It works like 6 apples in groups of 2 apples.

$$ (6/8) ÷ (2/8) = 6 ÷ 2 = 3 $$

```check
(number
  (ask "Find" (math "(9/10) ÷ (3/10)") ".")
  (answer 3) (from "(9/10) ÷ (3/10)") (true "(9/10) ÷ (3/10) = 9 ÷ 3")
  (wrong-if 0.27 "That is (9/10) x (3/10). With the same denominator, count groups: 9 tenths in groups of 3 tenths.")
  (wrong-if 0.3 "3/10 is the group size, not the number of groups. 9 ÷ 3 groups fit.")
  (hint "9 tenths in groups of 3 tenths."))
```

---

## Different denominators

When the denominators are different, first write both fractions with a common denominator. The product of the denominators always works. The least common multiple of the denominators gives the smallest one.

$$ (3/4) ÷ (1/2) = (3/4) ÷ (2/4) $$

Now count fourths: how many groups of 2 fourths fit in 3 fourths? That is $3 ÷ 2$.

```check
(choice
  (ask "Which division has the same quotient as" (math "(2/3) ÷ (1/4)") "?")
  (right "(8/12) ÷ (3/12)" (true "(2/3) ÷ (1/4) = (8/12) ÷ (3/12)"))
  (wrong "(2/12) ÷ (1/12)" (false "(2/3) ÷ (1/4) = (2/12) ÷ (1/12)")
    "Only the denominators were changed. To keep each fraction the same size, multiply its numerator by the same number: 2/3 = 8/12.")
  (wrong "(2/7) ÷ (1/7)" (false "(2/3) ÷ (1/4) = (2/7) ÷ (1/7)")
    "Adding the denominators does not give a common denominator. 3 and 4 are both factors of 12, so use twelfths.")
  (hint "3 and 4 are both factors of 12."))
```

---

## Half of a group

$3 ÷ 2 = 3/2 = 1 1/2$. So $(3/4) ÷ (1/2) = 1 1/2$. What is the 1/2?

One group of 2/4 fits in 3/4, and 1/4 is left. That 1/4 is half of a group of 2/4. So 1 1/2 groups fit.

```figure
(frac-bar-at 40 30 240 26 4 3 'warm)
(text 290 48 "3/4" 'left 'small)
(m6p2-fit 40 90 240 1 4 3 2)
(text 290 108 "2/4s" 'left 'small)
(caption "1 group of 2/4, and half of another")
```

```check
(choice
  (ask "In" (math "(3/4) ÷ (1/2) = 1 1/2") ", what does the 1/2 stand for?")
  (right "Half of a group of 1/2 is left over")
  (wrong "1/2 of a whole is left over"
    "Only 1/4 of the whole is left over. That 1/4 is half of a group of 1/2, so the answer says 1/2 of a group.")
  (wrong "The divisor, 1/2"
    "The quotient counts groups. 1 1/2 says one full group of 1/2 and half of another group.")
  (hint "The answer counts groups of 1/2."))
```

---

## The rule

With a common denominator n, divide the numerators:

$$ (a/n) ÷ (b/n) = a ÷ b = a/b $$

$(5/6) ÷ (2/3) = (5/6) ÷ (4/6) = 5 ÷ 4 = 5/4$, which is $1 1/4$ groups.

```check
(fraction
  (ask "Find" (math "(5/6) ÷ (1/3)") ". Write 1/3 in sixths first.")
  (answer 5 2) (equivalent) (true "(5/6) ÷ (1/3) = 5/2")
  (wrong-if (5 18) "That is (5/6) x (1/3). With sixths, 1/3 = 2/6, so divide 5 by 2.")
  (wrong-if (5 1) "1/3 is 2/6, not 1/6. Divide 5 sixths by 2 sixths: 5/2.")
  (hint "1/3 = 2/6.")
  (hint "5 ÷ 2 = 5/2."))
```

---

## Worked example

```example
(example
  (problem "Find (2/3) ÷ (3/4).")
  (step "A common denominator of 3 and 4 is 12.")
  (step "2/3 = 8/12 and 3/4 = 9/12.")
  (step "(8/12) ÷ (9/12) = 8 ÷ 9 = 8/9.")
  (step "Less than one group of 3/4 fits in 2/3: 8/9 of a group.")
  (answer "(2/3) ÷ (3/4) = 8/9"))
```

```check
(fraction
  (ask "Now you: find" (math "(1/2) ÷ (2/3)") ". Use sixths.")
  (answer 3 4) (equivalent) (true "(1/2) ÷ (2/3) = 3/4")
  (wrong-if (4 3) "That divides 4 by 3. The dividend is 1/2 = 3/6 and the divisor 2/3 = 4/6, so 3 ÷ 4.")
  (wrong-if (1 3) "That is (1/2) x (2/3). In sixths, divide the numerators: 3 ÷ 4.")
  (hint "1/2 = 3/6 and 2/3 = 4/6."))
```

---

## Practice

```check
(number
  (ask "Find" (math "(3/5) ÷ (3/10)") ".")
  (answer 2) (from "(3/5) ÷ (3/10)") (true "(6/10) ÷ (3/10) = 6 ÷ 3")
  (wrong-if 1 "The numerators are both 3, but fifths and tenths are different sizes. 3/5 = 6/10.")
  (hint "3/5 = 6/10."))
```

```check
(fraction
  (ask "Find" (math "(7/8) ÷ (1/4)") ".")
  (answer 7 2) (equivalent) (true "(7/8) ÷ (1/4) = 7/2")
  (wrong-if (7 32) "That is (7/8) x (1/4). Write 1/4 as 2/8 and divide 7 by 2.")
  (wrong-if (7 1) "1/4 is 2/8, not 1/8. 7 eighths in groups of 2 eighths: 7/2.")
  (hint "1/4 = 2/8."))
```

---

```check
(fraction
  (ask "Find" (math "(1/3) ÷ (1/2)") ".")
  (answer 2 3) (equivalent) (true "(1/3) ÷ (1/2) = 2/3")
  (wrong-if (3 2) "That is (1/2) ÷ (1/3), the other way round. 1/3 = 2/6 is the dividend, 1/2 = 3/6 the divisor: 2 ÷ 3.")
  (hint "1/3 = 2/6 and 1/2 = 3/6."))
```

```check
(choice
  (ask "Lin finds" (math "(7/8) ÷ (1/4) = 3 1/2") ". What is the 1/2?")
  (right "Half of a group of 1/4: 1/8 is left after 3 groups" (true "(7/8) - 3 * (1/4) = 1/8"))
  (wrong "1/2 of a whole is left after 3 groups" (false "(7/8) - 3 * (1/4) = 1/2")
    "3 groups of 1/4 make 6/8, and 7/8 - 6/8 = 1/8 is left. 1/8 is half of a group of 1/4.")
  (wrong "It is a mistake: the answer must be a whole number"
    "A quotient of fractions can be a mixed number. Here 3 groups fit, and half of another group.")
  (hint "How much is left after 3 groups of 1/4?"))
```

With a common denominator, dividing fractions is dividing the numerators; a fraction in the answer is part of a group.
