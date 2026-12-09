# Equations with fractions and decimals

```lesson
(objective "Solve x + p = q and px = q with fractions and decimals, such as x + 2.35 = 7.1 and (2/3)x = 4, so x = 4 ÷ (2/3) = 6.")
(standards "6.EE.B.7")
(minutes 25)
```

You can solve equations with fractions and decimals by the same two
rules: subtract to undo adding, and divide to undo multiplying.

Solve $x + 2.35 = 7.1$. Subtract 2.35 from both sides:

$$ x = 7.1 - 2.35 = 4.75 $$

Line up the decimal points, and write 7.1 as 7.10.

Check: $4.75 + 2.35 = 7.1$. True.

```check
(text
  (ask "Solve" (math "y + 1.6 = 4.25") ".")
  (accept "2.65") (accept "2.650")
  (true "4.25 - 1.6 = 2.65")
  (wrong-if "5.85" "5.85 is 4.25 + 1.6. Subtract 1.6 from both sides.")
  (wrong-if "4.09" "Line up the decimal points: 4.25 - 1.60, not 4.25 - 0.16.")
  (hint "4.25 - 1.60 = ?"))
```

---

## Fractions added

Solve $x + 1/4 = 3/4$. Subtract $1/4$ from both sides:

$$ x = 3/4 - 1/4 = 2/4 = 1/2 $$

```check
(fraction
  (ask "Solve" (math "n + 2/3 = 5/6") ".")
  (answer 1 6) (equivalent) (true "5/6 - 2/3 = 1/6")
  (wrong-if (3 3) "That subtracts tops and bottoms. Write 2/3 as 4/6: 5/6 - 4/6.")  (hint "2/3 = 4/6."))
```

---

## A fraction coefficient

Solve $(2/3)x = 4$. Divide both sides by $2/3$:

$$ x = 4 ÷ (2/3) = 4 * (3/2) = 6 $$

Dividing by $2/3$ is multiplying by its reciprocal, $3/2$ (part 2).

Check: $(2/3) * 6 = 12/3 = 4$. True.

```figure
(frac-bar-at 30 80 260 40 3 2 'cool)
(path '(30 74 30 64 290 64 290 74) 'ink 1)
(label 160 56 "x = 6" 'body 'bold)
(label 73 140 "2" 'body)
(label 160 140 "2" 'body)
(label 247 140 "2" 'body)
(path '(30 150 30 158 203 158 203 150) 'ink 1)
(label 117 178 "2/3 of x = 4" 'body 'bold)
(caption "If 2 thirds are 4, each third is 2, and x is 6")
```

```check
(number
  (ask "Solve" (math "(3/4)n = 9") ".")
  (answer 12) (from "9 ÷ (3/4)")
  (wrong-if 6.75 "6.75 is (3/4) · 9. Divide by 3/4: multiply by 4/3.")
  (wrong-if 8.25 "8.25 is 9 - 3/4. (3/4)n is 3/4 times n: divide.")
  (hint "9 ÷ (3/4) = 9 · (4/3).")
  (hint "Each fourth of n is 9 ÷ 3 = 3."))
```

---

## A decimal coefficient

Solve $0.5y = 3.5$. Divide both sides by 0.5:

$$ y = 3.5 ÷ 0.5 = 35 ÷ 5 = 7 $$

Check: $0.5 * 7 = 3.5$. True.

```check
(number
  (ask "Solve" (math "1.2m = 6") ".")
  (answer 5) (from "6 ÷ 1.2")
  (wrong-if 7.2 "7.2 is 6 · 1.2. Divide by 1.2: 60 ÷ 12.")
  (wrong-if 4.8 "4.8 is 6 - 1.2. 1.2m is 1.2 times m: divide.")
  (hint "6 ÷ 1.2 = 60 ÷ 12."))
```

---

## Worked example

```example
(example
  (problem "Solve $x + 1 2/3 = 5$.")
  (step "Subtract $1 2/3$ from both sides: $x = 5 - 1 2/3$.")
  (step "$5 = 4 3/3$, so $4 3/3 - 1 2/3 = 3 1/3$.")
  (step "Check: $3 1/3 + 1 2/3 = 5$. True.")
  (answer "$x = 3 1/3$"))
```

Now you finish one: $(1/2)w = 3/8$. Divide both sides by $1/2$, which
is multiplying by 2.

```check
(fraction
  (ask "What is w?")
  (answer 3 4) (equivalent) (true "(3/8) ÷ (1/2) = 3/4")
  (wrong-if (3 16) "3/16 is (3/8) · (1/2). To undo multiplying by 1/2, multiply by 2.")
  (hint "(3/8) · 2 = 6/8."))
```

---

## Practice

```check
(text
  (ask "Solve" (math "x + 2.35 = 7.1") ".")
  (accept "4.75") (accept "4.750")
  (true "7.1 - 2.35 = 4.75")
  (wrong-if "9.45" "9.45 is 7.1 + 2.35. Subtract 2.35 from both sides.")
  (wrong-if "5.25" "That subtracts the whole numbers and the decimal parts apart. Write 7.1 as 7.10 and regroup: 7.10 - 2.35 = 4.75.")
  (hint "7.10 - 2.35."))
```

```check
(number
  (ask "Solve" (math "(2/3)x = 4") ".")
  (answer 6) (from "4 ÷ (2/3)")
  (hint "4 ÷ (2/3) = 4 · (3/2)."))
```

---

```check
(text
  (ask "Solve" (math "0.25k = 1.5") ".")
  (accept "6") (accept "6.0")
  (true "1.5 ÷ 0.25 = 6")
  (wrong-if "0.375" "0.375 is 0.25 · 1.5. Divide by 0.25: 150 ÷ 25.")
  (wrong-if ".375" "0.375 is 0.25 · 1.5. Divide by 0.25: 150 ÷ 25.")
  (hint "1.5 ÷ 0.25 = 150 ÷ 25."))
```

So: with fractions and decimals, solve the same way: subtract to undo adding, divide to undo multiplying, and check.
