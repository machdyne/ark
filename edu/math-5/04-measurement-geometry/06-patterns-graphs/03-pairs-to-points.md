# From pairs to points

```lesson
(objective "Form ordered pairs from corresponding terms, such as (3, 6), and graph them on the coordinate plane.")
(standards "5.OA.B.3")
(minutes 25)
```

You can turn two patterns into points on a coordinate plane.

Pattern A: start at 0, add 2. Pattern B: start at 0, add 4.

```figure
(m5p4-table 20 20 70 '(("A: add 2" "B: add 4") ("0" "0") ("2" "4") ("4" "8") ("6" "12") ("8" "16")))
```

Each row makes an ordered pair: the term of A first, then the term of B. The rows give (0, 0), (2, 4), (4, 8), ...

```check
(choice
  (ask "Which ordered pair does the row 6 and 12 make?")
  (right "(6, 12)")
  (wrong "(12, 6)" "The term of A comes first, as the x-coordinate. The row is A = 6, B = 12: (6, 12).")
  (wrong "(6, 8)" "6 and 8 are not in the same row. Look across: 6 goes with 12.")
  (hint "A first, then B, from the same row."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.OA.B.3: form ordered pairs consisting of corresponding terms from the two patterns, and graph them on a coordinate plane")
```

---

## Plot the pairs

The x-axis is for pattern A, and the y-axis for pattern B. Move the slider to plot the pairs one by one.

```figure
(define n (slider 'n 1 5 5 "Pairs" 1))
(m5p4-plane 70 10 '(20 10) 10 20 2 "A" "B")
(for-range 0 n (lambda (i) (plot-point (* 2 i) (* 4 i) 'ink)))
```

```check
(number
  (ask "The point for the row 8 and 16 is how many units up from the x-axis?")
  (answer 16) (unit "units") (from "16")
  (wrong-if 8 "8 is how far across, the term of A. The y-coordinate is the term of B: 16.")
  (hint "The second number of (8, 16)."))
```

---

## A line of points

The points lie on a straight line through the origin. Each point is 2 across and 4 up from the one before.

That is because A adds 2 and B adds 4 at each step.

```check
(choice
  (ask "What is the next point after (8, 16)?")
  (right "(10, 20)" (true "8 + 2 = 10"))
  (wrong "(10, 18)" "B adds 4, not 2: 16 + 4 = 20.")
  (wrong "(16, 32)" "That doubles both. Add the rules: 8 + 2 and 16 + 4.")
  (hint "Add 2 to the x-coordinate and 4 to the y-coordinate."))
```

---

## A worked example

```example
(example
  (problem "Pattern C: start at 0, add 1. Pattern D: start at 0, add 3. Plot the first 4 pairs.")
  (step "C: 0, 1, 2, 3. D: 0, 3, 6, 9.")
  (step "Pairs: (0, 0), (1, 3), (2, 6).")
  (step (choice (ask "What is the 4th pair?") (right "(3, 9)")
          (wrong "(9, 3)" "The term of C comes first: (3, 9).")))
  (answer "(0, 0), (1, 3), (2, 6), (3, 9): on a line through the origin."))
```

---

## Practice

```figure
(m5p4-plane 70 10 '(20 10) 10 20 2 "C" "D")
(plot-point 0 0 'ink) (plot-point 1 3 'ink) (plot-point 2 6 'ink) (plot-point 3 9 'ink)
(plot-point 4 12 'ink) (plot-point 5 15 'ink "P")
```

```check
(number
  (ask "Point P is the pair of the 6th terms of C and D. What is its y-coordinate?")
  (answer 15) (from "5 * 3")
  (wrong-if 5 "5 is the x-coordinate, the term of C. The y-coordinate is the term of D: 15.")
  (hint "D: 0, 3, 6, 9, 12, ..."))
```

```check
(choice
  (ask "Which pair would also be on this line of points?")
  (right "(6, 18)" (true "3 * 6 = 18"))
  (wrong "(18, 6)" "The order is flipped. D is 3 times C, so with C = 6, D = 18: (6, 18).")
  (wrong "(6, 9)" "9 goes with 3, not 6. D is 3 times C.")
  (hint "D is 3 times C."))
```

Corresponding terms make ordered pairs; plotted, they show both patterns at once.

# Lecture

## From a table to a graph

Last time, two patterns lined up in a table. A added three, B added
six, and B was always two times A.

Each row of the table holds two corresponding terms. Now you will turn
each row into a point.

```figure
(still
  (text 160 25 "A: add 3     B: add 6" 'centre 'small)
  (m5p4-table 20 40 50 '(("A" "B") ("0" "0") ("3" "6") ("6" "12") ("9" "18") ("12" "24"))))
(if (>= (said) 1) (m5p4-plane 150 40 '(12 6) 12 24 6 "A" "B"))
```

---

## Rows make pairs

Take one row: six and twelve. Write the term of A first, then the term
of B: (6, 12).

Every row works the same way. The rows give (0, 0), (3, 6), (6, 12),
(9, 18) and (12, 24).

A comes first, so it is the x-coordinate. B comes second, so it is the
y-coordinate.

```figure
(still
  (text 160 25 "A: add 3     B: add 6" 'centre 'small)
  (m5p4-table 20 40 50 '(("A" "B") ("0" "0") ("3" "6") ("6" "12") ("9" "18") ("12" "24"))))
(if (= (said) 0)
  (begin
    (frame 18 104 104 26 'ink 3)
    (text 200 122 "(6, 12)" 'centre 'body 'bold)))
(if (>= (said) 1)
  (for-range 0 5
    (lambda (i)
      (text 200 (+ 78 (* 22 i))
        (list-ref '("(0, 0)" "(3, 6)" "(6, 12)" "(9, 18)" "(12, 24)") i) 'centre 'body))))
(if (>= (said) 2) (text 160 205 "A: x-coordinate   B: y-coordinate" 'centre 'small 'bold))
```

---

## The axes

On the graph, the x-axis is for pattern A. The y-axis is for pattern B.

B's numbers grow twice as fast, up to twenty-four. So the y-axis has
more numbers packed into it. It is numbered by sixes.

Both axes start at zero, at the origin.

```figure
(still (m5p4-plane 150 40 '(12 6) 12 24 6 "A" "B"))
(graph 150 40 144 144 0 12 0 24)
(line (gx 0) (gy 0) (gx 12) (gy 0) 'warm 3)
(text 70 100 "x-axis: A" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (line (gx 0) (gy 0) (gx 0) (gy 24) 'cool 3)
    (text 70 125 "y-axis: B" 'centre 'small 'bold)
    (text 70 150 "by 6s" 'centre 'small)))
(if (>= (said) 2) (circle (gx 0) (gy 0) 5 'ink))
```

---

## Plot the points

Plot (3, 6). From the origin, go three across, then six up.

Now plot each pair in turn, row by row.

Here are all five points, one for each row of the table.

```figure
(still
  (m5p4-table 20 40 50 '(("A" "B") ("0" "0") ("3" "6") ("6" "12") ("9" "18") ("12" "24")))
  (m5p4-plane 150 40 '(12 6) 12 24 6 "A" "B"))
(graph 150 40 144 144 0 12 0 24)
(define n (cond ((= (said) 0) 2) ((= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.2)) 5))) (else 5)))
(if (= (said) 0)
  (begin
    (arrow (gx 0) (gy 0) (gx 3) (gy 0) 'warm 2.5)
    (arrow (gx 3) (gy 0) (gx 3) (gy 6) 'warm 2.5)))
(for-range 0 n (lambda (i) (plot-point (* 3 i) (* 6 i) 'ink)))
(if (< (said) 2) (frame 18 (+ 38 (* 22 n)) 104 26 'ink 3))
```

---

## A straight line

Look at the points. They lie on a straight line, and it starts at the
origin.

From one point to the next, you go three across and six up. That is
because A adds three and B adds six.

Every step is the same, so the points line up.

```figure
(still (m5p4-plane 150 40 '(12 6) 12 24 6 "A" "B"))
(graph 150 40 144 144 0 12 0 24)
(line (gx 0) (gy 0) (gx 12) (gy 24) 'grey 1)
(for-range 0 5 (lambda (i) (plot-point (* 3 i) (* 6 i) 'ink)))
(if (>= (said) 1)
  (begin
    (for-range 0 4
      (lambda (i)
        (path (list (gx (* 3 i)) (gy (* 6 i)) (gx (* 3 (+ i 1))) (gy (* 6 i)) (gx (* 3 (+ i 1))) (gy (* 6 (+ i 1)))) 'warm 2)))
    (text 70 100 "3 across," 'centre 'small 'bold)
    (text 70 118 "6 up" 'centre 'small 'bold)))
(if (>= (said) 2) (text 70 160 "in a line" 'centre 'small))
```

---

## Twice as high

The graph also shows the rule you found last time.

Each point is twice as high as it is far across. Its y-coordinate is
two times its x-coordinate.

So the next point would be (15, 30). It would land on the same line,
just past the edge of this grid.

```figure
(still (m5p4-plane 150 40 '(12 6) 12 24 6 "A" "B"))
(graph 150 40 144 144 0 12 0 24)
(for-range 0 5 (lambda (i) (plot-point (* 3 i) (* 6 i) 'ink)))
(text 70 80 "B = 2 x A" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (line (gx 6) (gy 12) (gx 6) (gy 0) 'warm 2)
    (line (gx 6) (gy 12) (gx 0) (gy 12) 'cool 2)
    (text 70 115 "6 across," 'centre 'small)
    (text 70 133 "12 up" 'centre 'small)))
(if (>= (said) 2) (text 70 175 "next: (15, 30)" 'centre 'small 'bold))
```

---

## Keep the order

A common slip is to flip a pair. The row six and twelve is not
(12, 6).

That point would be twelve across and six up. It lands far below the
line.

The term of A always comes first.

```figure
(still (m5p4-plane 150 40 '(12 6) 12 24 6 "A" "B"))
(graph 150 40 144 144 0 12 0 24)
(line (gx 0) (gy 0) (gx 12) (gy 24) 'grey 1)
(for-range 0 5 (lambda (i) (plot-point (* 3 i) (* 6 i) 'ink)))
(text 70 90 "row: 6 and 12" 'centre 'small)
(if (>= (said) 1)
  (begin
    (plot-point 12 6 'warm)
    (text 70 120 "(12, 6)?" 'centre 'body)
    (line 40 115 100 115 'bad 2)
    (text 70 145 "off the line" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 70 175 "A first:" 'centre 'small 'bold)
    (text 70 193 "(6, 12)" 'centre 'small 'bold)))
```

---

## One example, slowly

Movie tickets cost four dollars each. One pattern counts tickets:
zero, one, two, three. The other counts dollars: zero, four, eight,
twelve.

Each row makes a pair, tickets first, then dollars. That gives (0, 0),
(1, 4), (2, 8) and (3, 12).

Plot them. Each point is one across and four up from the one before.

Again the points make a straight line from the origin. The dollars are
always four times the tickets.

```figure
(still
  (m5p4-table 14 40 56 '(("tickets" "dollars") ("0" "0") ("1" "4") ("2" "8") ("3" "12")))
  (m5p4-plane 150 40 '(36 12) 4 12 2 "tickets" "dollars"))
(graph 150 40 144 144 0 4 0 12)
(if (>= (said) 1) (text 70 175 "tickets first" 'centre 'small))
(if (>= (said) 2)
  (for-range 0 4 (lambda (i) (plot-point i (* 4 i) 'ink))))
(if (>= (said) 3)
  (begin
    (line (gx 0) (gy 0) (gx 3) (gy 12) 'grey 1)
    (text 160 212 "dollars = 4 x tickets" 'centre 'body 'bold)))
```

---

## In short

Two patterns make ordered pairs. Take one row at a time: the first
pattern's term, then the second's.

Plot each pair on the coordinate plane. The first pattern goes across,
and the second goes up.

The points show both patterns at once. Next, you will plot some
yourself.

```figure
(still
  (m5p4-table 20 40 50 '(("A" "B") ("0" "0") ("3" "6") ("6" "12") ("9" "18") ("12" "24")))
  (m5p4-plane 150 40 '(12 6) 12 24 6 "A" "B"))
(graph 150 40 144 144 0 12 0 24)
(if (>= (said) 1) (for-range 0 5 (lambda (i) (plot-point (* 3 i) (* 6 i) 'ink))))
(if (>= (said) 2) (text 160 212 "both patterns at once" 'centre 'body 'bold))
```
