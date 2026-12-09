# Solving px = q

```lesson
(objective "Solve equations of the form px = q by dividing both sides by p, such as 4x = 28, and check the solution.")
(standards "6.EE.B.7")
(minutes 25)
```

You can solve an equation such as $4x = 28$ by dividing both sides by
the same number.

$4x = 28$ says that 4 equal parts, each x, make 28. A tape diagram
shows it: one bar of 28, cut into 4 equal parts.

```figure
(m6p3-tape 20 80 280 44 4 "x" "28")
(label 160 170 "each part: 28 ÷ 4 = 7" 'body 'bold)
(caption "4 equal parts make 28")
```

```check
(number
  (ask "4 equal parts make 28. How much is each part, x?")
  (answer 7) (from "28 ÷ 4")
  (wrong-if 24 "24 is 28 - 4. The 4 multiplies x, so divide by 4.")
  (wrong-if 112 "112 is 28 · 4. Each part is a quarter of 28: 28 ÷ 4.")
  (hint "28 ÷ 4 = ?"))
```

---

## Divide both sides by p

To solve $px = q$, divide both sides by p. Dividing undoes multiplying,
so x is left alone.

$$ 4x ÷ 4 = 28 ÷ 4 $$

$$ x = 7 $$

p must not be 0: you cannot divide by 0.

```check
(number
  (ask "Solve" (math "6y = 54") ".")
  (answer 9) (from "54 ÷ 6")
  (wrong-if 48 "48 is 54 - 6. 6y is 6 times y: divide both sides by 6.")
  (wrong-if 324 "324 is 54 · 6. To undo multiplying by 6, divide by 6.")
  (hint "Divide both sides by 6.")
  (hint "54 ÷ 6 = ?"))
```

---

## Check the solution

Put the solution back: for $x = 7$, $4 * 7 = 28$. True.

Checking catches the mistake of subtracting: $4x = 28$ does not give
$x = 24$, because $4 * 24 = 96$.

```check
(choice
  (ask "Which value is a solution of" (math "5n = 35") "?")
  (right "7, because 5 · 7 = 35" (true "5 * 7 = 35"))
  (wrong "30, because 35 - 5 = 30" (false "5 * 30 = 35") "5n is 5 times n. Check: 5 · 30 = 150, not 35.")
  (wrong "175, because 35 · 5 = 175" (false "5 * 175 = 35") "That multiplies again. Check: 5 · 175 is far more than 35.")
  (hint "Check each by multiplying by 5."))
```

---

## Worked example

```example
(example
  (problem "Solve $72 = 8m$ and check.")
  (step "Read it either way round: $8m = 72$.")
  (step "Divide both sides by 8: $m = 72 ÷ 8 = 9$.")
  (step "Check: $8 * 9 = 72$. True.")
  (answer "$m = 9$"))
```

Now you finish one: $12k = 300$. Divide both sides by 12.

```check
(number
  (ask "What is k?")
  (answer 25) (from "300 ÷ 12")
  (wrong-if 288 "288 is 300 - 12. Divide both sides by 12.")
  (hint "12 · 25 = 300?"))
```

---

## Practice

```check
(number
  (ask "Solve" (math "4x = 28") ".")
  (answer 7) (from "28 ÷ 4")
  (wrong-if 24 "24 is 28 - 4. Divide by 4, the coefficient.")
  (hint "28 ÷ 4."))
```

```check
(number
  (ask "Solve" (math "9w = 0") ".")
  (answer 0) (from "0 ÷ 9")
  (wrong-if 9 "9 · 9 = 81, not 0. 0 ÷ 9 = 0.")
  (hint "What times 9 gives 0?"))
```

---

```check
(choice
  (ask "Which step solves" (math "15a = 45") "?")
  (right "Divide both sides by 15.")
  (wrong "Subtract 15 from both sides." "15a is 15 times a. Subtracting undoes adding; dividing undoes multiplying.")
  (wrong "Divide only the left side by 15." "Do the same to both sides, or they are no longer equal.")
  (hint "What operation is between 15 and a?"))
```

```check
(number
  (ask "Solve" (math "10d = 650") ".")
  (answer 65) (from "650 ÷ 10")
  (wrong-if 6500 "6500 is 650 · 10. Divide by 10.")
  (wrong-if 640 "640 is 650 - 10. 10d is 10 times d: divide.")
  (hint "650 ÷ 10."))
```

So: to solve $px = q$, divide both sides by p, so $x = q ÷ p$, then check by multiplying.
