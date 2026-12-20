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

# Lecture

## Back to the balance

Last time, you found solutions by testing values from a set. That
works, but it can be slow.

Now you learn a faster way. Look at the balance. On the left is a
block that weighs x, and 7 unit weights. On the right are 15 unit
weights.

The balance is level, so both sides weigh the same: x plus 7
equals 15.

```figure
(still (m6p3-balance 1 7 0 15 8))
(if (>= (said) 1)
  (begin
    (label 70 40 "x + 7" 'body 'bold)
    (label 250 40 "15" 'body 'bold)))
(if (>= (said) 2) (math 160 85 "x + 7 = 15"))
```

---

## The same from both sides

Now take 1 unit weight off each side. Then another, and another.

The balance stays level the whole time. Both sides lose the same
weight.

After 7 come off each side, the block is alone on the left. On the
right, 8 units are left. So x is 8.

```figure
(define k (if (>= (said) 2) 7 (min 7 (floor (seconds)))))
(m6p3-balance 1 (- 7 k) 0 (- 15 k) 8)
(label 70 40 (if (= k 7) "x" (string-append "x + " (fmt (- 7 k) 0))) 'body 'bold)
(label 250 40 (fmt (- 15 k) 0) 'body 'bold)
(text 160 40 (string-append "off each side: " (fmt k 0)) 'centre 'small)
(if (>= (said) 2) (text 160 78 "x = 8" 'centre 'big 'bold))
```

---

## Both sides, always

What if you take the 7 off the left side only?

Then the left side is lighter, and the balance tips. The sides are no
longer equal.

So the rule is: whatever you do to one side, do to the other.

```figure
(if (>= (said) 1)
  (begin
    (m6p3-balance 1 0 0 15 8)
    (text 160 40 "left side only: it tips" 'centre 'small))
  (m6p3-balance 1 7 0 15 8))
(if (>= (said) 2) (text 160 75 "do the same to both sides" 'centre 'body 'bold))
```

---

## In symbols

Here is the same thing without the balance. Start with x plus 7
equals 15.

Subtract 7 from both sides. On the left, plus 7 and minus 7 cancel. On
the right, 15 minus 7 is 8.

So x equals 8. Subtracting undoes adding, because they are inverse
operations.

For any equation x plus p equals q, subtract p from both sides. Then x
is q minus p.

```figure
(still (math 160 45 "x + 7 = 15"))
(if (>= (said) 1) (math 160 90 "x + 7 - 7 = 15 - 7"))
(if (>= (said) 2) (math 160 135 "x = 8" 24))
(if (>= (said) 3) (text 160 190 "x + p = q:  x = q - p" 'centre 'body 'bold))
```

---

## A tape diagram

A tape diagram shows the same idea. The whole tape is 15. One part is
7, and the other part is x.

To find the missing part, take the known part away from the whole. 15
minus 7 is 8.

```figure
(still
  (frame 20 90 149 40 'ink 1.5)
  (frame 169 90 131 40 'ink 1.5)
  (label 95 115 "x" 'body 'bold)
  (label 235 115 "7" 'body 'bold)
  (path '(20 84 20 76 300 76 300 84) 'ink 1)
  (label 160 68 "15" 'body 'bold))
(if (>= (said) 1) (text 160 180 "x = 15 - 7 = 8" 'centre 'body 'bold))
```

---

## Check it

Always check a solution by putting it back into the equation. 8 plus 7
is 15. True, so 8 is the solution.

Checking catches slips. Tova solves n plus 5 equals 11, and gets 16.
Tova added 5 instead of taking it away.

Put 16 back: 16 plus 5 is 21, not 11. So 16 is wrong. The solution is
11 minus 5, which is 6.

```figure
(still
  (math 160 45 "8 + 7 = 15")
  (text 160 75 "true" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 115 "n + 5 = 11:  n = 16 ?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 150 "16 + 5 = 21, not 11" 'centre 'body)
    (text 160 185 "n = 11 - 5 = 6" 'centre 'body 'bold)))
```

---

## Either way round

An equation can have its sides either way round. 25 equals m plus 9
says the same as m plus 9 equals 25.

Subtract 9 from both sides. m equals 25 minus 9, which is 16.

Check: 16 plus 9 is 25. True.

```figure
(still
  (math 160 50 "25 = m + 9")
  (math 160 85 "m + 9 = 25"))
(if (>= (said) 1) (math 160 135 "m = 25 - 9 = 16"))
(if (>= (said) 2) (text 160 185 "16 + 9 = 25   true" 'centre 'body 'bold))
```

---

## An example, slowly

Solve 47 plus w equals 60.

The 47 is added to w. So subtract 47 from both sides: w equals 60
minus 47.

Regroup with care. 60 minus 40 is 20. Then 20 minus 7 is 13. So w
is 13.

Check: 47 plus 13 is 60. True. If you got 107, you added instead of
subtracting.

```figure
(still
  (frame 30 90 204 36 'ink 1.5)
  (frame 234 90 56 36 'ink 1.5)
  (label 132 113 "47" 'body 'bold)
  (label 262 113 "w" 'body 'bold)
  (path '(30 84 30 76 290 76 290 84) 'ink 1)
  (label 160 68 "60" 'body 'bold))
(if (>= (said) 1) (math 160 158 "w = 60 - 47"))
(if (>= (said) 2) (text 160 190 "60 - 40 = 20,  20 - 7 = 13" 'centre 'small))
(if (>= (said) 3) (text 160 212 "check: 47 + 13 = 60" 'centre 'small 'bold))
```

---

## At the shop

Equations like this come up all the time. Say a book and a 4-dollar
bookmark cost 19 dollars together.

Let b be the price of the book, in dollars. Then b plus 4 equals 19.

Subtract 4 from both sides: b equals 15. Check: 15 plus 4 is 19. So
the book costs 15 dollars.

```figure
(still
  (frame 30 90 205 36 'ink 1.5)
  (frame 235 90 55 36 'ink 1.5)
  (label 262 113 "4" 'body 'bold)
  (path '(30 84 30 76 290 76 290 84) 'ink 1)
  (label 160 68 "19 dollars" 'body 'bold))
(label 132 113 (if (>= (said) 1) "b" "book") 'body 'bold)
(if (>= (said) 1) (math 160 160 "b + 4 = 19"))
(if (>= (said) 2) (math 160 195 "b = 19 - 4 = 15"))
```

---

## In short

To solve x plus p equals q, subtract p from both sides. That keeps the
equation true, like a level balance.

Then x equals q minus p.

And always check: put your solution back, and see that the equation is
true.

```figure
(still (math 160 55 "x + p = q"))
(text 160 95 "subtract p from both sides" 'centre 'body)
(if (>= (said) 1) (math 160 140 "x = q - p" 24))
(if (>= (said) 2) (text 160 195 "check: put it back" 'centre 'body 'bold))
```
