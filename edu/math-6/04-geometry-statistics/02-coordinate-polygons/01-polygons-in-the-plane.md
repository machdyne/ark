# Polygons in the plane

```lesson
(objective "Draw a polygon by plotting its vertices in the four quadrants and joining them in order, such as (-3, 2), (4, 2), (4, -1) and (-3, -1).")
(standards "6.G.A.3")
(minutes 25)
```

You can draw a polygon in the coordinate plane from the coordinates of its corners.

The corners of a polygon are its vertices. To draw a polygon, plot each vertex, then join them in order, and join the last one back to the first.

Remember the signs: x is negative left of the y-axis, and y is negative below the x-axis.

```figure
(m6p4-plane4 20 20 20 5 1)
(plot-point -3 2 'ink "A")
(plot-point 4 2 'ink "B")
(plot-point 4 -1 'ink "C")
(plot-point -3 -1 'ink "D")
(text 236 60 "A (-3, 2)" 'small)
(text 236 80 "B (4, 2)" 'small)
(text 236 100 "C (4, -1)" 'small)
(text 236 120 "D (-3, -1)" 'small)
```

```check
(choice
  (ask "Point A is (-3, 2). How do you plot it, starting at the origin?")
  (right "3 units left, then 2 units up")
  (wrong "3 units right, then 2 units up" "The x-coordinate is -3. A negative x-coordinate goes left of the origin.")
  (wrong "2 units left, then 3 units up" "The first coordinate is x, across. Go 3 across, then 2 up.")
  (hint "The first number says left or right; the second says up or down."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.3: draw polygons in the coordinate plane given coordinates for the vertices")
```

---

## Join them in order

Join A to B, B to C, C to D, and D back to A.

```figure
(define j (toggle 'join "Join them"))
(m6p4-plane4 20 20 20 5 1)
(if j (path (list (gx -3) (gy 2) (gx 4) (gy 2) (gx 4) (gy -1) (gx -3) (gy -1) (gx -3) (gy 2)) 'ink 2))
(plot-point -3 2 'ink "A")
(plot-point 4 2 'ink "B")
(plot-point 4 -1 'ink "C")
(plot-point -3 -1 'ink "D")
```

```check
(choice
  (ask "What polygon do the 4 vertices make?")
  (right "A rectangle")
  (wrong "A triangle" "There are 4 vertices, so there are 4 sides. A triangle has only 3.")
  (wrong "A parallelogram that is not a rectangle" "Sides AB and DC are level, and sides BC and AD go straight up and down. They meet at right angles.")
  (hint "Tick the box to join them, and look at the corners."))
```

---

## Quadrants of the vertices

A rectangle can cross the axes. Then its vertices are in different quadrants.

```check
(choice
  (ask "Which quadrant is C (4, -1) in?")
  (right "Quadrant IV")
  (wrong "Quadrant I" "In Quadrant I both coordinates are positive. C has a negative y-coordinate, so it is below the x-axis.")
  (wrong "Quadrant III" "In Quadrant III both coordinates are negative. C's x-coordinate, 4, is positive.")
  (wrong "Quadrant II" "Quadrant II is left of the y-axis and above the x-axis. C is right and below.")
  (hint "x is positive: right. y is negative: down."))
```

---

## A worked example

```example
(example
  (problem "Draw the triangle with vertices P (-2, -3), Q (3, -3) and R (-2, 4).")
  (step "P: 2 left, 3 down. It is in Quadrant III.")
  (step "Q: 3 right, 3 down. It is in Quadrant IV.")
  (step "R: 2 left, 4 up. It is in Quadrant II.")
  (step "Join P to Q, Q to R, and R back to P.")
  (answer "PQ is level and PR goes straight up, so the triangle has a right angle at P."))
```

```figure
(m6p4-plane4 20 20 20 5 1)
(path (list (gx -2) (gy -3) (gx 3) (gy -3) (gx -2) (gy 4) (gx -2) (gy -3)) 'ink 2)
(plot-point -2 -3 'ink "P")
(plot-point 3 -3 'ink "Q")
(plot-point -2 4 'ink "R")
```

```check
(choice
  (ask "The triangle has no vertex in one quadrant. Which one?")
  (right "Quadrant I")
  (wrong "Quadrant II" "R (-2, 4) is in Quadrant II: left and up.")
  (wrong "Quadrant III" "P (-2, -3) is in Quadrant III: left and down.")
  (wrong "Quadrant IV" "Q (3, -3) is in Quadrant IV: right and down.")
  (hint "Find the quadrant of P, Q and R."))
```

---

## Practice

```check
(choice
  (ask "A polygon has vertices (-4, 1), (-4, -3) and (2, -3). Which quadrants hold its vertices?")
  (right "II, III and IV")
  (wrong "I, II and III" "(2, -3) has a positive x and a negative y. That is Quadrant IV, not I.")
  (wrong "II, III and I" "(2, -3) is below the x-axis, so it is not in Quadrant I.")
  (hint "(-4, 1): left, up. (-4, -3): left, down. (2, -3): right, down."))
```

```check
(choice
  (ask "A square has vertices (1, 1), (1, -3), (-3, -3) and one more. Which point is the fourth vertex?")
  (right "(-3, 1)")
  (wrong "(3, -1)" "That swaps the signs. The missing vertex is level with (1, 1) and straight above (-3, -3).")
  (wrong "(-1, 3)" "The sides of this square are level or straight up. The fourth vertex has the x of (-3, -3) and the y of (1, 1).")
  (hint "Plot the 3 points. Where must the fourth corner be?"))
```

```check
(number
  (ask "A rectangle has vertices (-5, 2), (3, 2), (3, -4) and (-5, -4). What is the y-coordinate of the vertex in Quadrant III?")
  (answer -4) (from "-4")
  (wrong-if 4 "Quadrant III is below the x-axis, so the y-coordinate is negative: -4.")
  (wrong-if -5 "-5 is the x-coordinate of that vertex. The y-coordinate is the second number.")
  (hint "Quadrant III: both coordinates are negative.")
  (hint "The vertex is (-5, -4)."))
```

To draw a polygon, plot its vertices in any of the four quadrants and join them in order.
