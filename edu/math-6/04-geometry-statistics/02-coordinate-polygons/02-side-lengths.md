# Side lengths from coordinates

```lesson
(objective "Find the length of a side joining two vertices with the same x-coordinate or the same y-coordinate from their coordinates, such as (-3, 2) to (4, 2) is 3 + 4 = 7 units.")
(standards "6.G.A.3")
(minutes 25)
```

You can find the length of a level or upright side from the coordinates of its ends.

A (-3, 2) and B (4, 2) have the same y-coordinate, so side AB is level. Its length depends only on the x-coordinates.

- A is 3 units left of the y-axis: the absolute value of -3 is 3.
- B is 4 units right of it.

They are on opposite sides of the y-axis, so add: $3 + 4 = 7$ units.

```figure
(m6p4-plane4 20 20 20 5 1)
(line (gx -3) (gy 2) (gx 4) (gy 2) 'ink 2.5)
(plot-point -3 2 'ink "A")
(plot-point 4 2 'ink "B")
(text (gx -1.5) (- (gy 2) 8) "3" 'centre 'small)
(text (gx 2) (- (gy 2) 8) "4" 'centre 'small)
```

```check
(number
  (ask "How long is the side from (-2, 3) to (5, 3)?")
  (answer 7) (unit "units") (from "2 + 5")
  (wrong-if 3 "That works out 5 - 2. The points are on opposite sides of the y-axis, so the distances add: 2 + 5.")
  (wrong-if 0 "The y-coordinates match, but the x-coordinates do not. The length is how far apart the x-coordinates are.")
  (hint "(-2, 3) is 2 units left of the y-axis; (5, 3) is 5 units right.")
  (hint "2 + 5 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.3: use coordinates to find the length of a side joining points with the same first coordinate or the same second coordinate")
```

---

## On the same side

When both ends are on the same side of the axis, subtract the distances.

(1, -2) and (6, -2) are both right of the y-axis: $6 - 1 = 5$ units.

(-5, 4) and (-2, 4) are both left of it, 5 and 2 units away: $5 - 2 = 3$ units.

```check
(number
  (ask "How long is the side from (-7, 1) to (-3, 1)?")
  (answer 4) (unit "units") (from "7 - 3")
  (wrong-if 10 "That adds 7 + 3. Both points are left of the y-axis, on the same side, so subtract: 7 - 3.")
  (hint "Both x-coordinates are negative: same side.")
  (hint "7 - 3 = ?"))
```

---

## Upright sides

When two points have the same x-coordinate, the side goes straight up and down. Use the y-coordinates.

C (4, 2) and D (4, -1): C is 2 units above the x-axis, D is 1 below. Opposite sides: $2 + 1 = 3$ units.

```figure
(m6p4-plane4 20 20 20 5 1)
(line (gx 4) (gy 2) (gx 4) (gy -1) 'ink 2.5)
(plot-point 4 2 'ink "C")
(plot-point 4 -1 'ink "D")
```

```check
(number
  (ask "How long is the side from (-1, 4) to (-1, -3)?")
  (answer 7) (unit "units") (from "4 + 3")
  (wrong-if 1 "That subtracts 4 - 3. One point is above the x-axis and one is below, so add.")
  (wrong-if 0 "The x-coordinates match, so the side is upright. Its length comes from the y-coordinates.")
  (hint "4 units up and 3 units down from the x-axis."))
```

---

## A worked example

```example
(example
  (problem "Find the length of the side from (3, -6) to (3, -2).")
  (step "The x-coordinates match, so the side is upright. Use the y-coordinates.")
  (step "Both are below the x-axis: 6 units and 2 units down. Same side, so subtract.")
  (step "6 - 2 = 4")
  (answer "The side is 4 units long."))
```

Now one for you.

```check
(number
  (ask "How long is the side from (2, -5) to (2, -1)?")
  (answer 4) (unit "units") (from "5 - 1")
  (wrong-if 6 "That adds 5 + 1. Both points are below the x-axis, so subtract.")
  (hint "Same side of the x-axis: subtract."))
```

---

## Practice

```check
(number
  (ask "How long is the side from (-4, -2) to (6, -2)?")
  (answer 10) (unit "units") (from "4 + 6")
  (wrong-if 2 "That subtracts. -4 and 6 are on opposite sides of the y-axis, so add.")
  (hint "4 left and 6 right of the y-axis."))
```

```check
(choice
  (ask "Which two points are joined by a side 5 units long?")
  (right "(-2, 1) and (3, 1)" (true "2 + 3 = 5"))
  (wrong "(2, 1) and (3, 1)" (false "3 - 2 = 5") "These are on the same side: 3 - 2 = 1 unit.")
  (wrong "(-2, 1) and (-3, 1)" (false "3 - 2 = 5") "Both are left of the y-axis: 3 - 2 = 1 unit.")
  (wrong "(-2, 1) and (3, 4)" "These have no coordinate in common, so the side between them slants. This lesson finds only level or upright sides.")
  (hint "Look for matching y-coordinates, then the distance between the x-coordinates."))
```

```check
(number
  (ask "On a map, a road goes from (0, -3) to (0, 5). Each unit is 1 mile. How long is the road?")
  (answer 8) (unit "miles") (from "3 + 5")
  (wrong-if 2 "That subtracts. One end is below the x-axis and one above, so add.")
  (hint "3 down and 5 up."))
```

For a level or upright side, add the distances from the axis when the ends are on opposite sides, and subtract them when they are on the same side.
