# Equations from tables and words

```lesson
(objective "Write an equation for the dependent variable from a table or from words, such as d = 65t for a car at a constant speed of 65 miles per hour.")
(standards "6.EE.C.9")
(minutes 25)
```

You can find the rule in a table or a sentence, and write it as an
equation for the dependent variable.

A car moves at a constant speed of 65 miles per hour. Each hour adds
65 miles, so the distance d is 65 times the time t:

$$ d = 65t $$

Write the dependent variable alone on one side: d is given in terms of
t.

```check
(choice
  (ask "A cyclist rides at a constant speed of 15 miles per hour. Let t be the hours and d the miles. Which equation fits?")
  (right "d = 15t")
  (wrong "t = 15d" "That makes the time 15 times the distance. The distance grows by 15 for each hour: d = 15t.")
  (wrong "d = t + 15" "That adds 15 once. The cyclist goes 15 miles each hour: multiply.")
  (hint "Miles for each hour, times the hours."))
```

---

## Find the rule in a table

Look at how each y comes from its x.

| x | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| y | 5 | 10 | 15 | 20 |

Each y is 5 times its x, so $y = 5x$. Check one pair: $5 * 3 = 15$.

```figure
(m6p3-table 40 60 60 50
  (list (list "x" "1" "2" "3" "4")
        (list "y" "5" "10" "15" "20")))
(for-range 0 4 (lambda (i) (label (+ 125 (* 50 i)) 135 "· 5" 'small 'bold)))
(label 160 180 "y = 5x" 'big 'bold)
(caption "Each y is 5 times its x")
```

```check
(text
  (ask "x: 1, 2, 3, 4 and y: 7, 14, 21, 28. Write an equation for y.")
  (accept "y=7x") (accept "y = 7x") (accept "7x=y") (accept "7x = y")
  (accept "y=7*x") (accept "y = 7 * x")
  (wrong-if "y=x+7" "Check x = 2: 2 + 7 = 9, not 14. Each y is 7 times its x.")
  (wrong-if "y = x + 7" "Check x = 2: 2 + 7 = 9, not 14. Each y is 7 times its x.")
  (hint "Divide each y by its x."))
```

---

## Adding rules

Not every rule multiplies:

| x | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| y | 4 | 5 | 6 | 7 |

Here each y is 4 more than its x: $y = x + 4$. Test every pair, not
only one.

```check
(text
  (ask "x: 2, 3, 4, 5 and y: 8, 9, 10, 11. Write an equation for y.")
  (accept "y=x+6") (accept "y = x + 6") (accept "y=6+x") (accept "y = 6 + x")
  (accept "x+6=y") (accept "x + 6 = y")
  (wrong-if "y=4x" "4 · 2 = 8 works for the first pair, but 4 · 3 = 12, not 9. Each y is 6 more than its x.")
  (wrong-if "y = 4x" "4 · 2 = 8 works for the first pair, but 4 · 3 = 12, not 9. Each y is 6 more than its x.")
  (hint "Subtract each x from its y.")
  (hint "8 - 2 = 6, 9 - 3 = 6, ..."))
```

---

## Worked example

```example
(example
  (problem "Rolls come in bags of 6. Write an equation for the rolls r in b bags.")
  (step "The number of rolls depends on the number of bags: r is dependent, b independent.")
  (step "Each bag adds 6 rolls, so r is 6 times b.")
  (step "Check: 2 bags hold 12 rolls, and $6 * 2 = 12$.")
  (answer "$r = 6b$"))
```

Now you finish one: a plant is 3 centimeters tall and grows 2
centimeters each week. After w weeks its height h is 3 plus $2w$.

```check
(choice
  (ask "Which equation gives the height h after w weeks?")
  (right "h = 2w + 3")
  (wrong "h = 3w + 2" "That grows 3 each week from 2. The plant starts at 3 and grows 2 each week.")
  (wrong "h = 5w" "For w = 0, the plant is 3 tall, but 5 · 0 = 0. Start at 3 and add 2 each week.")
  (hint "Start: 3. Each week: + 2."))
```

---

## Practice

```check
(choice
  (ask "Which equation fits the table x: 1, 2, 3 and y: 0.5, 1, 1.5?")
  (right "y = 0.5x" (true "0.5 * 3 = 1.5"))
  (wrong "y = x - 0.5" "It works for x = 1, but 2 - 0.5 = 1.5, not 1. Each y is half its x.")
  (wrong "y = 2x" "2 · 1 = 2, not 0.5. Each y is half of x, not double.")
  (hint "Test every pair."))
```

```check
(text
  (ask "A printer prints 20 pages per minute. Write an equation for the pages p printed in m minutes.")
  (accept "p=20m") (accept "p = 20m") (accept "20m=p") (accept "20m = p")
  (accept "p=20*m") (accept "p = 20 * m")
  (wrong-if "m=20p" "That makes the minutes 20 times the pages. The pages are 20 times the minutes.")
  (wrong-if "m = 20p" "That makes the minutes 20 times the pages. The pages are 20 times the minutes.")
  (hint "Pages each minute, times the minutes."))
```

---

```check
(number
  (ask "Use d = 65t. How many miles does the car go in 3 hours?")
  (answer 195) (from "65 * 3") (unit "miles")
  (wrong-if 68 "68 is 65 + 3. The car goes 65 miles each hour: 65 · 3.")
  (hint "65 · 3."))
```

So: to write an equation from a table or words, find how each value of the dependent variable comes from the independent one, and test every pair.
