# Dividing mixed numbers

```lesson
(objective "Divide mixed numbers and whole numbers by fractions by first writing each mixed number as a fraction greater than 1, such as 2 1/2 ÷ (3/4) = 10/3 = 3 1/3.")
(standards "6.NS.A.1")
(minutes 25)
```

To divide with whole numbers and mixed numbers, first write each one as a fraction. Then multiply by the reciprocal of the divisor.

A whole number is a fraction with denominator 1. How many 2/5s fit in 3?

$$ 3 ÷ (2/5) = (3/1) * (5/2) = 15/2 = 7 1/2 $$

3 wholes hold 15 fifths. In groups of 2 fifths, that is 7 groups and half a group.

```check
(number
  (ask "Find" (math "4 ÷ (2/3)") ".")
  (answer 6) (from "4 ÷ (2/3)")
  (wrong-if 2.6666666667 "That is 4 x (2/3). Multiply by the reciprocal, 3/2: (4/1) x (3/2).")
  (wrong-if 2 "That divides 4 by the numerator 2 only. 4 wholes hold 12 thirds; groups of 2 thirds: 6.")
  (hint "(4/1) x (3/2) = ?"))
```

---

## A mixed number divided

$2 1/2 ÷ (3/4)$: write $2 1/2$ as a fraction first, $2 1/2 = 5/2$.

$$ (5/2) * (4/3) = 20/6 = 10/3 = 3 1/3 $$

The bars show it: 2 1/2 is 10 fourths. Groups of 3 fourths: 3 groups and 1/3 of a group.

```figure
(m6p2-fit 25 60 270 3 4 10 3)
(text 25 45 "3 wholes in fourths: 10 fourths shaded" 'left 'small)
(caption "3 groups of 3/4 and 1/3 of another")
```

```check
(number
  (ask "Find" (math "1 1/2 ÷ (1/4)") ".")
  (answer 6) (from "(3/2) ÷ (1/4)")
  (wrong-if 0.375 "That is (3/2) x (1/4). Dividing by 1/4 is multiplying by 4.")
  (wrong-if 4.5 "That divides only the 1 by 1/4 and adds 1/2. Write 1 1/2 = 3/2 first: (3/2) x 4.")
  (hint "1 1/2 = 3/2.")
  (hint "(3/2) x 4 = ?"))
```

---

## A mixed number divisor

Do not divide by the whole part and the fraction part one at a time: that gives a wrong answer. Write the divisor as a fraction first, $1 1/2 = 3/2$:

$$ 3 ÷ (3/2) = 3 * (2/3) = 2 $$

So $3 ÷ 1 1/2 = 2$: two groups of 1 1/2 make 3.

```check
(choice
  (ask "Ana finds" (math "3 ÷ 1 1/2") "as" (math "3 ÷ 1 = 3") "plus" (math "3 ÷ (1/2) = 6") ", so 9. What do you say?")
  (right "That is not right: 3 ÷ (3/2) = 2" (true "3 ÷ (3/2) = 2"))
  (wrong "She is right: 9" (false "3 ÷ (3/2) = 9")
    "Check: 9 x 1 1/2 = 13 1/2, not 3. Write 1 1/2 as 3/2, then 3 x (2/3) = 2.")
  (wrong "It is 4 1/2" (false "3 ÷ (3/2) = 9/2")
    "That is 3 x 1 1/2. Dividing by 3/2 is multiplying by its reciprocal, 2/3.")
  (hint "How many groups of 1 1/2 make 3?"))
```

---

## Two mixed numbers

$3 3/4 ÷ 1 1/4$: write both as fractions.

$$ (15/4) ÷ (5/4) = (15/4) * (4/5) = 60/20 = 3 $$

With like denominators, you can also divide the numerators: $15 ÷ 5 = 3$.

```check
(fraction
  (ask "Find" (math "2 1/4 ÷ 1 1/2") ".")
  (answer 3 2) (equivalent) (true "(9/4) ÷ (3/2) = 3/2")
  (wrong-if (27 8) "That is (9/4) x (3/2). Multiply by the reciprocal of 3/2, which is 2/3.")
  (wrong-if (2 1) "That divides the wholes, 2 ÷ 1, and leaves the parts. Write 9/4 and 3/2 first.")
  (hint "2 1/4 = 9/4 and 1 1/2 = 3/2.")
  (hint "(9/4) x (2/3) = 18/12."))
```

---

## Worked example

```example
(example
  (problem "Find 4 1/2 ÷ (3/8).")
  (step "Write 4 1/2 as a fraction: 9/2.")
  (step "Multiply by the reciprocal of 3/8: (9/2) x (8/3) = 72/6.")
  (step "72/6 = 12.")
  (step "Check: 12 x (3/8) = 36/8 = 4 1/2.")
  (answer "4 1/2 ÷ (3/8) = 12"))
```

```check
(number
  (ask "Now you: find" (math "5 ÷ 1 1/4") ".")
  (answer 4) (from "5 ÷ (5/4)")
  (wrong-if 6.25 "That is 5 x 1 1/4. Write 1 1/4 = 5/4 and multiply by 4/5.")
  (hint "1 1/4 = 5/4.")
  (hint "5 x (4/5) = ?"))
```

---

## Practice

```check
(number
  (ask "Find" (math "3 1/3 ÷ (5/6)") ".")
  (answer 4) (from "(10/3) ÷ (5/6)")
  (wrong-if 2.7777777778 "That is (10/3) x (5/6). Multiply by the reciprocal, 6/5.")
  (hint "3 1/3 = 10/3."))
```

```check
(fraction
  (ask "Find" (math "6 ÷ (4/5)") ". You may write a mixed number.")
  (answer 15 2) (equivalent) (true "6 ÷ (4/5) = 15/2")
  (wrong-if (24 5) "That is 6 x (4/5). Multiply by 5/4 instead.")
  (hint "(6/1) x (5/4) = 30/4."))
```

---

```check
(fraction
  (ask "Find" (math "1 3/5 ÷ 2") ".")
  (answer 4 5) (equivalent) (true "(8/5) ÷ 2 = 4/5")
  (wrong-if (16 5) "That is 1 3/5 x 2. The reciprocal of 2 is 1/2: (8/5) x (1/2).")
  (hint "1 3/5 = 8/5, and the reciprocal of 2 is 1/2."))
```

```check
(number
  (ask "Find" (math "2 2/3 ÷ 1 1/3") ".")
  (answer 2) (from "(8/3) ÷ (4/3)")
  (wrong-if 3.5555555556 "That is (8/3) x (4/3). Multiply by the reciprocal, 3/4.")
  (hint "8/3 ÷ 4/3: thirds, so 8 ÷ 4."))
```

Write mixed numbers and whole numbers as fractions, then divide by multiplying by the reciprocal.
