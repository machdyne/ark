# Graphing two variables

```lesson
(objective "Graph the pairs of a table in the first quadrant, the independent variable along the horizontal axis, and read values from the graph.")
(standards "6.EE.C.9")
(minutes 25)
```

You can show how two variables change together as points on a
graph.

Each column of a table is an ordered pair. For $d = 65t$:

| t (hours) | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| d (miles) | 65 | 130 | 195 | 260 |

The pairs are (1, 65), (2, 130), (3, 195) and (4, 260). The usual way
is to put the independent variable along the horizontal axis and the
dependent variable up the vertical axis.

```figure
(m6p3-plane 50 30 240 170 5 325 1 65 "t" "d")
(for-each (lambda (k) (plot-point k (* 65 k) 'ink)) '(1 2 3 4))
(caption "Time t across, distance d up")
```

```check
(choice
  (ask "Which axis is the time t on, in this graph of d = 65t?")
  (right "the horizontal axis, because t is the independent variable")
  (wrong "the vertical axis" "The usual way puts the independent variable across. Time is independent, so t goes along the horizontal axis.")
  (hint "Which variable is independent?"))
```

---

## Points or a line?

At a constant speed, the car is somewhere at every moment, also at 2.5
hours. So every point between the table's points makes sense, and they
join into a line.

```figure
(m6p3-plane 50 30 240 170 5 325 1 65 "t" "d")
(plot (lambda (t) (* 65 t)) 'ink 2)
(plot-point 2.5 162.5 'cool "(2.5, 162.5)")
(caption "d = 65t: a point for every time")
```

```check
(number
  (ask "Read the graph of d = 65t. What is d when t = 3?")
  (answer 195) (from "65 * 3") (unit "miles")
  (wrong-if 68 "68 is 65 + 3. Go up from 3 on the t axis to the line, then across.")
  (hint "Find 3 on the horizontal axis and go up to the line."))
```

---

## Counts are points

Tickets cost 5 dollars: $c = 5n$. You cannot buy 2.5 tickets, so the
graph is only points, one for each whole number of tickets.

```figure
(m6p3-plane 50 30 240 170 6 30 1 5 "n" "c")
(for-range 0 7 (lambda (k) (plot-point k (* 5 k) 'ink)))
(caption "c = 5n: points only, for whole tickets")
```

```check
(choice
  (ask "Why is the graph of c = 5n for tickets only points?")
  (right "The number of tickets is a whole number, so values between make no sense.")
  (wrong "Because the cost goes up." "The distance graph goes up too, and it is a line. The reason is that tickets are counted.")
  (wrong "Because 5 is a whole number." "The rate does not decide it. Tickets come in whole numbers, so there are no points between.")
  (hint "Can you buy half a ticket?"))
```

---

## Worked example

```example
(example
  (problem "Read the ticket graph: how much do 4 tickets cost?")
  (step "Find 4 on the horizontal axis, n.")
  (step "Go up to the point above 4.")
  (step "Read across to the vertical axis: 20.")
  (answer "4 tickets cost 20 dollars: the point (4, 20)."))
```

Now you read one: the point above $n = 6$.

```check
(number
  (ask "On the ticket graph, what is c when n = 6?")
  (answer 30) (from "5 * 6") (unit "dollars")
  (wrong-if 11 "11 is 5 + 6. Each ticket costs 5: 5 · 6.")
  (hint "Go up from 6 to the point, then across."))
```

---

## Practice

```check
(choice
  (ask "Which ordered pair is on the graph of y = 4x?")
  (right "(3, 12)" (true "4 * 3 = 12"))
  (wrong "(12, 3)" "The first number is x, the second y. For x = 12, y = 48.")
  (wrong "(3, 7)" "7 is 3 + 4. For y = 4x, y = 4 · 3 = 12.")
  (hint "First x, then y = 4x."))
```

```check
(number
  (ask "Read the graph of d = 65t again. At what time t is d = 130?")
  (answer 2) (from "130 ÷ 65") (unit "hours")
  (wrong-if 65 "65 is the distance after 1 hour. Find 130 on the vertical axis, go across to the line, then down.")
  (hint "130 ÷ 65 = ?"))
```

---

```check
(choice
  (ask "A graph shows a dog's weight in pounds over months. Which variable belongs along the horizontal axis?")
  (right "the months, the independent variable")
  (wrong "the weight" "The weight depends on the months, so it goes up the vertical axis.")
  (hint "Which one depends on the other?"))
```

So: graph each pair with the independent variable across and the dependent variable up, and read a value by going from one axis to the graph and across to the other.
