# Equivalent expressions

```lesson
(objective "Explain that two expressions are equivalent when they have the same value for every value of the variable, such as y + y + y and 3y.")
(standards "6.EE.A.4")
(minutes 20)
(keywords "equivalent expressions")
```

You can tell when two expressions always name the same number, even
though they look different.

$y + y + y$ adds three y's. $3y$ is 3 times y. Three y's added is the
same as 3 times y, whatever number y is.

```figure
(define y (slider 'y 1 6 4 "y" 1))
(m6p3-table 30 40 80 46
  (list (list "y" "1" "2" "5" (fmt y 0))
        (list "y + y + y" "3" "6" "15" (fmt (* 3 y) 0))
        (list "3y" "3" "6" "15" (fmt (* 3 y) 0))))
(m6p3-tape 40 150 240 30 3 "y" "y + y + y = 3y")
(caption "The two rows match for every y")
```

```check
(number
  (ask "Evaluate both y + y + y and 3y for y = 7. What value do they both have?")
  (answer 21) (from "7 + 7 + 7") (true "7 + 7 + 7 = 3 * 7")
  (wrong-if 10 "10 is 3 + 7. 3y is 3 times y: 3 · 7.")
  (hint "7 + 7 + 7 = ?"))
```

---

## Same value for every value

**Equivalent expressions** are expressions that have the same value
for every value of the variable. $y + y + y$ and $3y$ are equivalent.

It is not enough that they match for one value. They must match for
every number you could put in place of the variable.

```check
(choice
  (ask "Which expression is equivalent to" (math "n + n + n + n") "?")
  (right "4n")
  (wrong "n + 4" "n + 4 adds 4 once. n + n + n + n adds four n's: 4 times n.")
  (wrong "n^4" "n to the 4th power multiplies four n's. Here four n's are added.")
  (hint "Four n's added is how many times n?"))
```

---

## Equal once is not enough

$2x$ and $x + 2$ have the same value when $x = 2$: both are 4.

But for $x = 5$, $2x = 10$ and $x + 2 = 7$. So they are not
equivalent.

```check
(choice
  (ask "Are 2x and x + 2 equivalent expressions?")
  (right "No: they differ for x = 5, so they are not equal for every x." (true "2 * 5 != 5 + 2"))
  (wrong "Yes: for x = 2 both are 4." "They match for x = 2, but not for x = 5. Equivalent expressions match for every value.")
  (wrong "Yes: both have a 2 and an x." "Using the same numbers and letters does not make them equal. 2x doubles x; x + 2 adds 2.")
  (hint "Try x = 5 in both."))
```

---

## Worked example

```example
(example
  (problem "Are $a + a$ and $2a$ equivalent?")
  (step "$a + a$ is two a's added.")
  (step "Two a's added is 2 times a, for any number a.")
  (step "Check one value: for $a = 6$, $6 + 6 = 12$ and $2 * 6 = 12$.")
  (answer "Yes: $a + a$ and $2a$ are equivalent."))
```

Now you finish one: are $m + m + m$ and $m^3$ equivalent? Try $m = 2$.

```check
(choice
  (ask "For m = 2, m + m + m = 6. What is m cubed for m = 2, and are they equivalent?")
  (right "8, so they are not equivalent" (true "2^3 = 8") (true "2 + 2 + 2 = 6"))
  (wrong "6, so they are equivalent" (false "2^3 = 6")
    "2 cubed is 2 · 2 · 2 = 8, not 2 · 3. Adding three m's is 3m, not m cubed.")
  (hint "2 · 2 · 2 = ?"))
```

---

## Practice

```check
(choice
  (ask "Which pair are equivalent expressions?")
  (right "k + k + k + k + k and 5k")
  (wrong "5k and k + 5" "For k = 1, 5k = 5 but k + 5 = 6. They are not equal for every k.")
  (wrong "5k and k^5" "For k = 2, 5k = 10 but 2 to the 5th power is 32.")
  (hint "Which pair adds the same thing as it multiplies?"))
```

```check
(number
  (ask "6t is equivalent to t + t + t + t + t + t. What is the value of both for t = 1.5?")
  (answer 9) (from "6 * 1.5")
  (wrong-if 7.5 "7.5 is 6 + 1.5. 6t is 6 times t.")
  (hint "6 · 1.5."))
```

---

```check
(choice
  (ask "Two expressions have the same value for x = 0 and x = 1. What can you say?")
  (right "They might not be equivalent: they must match for every x.")
  (wrong "They are equivalent." "Two values are not every value. x squared and x match for 0 and 1, but not for 2.")
  (wrong "They are not equivalent." "They could still be equivalent. You need a reason that works for every x.")
  (hint "Equivalent is about every value of x."))
```

So: equivalent expressions have the same value for every value of the variable, such as $y + y + y$ and $3y$.
