# Tables from equations

```lesson
(objective "Make a table of values from an equation, such as y = 4x or y = x + 3, by substituting values of the independent variable.")
(standards "6.EE.C.9")
(minutes 25)
```

You can fill a table for two variables from an equation that links
them.

In $y = 4x$, x is the independent variable and y is the dependent
variable. Choose values of x, substitute each one, and find y:

```figure
(define x (slider 'x 0 5 4 "x" 1))
(m6p3-table 30 40 70 50
  (list (list "x" "1" "2" "3" (fmt x 0))
        (list "y = 4x" "4" "8" "12" (fmt (* 4 x) 0))))
(label 160 150 (string-append "y = 4 · " (fmt x 0) " = " (fmt (* 4 x) 0)) 'big 'bold)
(caption "Each x gives one y")
```

```check
(number
  (ask "Use y = 4x. What is y when x = 5?")
  (answer 20) (from "4 * 5")
  (wrong-if 9 "9 is 4 + 5. 4x is 4 times x: 4 · 5.")
  (wrong-if 45 "45 writes 4 and 5 side by side. 4x is 4 · 5.")
  (hint "Substitute 5 for x."))
```

---

## Adding equations

For $y = x + 3$, each y is 3 more than its x:

| x | 0 | 1 | 2 | 5 |
|---|---|---|---|---|
| y | 3 | 4 | 5 | 8 |

```check
(number
  (ask "Use y = x + 3. What is y when x = 7?")
  (answer 10) (from "7 + 3")
  (wrong-if 21 "21 is 7 · 3. The equation adds 3: 7 + 3.")
  (wrong-if 4 "4 is 7 - 3. The equation adds 3.")
  (hint "7 + 3."))
```

---

## A table in a situation

A car moves at a constant speed of 65 miles per hour: $d = 65t$, with
t in hours and d in miles. The time is independent, so it goes in the
first row.

| t (hours) | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| d (miles) | 65 | 130 | 195 | 260 |

```check
(number
  (ask "Use d = 65t. What is d when t = 1.5 hours?")
  (answer 97.5) (from "65 * 1.5") (unit "miles")
  (wrong-if 66.5 "66.5 is 65 + 1.5. Multiply: 65 · 1.5.")
  (hint "65 · 1 = 65, and 65 · 0.5 = 32.5."))
```

---

## Worked example

```example
(example
  (problem "Make a table for $y = 0.5x$ with x = 2, 4, 6.")
  (step "$x = 2$: $y = 0.5 * 2 = 1$.")
  (step "$x = 4$: $y = 0.5 * 4 = 2$.")
  (step "$x = 6$: $y = 0.5 * 6 = 3$.")
  (answer "The pairs are (2, 1), (4, 2) and (6, 3)."))
```

Now you finish one: $y = 2x + 1$ with x = 3.

```check
(number
  (ask "What is y when x = 3 in y = 2x + 1?")
  (answer 7) (from "2 * 3 + 1")
  (wrong-if 8 "8 is 2 · (3 + 1). Multiply first: 2 · 3 = 6, then add 1.")
  (wrong-if 6 "6 is 2 · 3. Add the 1 too.")
  (hint "2 · 3 = 6. Then add 1."))
```

---

## Practice

```check
(choice
  (ask "Which table fits" (math "y = 3x") "?")
  (right "x: 1, 2, 3 and y: 3, 6, 9" (true "3 * 3 = 9"))
  (wrong "x: 1, 2, 3 and y: 4, 5, 6" "That table adds 3: y = x + 3. For y = 3x, multiply each x by 3.")
  (wrong "x: 3, 6, 9 and y: 1, 2, 3" "That divides x by 3. y = 3x makes y 3 times x.")
  (hint "Multiply each x by 3."))
```

```check
(number
  (ask "Tickets cost 8 dollars each: c = 8n. What is the cost c for n = 12 tickets?")
  (answer 96) (from "8 * 12") (unit "dollars")
  (wrong-if 20 "20 is 8 + 12. Each ticket costs 8: multiply.")
  (hint "8 · 12."))
```

---

```check
(number
  (ask "Use y = x + 2.5. What is y when x = 4?")
  (answer 6.5) (from "4 + 2.5")
  (wrong-if 10 "10 is 4 · 2.5. The equation adds 2.5.")
  (hint "4 + 2.5."))
```

So: to make a table from an equation, choose values of the independent variable and substitute each one to find the dependent variable.
