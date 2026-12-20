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

# Lecture

## From an equation

Last time, you saw that the dollars you earn depend on the hours you
work: y equals 12h.

Now you start from an equation and build a table. Take y equals 4x.

x is the independent variable, so you choose its values. y is the
dependent variable: the equation tells you what it is.

To find each y, substitute the value of x, and work it out.

```figure
(still (math 160 50 "y = 12h"))
(if (>= (said) 1) (math 160 95 "y = 4x" 28))
(if (>= (said) 2)
  (begin
    (text 80 140 "x: you choose" 'centre 'body)
    (text 240 140 "y: you find" 'centre 'body)))
(if (>= (said) 3) (text 160 190 "substitute, then work it out" 'centre 'small 'bold))
```

---

## Fill it in

Choose x equal to 1. Then y is 4 times 1, which is 4.

x equal to 2 gives 4 times 2, which is 8. Then 3 gives 12, and 4
gives 16.

Each x gives exactly one y. The table holds the pairs side by side.

```figure
(m6p3-table 30 50 70 45
  (if (>= (said) 1)
    '(("x" "1" "2" "3" "4") ("y = 4x" "4" "8" "12" "16"))
    '(("x" "1" "" "" "") ("y = 4x" "4" "" "" ""))))
(if (= (said) 0) (math 160 140 "y = 4 * 1 = 4"))
(if (>= (said) 1) (math 160 140 "y = 4 * 4 = 16"))
(if (>= (said) 2) (text 160 195 "each x: one y" 'centre 'body 'bold))
```

---

## A pattern

Look along the rows. Each time x goes up by 1, y goes up by 4.

That makes sense. Each extra x adds one more 4.

```figure
(still
  (m6p3-table 30 50 70 45 '(("x" "1" "2" "3" "4") ("y = 4x" "4" "8" "12" "16"))))
(text 160 135 "x: up 1 each time" 'centre 'body)
(text 160 162 "y: up 4 each time" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 205 "one more 4 each time" 'centre 'small 'bold))
```

---

## An adding equation

Now try y equals x plus 3. Here each y is 3 more than its x.

x equal to 0 gives 3. Then 1 gives 4, and 2 gives 5. You can skip
values, too: 5 gives 8.

You choose which x values go in the table. Small, easy ones are a good
start.

```figure
(still (math 160 45 "y = x + 3"))
(m6p3-table 30 75 70 45
  (if (>= (said) 1)
    '(("x" "0" "1" "2" "5") ("y = x + 3" "3" "4" "5" "8"))
    '(("x" "" "" "" "") ("y = x + 3" "" "" "" ""))))
(if (>= (said) 2) (text 160 190 "you choose the x values" 'centre 'body))
```

---

## Times or plus?

Read the equation with care. y equals 3x and y equals x plus 3 make
very different tables.

For y equals 3x, the x values 1, 2 and 3 give 3, 6 and 9. For y equals
x plus 3, they give 4, 5 and 6.

A common slip: for y equals x plus 3 and x equal to 7, some people
write 21. But 21 is 7 times 3. The right y is 10.

```figure
(m6p3-table 40 50 90 50
  (if (>= (said) 1)
    '(("x" "1" "2" "3") ("y = 3x" "3" "6" "9"))
    '(("x" "1" "2" "3") ("y = 3x" "?" "?" "?"))))
(m6p3-table 40 120 90 50
  (if (>= (said) 1)
    '(("x" "1" "2" "3") ("y = x + 3" "4" "5" "6"))
    '(("x" "1" "2" "3") ("y = x + 3" "?" "?" "?"))))
(if (>= (said) 2) (text 160 200 "x = 7:  y = 10, not 21" 'centre 'body 'bold))
```

---

## Multiply first

Some equations have two steps, such as y equals 2x plus 1.

Use the order of operations. For x equal to 3, first multiply: 2 times
3 is 6. Then add 1. So y is 7.

If you add first, you get 2 times 4, which is 8. That works out a
different expression: 2, parentheses, x plus 1.

```figure
(still (math 160 50 "y = 2x + 1"))
(if (>= (said) 1) (math 160 100 "2 * 3 + 1 = 6 + 1 = 7"))
(if (>= (said) 2)
  (begin
    (math 160 150 "2 * (3 + 1) = 8")
    (text 160 190 "a different expression" 'centre 'small)))
```

---

## A table for a trip

Tables help in real life. A car moves at a constant speed of 65 miles
per hour. Its distance is d equals 65t.

Time is the independent variable, so it goes in the first row.
Distance goes in the second.

In 1 hour, the car goes 65 miles. In 2 hours, 130. In 3 hours, 195.
And in 4 hours, 260.

The times do not have to be whole numbers. In 1.5 hours, the car goes
65 plus 32.5, which is 97.5 miles.

```figure
(still (math 160 45 "d = 65t"))
(m6p3-table 30 75 90 42
  (if (>= (said) 2)
    '(("t (hours)" "1" "2" "3" "4") ("d (miles)" "65" "130" "195" "260"))
    '(("t (hours)" "1" "2" "3" "4") ("d (miles)" "" "" "" ""))))
(if (>= (said) 3) (text 160 185 "t = 1.5:  d = 97.5" 'centre 'body 'bold))
```

---

## An example, slowly

Make a table for y equals 0.5x, with x equal to 2, 4 and 6.

For 2, y is 0.5 times 2, which is 1. Half of 2 is 1.

For 4, y is 2. For 6, y is 3.

Each column is a pair: (2, 1), (4, 2) and (6, 3). Soon you will put
pairs like these on a graph.

```figure
(still (math 160 45 "y = 0.5x"))
(m6p3-table 60 75 70 50
  (cond ((>= (said) 2) '(("x" "2" "4" "6") ("y" "1" "2" "3")))
        ((>= (said) 1) '(("x" "2" "4" "6") ("y" "1" "" "")))
        (else '(("x" "2" "4" "6") ("y" "" "" "")))))
(if (>= (said) 3) (text 160 185 "(2, 1)   (4, 2)   (6, 3)" 'centre 'body 'bold))
```

---

## In short

To make a table from an equation, choose values of the independent
variable.

Substitute each one, and work out the dependent variable in the order
of operations.

Each x gives one y, and each column is a pair.

```figure
(still (math 160 55 "y = 4x"))
(text 160 100 "choose x" 'centre 'body)
(if (>= (said) 1) (text 160 135 "substitute, find y" 'centre 'body))
(if (>= (said) 2) (text 160 190 "each column: a pair" 'centre 'body 'bold))
```
