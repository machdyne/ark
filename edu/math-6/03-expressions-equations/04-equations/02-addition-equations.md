# Solving x + p = q

```lesson
(objective "Solve equations of the form x + p = q with a balance or a tape diagram and by subtracting p from both sides, such as x + 7 = 15, and check the solution.")
(standards "6.EE.B.7")
(minutes 25)
```

You can solve an equation such as $x + 7 = 15$ by taking the same
amount away from both sides.

Picture a balance. On the left is a block of unknown weight x and 7
unit weights. On the right are 15 unit weights. The balance is level,
so both sides weigh the same.

Take 7 units off each side with the slider. The balance stays level.

```figure
(define k (slider 'k 0 7 0 "Units taken off each side" 1))
(m6p3-balance 1 (- 7 k) 0 (- 15 k) 8)
(label 70 40 (if (= k 7) "x" (string-append "x + " (fmt (- 7 k) 0))) 'body 'bold)
(label 250 40 (fmt (- 15 k) 0) 'body 'bold)
(caption "Level means both sides weigh the same")
```

```check
(number
  (ask "When 7 units are off each side, x is alone on the left. What is x?")
  (answer 8) (from "15 - 7")
  (wrong-if 22 "22 is 15 + 7. Taking 7 away from both sides leaves 15 - 7 on the right.")
  (wrong-if 15 "15 is the right side before you take 7 away.")
  (hint "15 - 7 = ?"))
```

---

## Subtract p from both sides

The balance shows the rule. To solve $x + p = q$, subtract p from both
sides. The equation stays true, and x is left alone.

$$ x + 7 - 7 = 15 - 7 $$

$$ x = 8 $$

Subtracting undoes adding: they are inverse operations.

```check
(number
  (ask "Solve" (math "y + 12 = 30") ".")
  (answer 18) (from "30 - 12")
  (wrong-if 42 "42 is 30 + 12. To undo + 12, subtract 12 from both sides.")
  (hint "Subtract 12 from both sides.")
  (hint "30 - 12 = ?"))
```

---

## Check the solution

Always put the solution back into the equation. For $x = 8$:
$8 + 7 = 15$. True, so 8 is the solution.

A tape diagram shows the same thing: the whole is 15, one part is 7,
so the other part is $15 - 7$.

```figure
(frame 20 90 149 40 'ink 1.5)
(frame 169 90 131 40 'ink 1.5)
(label 95 115 "x" 'body 'bold)
(label 235 115 "7" 'body 'bold)
(path '(20 84 20 76 300 76 300 84) 'ink 1)
(label 160 68 "15" 'body 'bold)
(caption "x + 7 = 15, so x = 15 - 7 = 8")
```

```check
(choice
  (ask "Lin solves n + 5 = 11 and gets n = 16. What does checking show?")
  (right "16 + 5 = 21, not 11, so 16 is wrong. n = 6." (true "16 + 5 = 21") (true "6 + 5 = 11"))
  (wrong "16 is right, because 11 + 5 = 16." "That adds 5 instead of taking it away. Put 16 back: 16 + 5 = 21, not 11.")
  (hint "Put 16 in place of n."))
```

---

## Worked example

```example
(example
  (problem "Solve $25 = m + 9$ and check.")
  (step "The equation can have its sides either way round: m + 9 = 25.")
  (step "Subtract 9 from both sides: $m = 25 - 9 = 16$.")
  (step "Check: $16 + 9 = 25$. True.")
  (answer "$m = 16$"))
```

Now you finish one: $47 + w = 60$. Subtract 47 from both sides.

```check
(number
  (ask "What is w?")
  (answer 13) (from "60 - 47")
  (wrong-if 107 "107 is 60 + 47. Subtract 47 from both sides.")
  (wrong-if 27 "27 takes the 0 from the 7 in the ones place. Regroup: 60 - 47 = 13. Check: 47 + 13 = 60.")
  (hint "60 - 47 = ?"))
```

---

## Practice

```check
(number
  (ask "Solve" (math "x + 7 = 15") ".")
  (answer 8) (from "15 - 7")
  (wrong-if 22 "22 is 15 + 7. Undo adding 7 by subtracting 7.")
  (hint "15 - 7."))
```

```check
(number
  (ask "Solve" (math "100 = k + 64") ".")
  (answer 36) (from "100 - 64")
  (wrong-if 164 "164 is 100 + 64. Subtract 64 from both sides.")
  (hint "100 - 64 = ?"))
```

---

```check
(choice
  (ask "Which first step solves" (math "a + 19 = 40") "?")
  (right "Subtract 19 from both sides.")
  (wrong "Add 19 to both sides." "That gives a + 38 = 59. Adding is undone by subtracting.")
  (wrong "Subtract 19 from the left side only." "Then the sides are no longer equal. Do the same to both sides.")
  (hint "Keep the balance level."))
```

```check
(number
  (ask "Solve" (math "t + 250 = 1000") ".")
  (answer 750) (from "1000 - 250")
  (wrong-if 1250 "1250 is 1000 + 250. Subtract 250 from both sides.")
  (hint "1000 - 250."))
```

So: to solve $x + p = q$, subtract p from both sides, so $x = q - p$, then check by putting the solution back.
