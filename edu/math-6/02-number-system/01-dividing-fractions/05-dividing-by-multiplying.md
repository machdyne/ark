# Dividing by multiplying

```lesson
(objective "Divide by a fraction by multiplying by its reciprocal, and explain why with \"how many groups\", such as (2/3) ÷ (3/4) = (2/3) x (4/3) = 8/9.")
(standards "6.NS.A.1")
(minutes 30)
```

To divide by a fraction, you can multiply by its reciprocal. This step and the next show why.

Start with a unit fraction. How many 1/4s fit in 2/3? Each whole holds 4 fourths, so 2/3 of a whole holds 2/3 of 4 fourths:

$$ (2/3) ÷ (1/4) = (2/3) * 4 = 8/3 $$

So 8/3 fourths fit in 2/3. Dividing by 1/4 is multiplying by 4.

```check
(fraction
  (ask "How many 1/2s fit in 3/5? Find" (math "(3/5) ÷ (1/2)") "by multiplying by 2.")
  (answer 6 5) (equivalent) (true "(3/5) ÷ (1/2) = (3/5) * 2")
  (wrong-if (3 10) "That is (3/5) x (1/2), half of 3/5. Each whole holds 2 halves, so multiply by 2.")
  (hint "Dividing by 1/2 is multiplying by 2."))
```

---

## Groups of 3/4

Now: how many 3/4s fit in 2/3? A group of 3/4 is 3 fourths.

- 2/3 holds 8/3 fourths (the step before).
- Put the fourths in groups of 3: $(8/3) ÷ 3 = 8/9$.

So you multiply by 4, then divide by 3. That is the same as multiplying by 4/3:

$$ (2/3) ÷ (3/4) = (2/3) * (4/3) = 8/9 $$

Lesson 2 found 8/9 with twelfths. It is the same answer.

```check
(choice
  (ask "Dividing by 2/5 is the same as")
  (right "multiplying by 5, then dividing by 2: multiplying by 5/2" (true "(1/3) ÷ (2/5) = (1/3) * (5/2)"))
  (wrong "multiplying by 2, then dividing by 5: multiplying by 2/5" (false "(1/3) ÷ (2/5) = (1/3) * (2/5)")
    "Multiplying by 2/5 makes a part of the number. Dividing by 2/5 counts groups: 5 fifths in each whole, then groups of 2 fifths.")
  (wrong "dividing by 5, then dividing by 2"
    "Count fifths first: each whole holds 5 of them, so multiply by 5. Then put them in groups of 2.")
  (hint "How many fifths are in each whole? How many fifths in a group?"))
```

---

## The rule

To divide by a fraction, multiply by its reciprocal:

$$ (a/b) ÷ (c/d) = (a/b) * (d/c) $$

Only the divisor changes. The dividend stays as it is.

```check
(fraction
  (ask "Find" (math "(3/4) ÷ (2/5)") "by multiplying by the reciprocal of 2/5.")
  (answer 15 8) (equivalent) (true "(3/4) ÷ (2/5) = 15/8")
  (wrong-if (8 15) "That used the reciprocal of 3/4. Keep 3/4, and multiply by the reciprocal of the divisor: 5/2.")
  (wrong-if (6 20) "That is (3/4) x (2/5). Multiply by the reciprocal, 5/2, instead.")
  (hint "The reciprocal of 2/5 is 5/2.")
  (hint "(3/4) x (5/2) = ?"))
```

---

## Check by multiplying

A quotient times the divisor is the dividend:

$$ (15/8) * (2/5) = 30/40 = 3/4 $$

```check
(choice
  (ask "Ben writes" (math "(3/4) ÷ (2/5) = (4/3) * (2/5) = 8/15") ". What went wrong?")
  (right "He used the reciprocal of the dividend, not the divisor")
  (wrong "Nothing: 8/15 is right" (false "(3/4) ÷ (2/5) = 8/15")
    "Check: (8/15) x (2/5) = 16/75, not 3/4. Keep 3/4, and multiply by 5/2.")
  (wrong "He should have used both reciprocals"
    "(4/3) x (5/2) = 20/6, and that is not right either. Only the divisor 2/5 becomes its reciprocal.")
  (hint "Which number do you divide by?"))
```

---

## Worked example

```example
(example
  (problem "Find (5/6) ÷ (5/12).")
  (step "The reciprocal of the divisor 5/12 is 12/5.")
  (step "(5/6) x (12/5) = 60/30 = 2.")
  (step "Check: 2 x (5/12) = 10/12 = 5/6.")
  (answer "(5/6) ÷ (5/12) = 2"))
```

```check
(fraction
  (ask "Now you: find" (math "(4/9) ÷ (2/3)") ". Write it in simplest form.")
  (answer 2 3) (equivalent) (simplest) (true "(4/9) ÷ (2/3) = 2/3")
  (wrong-if (12 18) "12/18 is right but not in simplest form. 12 and 18 have the greatest common factor 6.")
  (wrong-if (8 27) "That is (4/9) x (2/3). Multiply by the reciprocal of 2/3, which is 3/2.")
  (hint "(4/9) x (3/2) = 12/18."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "(1/2) ÷ (3/8)") ".")
  (answer 4 3) (equivalent) (true "(1/2) ÷ (3/8) = 4/3")
  (wrong-if (3 16) "That is (1/2) x (3/8). Multiply by 8/3 instead.")
  (hint "(1/2) x (8/3) = ?"))
```

```check
(fraction
  (ask "Find" (math "(7/10) ÷ (1/5)") ".")
  (answer 7 2) (equivalent) (true "(7/10) ÷ (1/5) = 7/2")
  (wrong-if (7 50) "That is (7/10) x (1/5). Dividing by 1/5 is multiplying by 5.")
  (hint "The reciprocal of 1/5 is 5."))
```

---

```check
(fraction
  (ask "Find" (math "(5/8) ÷ (5/6)") ". Write it in simplest form.")
  (answer 3 4) (equivalent) (simplest) (true "(5/8) ÷ (5/6) = 3/4")
  (wrong-if (30 40) "30/40 is right, but simplify it: divide both by 10.")
  (wrong-if (4 3) "That divides 5/6 by 5/8, the other way round. Keep 5/8 and multiply by 6/5.")
  (hint "(5/8) x (6/5) = 30/40."))
```

```check
(choice
  (ask "Without working it out, which quotient is less than 2/3?")
  (right "(2/3) ÷ (4/3)" (true "(2/3) ÷ (4/3) < 2/3"))
  (wrong "(2/3) ÷ (1/6)" (false "(2/3) ÷ (1/6) < 2/3")
    "1/6 is less than 1, so many sixths fit in 2/3: the quotient is 4. Dividing by a number greater than 1 gives less.")
  (wrong "(2/3) ÷ (3/4)" (false "(2/3) ÷ (3/4) < 2/3")
    "3/4 is less than 1, so the quotient is more than 2/3. It is 8/9.")
  (hint "Which divisor is greater than 1?"))
```

To divide by a fraction, multiply by the reciprocal of the divisor; check by multiplying the quotient by the divisor.
