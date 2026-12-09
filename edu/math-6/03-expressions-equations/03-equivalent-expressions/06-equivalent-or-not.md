# Equivalent or not?

```lesson
(objective "Decide whether two expressions are equivalent, proving it with properties or showing one value that makes them differ, such as 2(x + 3) and 2x + 3.")
(standards "6.EE.A.4" "6.EE.A.3")
(minutes 25)
```

You can decide whether two expressions are equivalent in two ways:
prove it with the properties, or find one value where they differ.

Are $2(x + 3)$ and $2x + 3$ equivalent? Try $x = 1$:

- $2(1 + 3) = 2 * 4 = 8$
- $2 * 1 + 3 = 5$

8 is not 5, so they are not equivalent. One value where they
differ is enough to show that.

```figure
(define x (slider 'x 0 6 1 "x" 1))
(label 160 60 "2(x + 3)" 'big 'bold)
(label 160 90 (string-append "= " (fmt (* 2 (+ x 3)) 0)) 'big)
(label 160 150 "2x + 3" 'big 'bold)
(label 160 180 (string-append "= " (fmt (+ (* 2 x) 3) 0)) 'big)
(caption "They differ for every x: 2(x + 3) is always 3 more")
```

```check
(choice
  (ask "Which value of x shows that 3x and x + 3 are not equivalent?")
  (right "x = 2: 3x = 6 but x + 3 = 5" (true "3 * 2 != 2 + 3"))
  (wrong "x = 1.5: both are 4.5" (true "3 * 1.5 = 1.5 + 3")
    "For x = 1.5 they are equal, so this value does not show a difference. Find a value where they differ.")
  (hint "Find an x where the two values differ."))
```

---

## Equal values do not prove it

$x^2$ and $2x$ are both 4 for $x = 2$. But for $x = 3$, $x^2 = 9$ and
$2x = 6$.

So a value where two expressions agree proves nothing. You cannot try
every number: there is no end to them.

```check
(choice
  (ask "4x + 4 and 4(x + 1) are equal for x = 5. Does that prove they are equivalent?")
  (right "No: one value cannot prove it. The distributive property does.")
  (wrong "Yes: they are equal for x = 5." "Expressions can agree for one value and differ for others, like x squared and 2x. You need a reason for every x.")
  (hint "Could two expressions agree at one value by chance?"))
```

---

## Proving with properties

To prove two expressions are equivalent, rewrite one into the other
with the properties. Each step keeps the value for every x.

$$ 4(x + 1) = 4x + 4 $$

The distributive property turns $4(x + 1)$ into $4x + 4$. So they are
equivalent, for every value of x.

```check
(choice
  (ask "Which property proves that" (math "3a + 5a") "and" (math "8a") "are equivalent?")
  (right "the distributive property: 3a + 5a = (3 + 5)a")
  (wrong "trying a = 1: both are 8" "One value shows they agree there, but it does not prove they agree for every a.")
  (wrong "the commutative property" "Changing the order does not turn two terms into one. Combining like terms uses the distributive property.")
  (hint "How do you add 3 a's and 5 a's?"))
```

---

## Worked example

```example
(example
  (problem "Are $6 + 2y + 1$ and $2y + 7$ equivalent? Are $2(y + 4)$ and $2y + 4$?")
  (step "Rewrite the first: $6 + 2y + 1 = 2y + 6 + 1 = 2y + 7$ (commutative, then add). Equivalent.")
  (step "For the second pair, try $y = 0$: $2(0 + 4) = 8$, and $2 * 0 + 4 = 4$.")
  (step "8 is not 4, so the second pair is not equivalent.")
  (answer "The first pair is equivalent; the second is not."))
```

Now you decide: $5(n - 1)$ and $5n - 5$.

```check
(choice
  (ask "Are 5(n - 1) and 5n - 5 equivalent?")
  (right "Yes, by the distributive property." (true "5 * (4 - 1) = 5 * 4 - 5"))
  (wrong "No, because 5(n - 1) has parentheses." "Parentheses alone do not change the value. Multiply out: 5 · n - 5 · 1 = 5n - 5.")
  (wrong "No: for n = 1 both are 0." "Both being 0 does not show a difference. And the distributive property proves they are equal for every n.")
  (hint "Multiply out 5(n - 1)."))
```

---

## Practice

```check
(choice
  (ask "Which expression is equivalent to" (math "3(2m + 1)") "?")
  (right "6m + 3")
  (wrong "6m + 1" "The 3 multiplies the 1 too. For m = 1: 3(3) = 9, but 6 + 1 = 7.")
  (wrong "5m + 4" "That adds 3 to each number. Multiply: 3 · 2m = 6m and 3 · 1 = 3.")
  (hint "Multiply out."))
```

```check
(number
  (ask "Show that" (math "x + x") "and" (math "x^2") "are not equivalent: evaluate x squared for x = 5.")
  (answer 25) (from "5^2") (true "5 + 5 != 5^2")
  (wrong-if 10 "10 is 5 + 5, the value of x + x. x squared is 5 · 5.")
  (hint "5 · 5."))
```

---

```check
(choice
  (ask "Which pair is equivalent?")
  (right "4(t + 2) and 4t + 8")
  (wrong "4(t + 2) and 4t + 2" "For t = 0: 4(2) = 8, but 4 · 0 + 2 = 2.")
  (wrong "t + 4 and 4t" "For t = 1: 1 + 4 = 5, but 4 · 1 = 4.")
  (hint "Multiply out 4(t + 2)."))
```

```check
(choice
  (ask "Kai says 10 - x and x - 10 are equivalent because they use the same numbers. Is he right?")
  (right "No: for x = 4, 10 - x = 6, but x - 10 is not 6." (true "10 - 4 = 6"))
  (wrong "Yes: subtracting works in any order." "Subtracting has no commutative property. 10 - 4 = 6, but 4 - 10 is not 6.")
  (hint "Try x = 4 in both."))
```

So: one value where two expressions differ shows they are not equivalent, and only the properties prove that they are.
