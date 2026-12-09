# Graphing ratio tables

```lesson
(objective "Plot the pairs of a ratio table as ordered pairs in the first quadrant, and see that the points lie on a straight line through (0, 0).")
(standards "6.RP.A.3a")
(minutes 25)
```

You can plot the columns of a ratio table as points on a graph.

A green paint uses 2 cups of blue for every 3 cups of yellow. Each
column of its ratio table is an ordered pair: the cups of blue first,
then the cups of yellow.

| blue (cups) | 2 | 4 | 6 | 8 |
|---|---|---|---|---|
| yellow (cups) | 3 | 6 | 9 | 12 |

The pairs are (2, 3), (4, 6), (6, 9) and (8, 12). Plot each as a point:
across for blue, up for yellow.

```figure
(m6p1-plane 50 20 240 180 10 15 1 3 "blue" "yellow")
(for-each (lambda (k) (plot-point (* 2 k) (* 3 k) 'ink)) '(1 2 3 4))
(caption "Blue across, yellow up")
```

```check
(choice
  (ask "Which ordered pair stands for the column 6 cups of blue, 9 cups of yellow?")
  (right "(6, 9)")
  (wrong "(9, 6)" "The first number goes across. Blue is across, so 6 comes first.")
  (wrong "(6, 3)" "The second number is the cups of yellow, 9, not the 3 of the first column.")
  (hint "Blue first, then yellow."))
```

---

## A straight line through (0, 0)

0 cups of blue go with 0 cups of yellow, so (0, 0) belongs to the table
too. Lay a ruler on the points: they all lie on one straight line, and
the line goes through (0, 0).

Every new column, such as (10, 15), lands on the same line.

```figure
(m6p1-plane 50 20 240 180 10 15 1 3 "blue" "yellow")
(line (gx 0) (gy 0) (gx 10) (gy 15) 'grey 1)
(for-each (lambda (k) (plot-point (* 2 k) (* 3 k) 'ink)) '(0 1 2 3 4 5))
(caption "The points line up through (0, 0)")
```

```check
(number
  (ask "On this line, what is the cups of yellow for 10 cups of blue?")
  (answer 15) (from "3 * 5")
  (true "2 * 5 = 10")
  (wrong-if 11 "11 adds 1 to 10. The table multiplies: 10 = 2 × 5, so yellow is 3 × 5.")
  (wrong-if 13 "13 continues 12 by 1. Each 2 more cups of blue adds 3 cups of yellow: 12 + 3 = 15.")
  (hint "10 cups of blue is 2 × 5."))
```

---

## Reading between points

The line also lets you read pairs that are not in the table. At 1 cup
of blue, the line is at 1.5 cups of yellow, since 1 : 1.5 is half of
2 : 3.

```check
(text
  (ask "Read the line at 5 cups of blue. How many cups of yellow, as a decimal?")
  (accept "7.5") (accept "7.50")
  (true "5 * 1.5 = 7.5")
  (wrong-if "6" "6 cups of yellow goes with 4 cups of blue. 5 cups is halfway from 4 to 6: yellow is halfway from 6 to 9.")
  (wrong-if "8" "Halfway from 6 to 9 is 7.5, not 8.")
  (hint "5 cups of blue is 5 × 1 cup. 1 cup goes with 1.5 cups."))
```

---

## Worked example

```example
(example
  (problem "Plot a ratio table for 1 cup of rice to 2 cups of water.")
  (step "Make columns: 1 : 2, 2 : 4, 3 : 6, 4 : 8.")
  (step "Rice across, water up: (1, 2), (2, 4), (3, 6), (4, 8).")
  (step "Add (0, 0): no rice, no water.")
  (answer "The points lie on a straight line through (0, 0)."))
```

Now one to finish: the next point after (4, 8).

```check
(number
  (ask "The next column is 5 cups of rice. What is the second number of its ordered pair?")
  (answer 10) (from "2 * 5")
  (wrong-if 9 "9 continues 8 by 1. Each cup of rice adds 2 cups of water.")
  (wrong-if 7 "7 is 5 + 2. Multiply: 5 cups of rice need 5 × 2 cups of water.")
  (hint "1 cup of rice, 2 cups of water."))
```

---

## Practice

```check
(choice
  (ask "Which list of points could come from one ratio table?")
  (right "(1, 4), (2, 8), (3, 12)" (true "4 * 2 = 8") (true "4 * 3 = 12"))
  (wrong "(1, 4), (2, 5), (3, 6)" "This adds 1 to each number. 1 : 4 and 2 : 5 are not equivalent ratios, and the line would not go through (0, 0).")
  (wrong "(1, 4), (4, 1), (2, 8)" "(4, 1) swaps the numbers. Every pair must keep the order of the table: 1 to 4.")
  (hint "Multiply both numbers of (1, 4) by 2 and by 3."))
```

```check
(choice
  (ask "Points from a table lie on a straight line that does NOT go through (0, 0). What does that tell you?")
  (right "The columns are not all equivalent ratios.")
  (wrong "The table is a ratio table." "The points of a ratio table always line up through (0, 0). A line that misses (0, 0) comes from adding, not multiplying.")
  (wrong "Nothing: any straight line is fine." "Equivalent ratios give a straight line through (0, 0). Missing (0, 0) shows the pairs are not equivalent.")
  (hint "Where does a ratio table's line always go?"))
```

So: plot each column of a ratio table as an ordered pair, and the points lie on a straight line through (0, 0).
