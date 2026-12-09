# Tables, graphs and equations together

```lesson
(objective "Relate a table, a graph and an equation for one situation, and use any of them to answer questions, such as reading from the table or the graph when a plant 3 centimeters tall that grows 2 centimeters a week reaches 15 centimeters.")
(standards "6.EE.C.9")
(minutes 30)
```

You can describe one situation three ways, with an equation, a table
and a graph, and use whichever answers a question best.

A plant is 3 centimeters tall and grows 2 centimeters each week. Let w
be the weeks and h the height in centimeters.

- Equation: $h = 2w + 3$.
- Table: start at 3 and add 2 for each week.

| w (weeks) | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| h (cm) | 3 | 5 | 7 | 9 | 11 | 13 | 15 |

```check
(number
  (ask "Use the equation h = 2w + 3. How tall is the plant after 4 weeks, in centimeters?")
  (answer 11) (from "2 * 4 + 3") (unit "centimeters")
  (wrong-if 8 "8 is 2 · 4, the growth alone. Add the 3 centimeters it had at the start.")
  (wrong-if 14 "14 is 2 · (4 + 3): that adds first. Multiply 2 · 4 = 8, then add 3.")
  (hint "2 · 4 + 3."))
```

---

## The graph

Each column of the table is a point. The plant grows all the time,
not in jumps, so the points join into a line. The line starts at 3 on
the vertical axis: the height at week 0.

```figure
(define w (slider 'w 0 7 6 "Weeks w" 1))
(m6p3-plane 50 30 240 170 7 18 1 3 "w" "h")
(plot (lambda (x) (+ (* 2 x) 3)) 'ink 2)
(plot-point w (+ (* 2 w) 3) 'cool)
(text 300 20 (string-append "w = " (fmt w 0) ", h = " (fmt (+ (* 2 w) 3) 0)) 'right 'small 'bold)
(caption "h = 2w + 3")
```

```check
(number
  (ask "Read the table or the graph. After how many weeks is the plant 15 centimeters tall?")
  (answer 6) (true "2 * 6 + 3 = 15")
  (wrong-if 7.5 "7.5 is 15 ÷ 2. The plant started at 3, so it grew 12 centimeters: 6 weeks of 2.")
  (wrong-if 15 "15 is the height. Find 15 in the h row, then read the week above it.")
  (hint "Find 15 in the h row of the table."))
```

---

## Which to use

- The equation gives h for any w, even 52 weeks.
- The table shows values at a glance.
- The graph shows the pattern: here, a straight line going up.

```check
(choice
  (ask "To find the height after 20 weeks, which is quickest?")
  (right "the equation: h = 2 · 20 + 3" (true "2 * 20 + 3 = 43"))
  (wrong "the table above" "The table stops at 6 weeks. The equation works for any number of weeks.")
  (wrong "the graph above" "The graph stops at 7 weeks. The equation works for any w.")
  (hint "Which one works for any w?"))
```

---

## Worked example

```example
(example
  (problem "A tank has 10 gallons and fills at 4 gallons per minute. When does it hold 30 gallons?")
  (step "Equation: $g = 4m + 10$, with m minutes and g gallons.")
  (step "Table: m = 0, 1, 2, 3, 4, 5 gives g = 10, 14, 18, 22, 26, 30.")
  (step "Read the table: g = 30 when m = 5.")
  (step "Check with the equation: $4 * 5 + 10 = 30$.")
  (answer "After 5 minutes."))
```

Now you finish one: use the tank's equation $g = 4m + 10$.

```check
(number
  (ask "How many gallons does the tank hold after 8 minutes?")
  (answer 42) (from "4 * 8 + 10") (unit "gallons")
  (wrong-if 32 "32 is 4 · 8, the water added. Add the 10 gallons it had at the start.")
  (hint "4 · 8 + 10."))
```

---

## Practice

```check
(choice
  (ask "A table has x: 0, 1, 2, 3 and y: 1, 4, 7, 10. Which equation fits?")
  (right "y = 3x + 1" (true "3 * 3 + 1 = 10"))
  (wrong "y = x + 3" "For x = 0, y would be 3, but the table has 1. Each step adds 3 to y, starting at 1.")
  (wrong "y = 4x" "For x = 0, 4 · 0 = 0, not 1. And 4 · 2 = 8, not 7.")
  (hint "Where does y start, and how much does it add each time?"))
```

```check
(choice
  (ask "On the graph of h = 2w + 3, where does the line cross the vertical axis?")
  (right "at 3, the height at week 0" (true "2 * 0 + 3 = 3"))
  (wrong "at 0" "At week 0 the plant is already 3 centimeters tall.")
  (wrong "at 2" "2 is how much it grows each week. At week 0 the height is 3.")
  (hint "Put w = 0 in the equation."))
```

---

```check
(number
  (ask "Read the plant table. How many centimeters does the plant grow from week 2 to week 5?")
  (answer 6) (from "13 - 7") (unit "centimeters")
  (wrong-if 13 "13 is the height at week 5. The growth is 13 - 7.")
  (hint "Height at week 5 minus height at week 2."))
```

So: an equation, a table and a graph can show the same relationship, and you can answer a question with whichever shows it best.
