# Distances in the plane

```lesson
(objective "Find the distance between two points with the same x-coordinate or the same y-coordinate with absolute values, such as (2, -3) and (2, 5) are 3 + 5 = 8 units apart.")
(standards "6.NS.C.8")
(minutes 30)
```

When two points line up across or up and down, you can find the distance between them from absolute values.

(2, -3) and (2, 5) have the same x-coordinate, so one is straight above the other. The x-axis is between them.

- (2, 5) is |5| = 5 units above the x-axis.
- (2, -3) is |-3| = 3 units below it.

The distance between them is $3 + 5 = 8$ units.

```figure
(m6p2-plane4 58 14 17 6 #f)
(line (gx 2) (gy -3) (gx 2) (gy 5) 'warm 3)
(plot-point 2 5 'ink "(2, 5)")
(plot-point 2 -3 'ink "(2, -3)")
(text (- (gx 2) 6) (gy 2.3) "5" 'right 'body 'bold)
(text (- (gx 2) 6) (gy -1.3) "3" 'right 'body 'bold)
```

```check
(number
  (ask "How far apart are (2, -3) and (2, 5)?")
  (answer 8) (unit "units") (from "abs(-3) + abs(5)")
  (wrong-if 2 "That is 5 - 3. The points are on different sides of the x-axis, so add the two distances: 3 + 5.")
  (wrong-if 0 "Both points have x-coordinate 2, but they are at different heights. Count up from -3 to 5.")
  (hint "How far is each point from the x-axis?"))
```

---

## On the same side

(-4, -1) and (-4, -6) are both below the x-axis. (-4, -6) is 6 units below it, and (-4, -1) is 1 unit below it. The distance between them is the difference: |-6| - |-1| = 6 - 1 = 5.

So: on opposite sides of the axis, add the absolute values. On the same side, subtract the smaller from the greater.

```check
(number
  (ask "How far apart are (3, 7) and (3, 2)?")
  (answer 5) (unit "units") (from "abs(7) - abs(2)")
  (wrong-if 9 "Both points are above the x-axis, on the same side. Subtract: 7 - 2.")
  (hint "Both are above the x-axis."))
```

---

## The same y-coordinate

(-5, 1) and (4, 1) have the same y-coordinate: one is straight across from the other. Now use the x-coordinates and the y-axis.

(-5, 1) is 5 units left of the y-axis, and (4, 1) is 4 units right of it. They are on opposite sides, so the distance is |-5| + |4| = 5 + 4 = 9.

```check
(number
  (ask "How far apart are (-6, -2) and (3, -2)?")
  (answer 9) (unit "units") (from "abs(-6) + abs(3)")
  (wrong-if 3 "That is 6 - 3. The points are on opposite sides of the y-axis, so add: 6 + 3.")
  (wrong-if 0 "They have the same y-coordinate, but different x-coordinates. Count across from -6 to 3.")
  (hint "Use the x-coordinates: -6 and 3."))
```

---

## Which coordinates to use

If the x-coordinates are the same, the points are on a vertical line: use the y-coordinates. If the y-coordinates are the same, use the x-coordinates.

```check
(choice
  (ask "To find the distance between (-2, 8) and (-2, -1), which numbers do you use?")
  (right "The y-coordinates, 8 and -1: 8 + 1 = 9" (true "abs(8) + abs(-1) = 9"))
  (wrong "The x-coordinates, -2 and -2" "The x-coordinates are the same, so they show the points are lined up. The distance is up and down: use 8 and -1.")
  (wrong "The y-coordinates: 8 - 1 = 7" (false "abs(8) + abs(-1) = 7")
    "8 and -1 are on opposite sides of the x-axis. Add their distances from it: 8 + 1 = 9.")
  (hint "Which coordinate is different?"))
```

---

## Worked example

```example
(example
  (problem "Find the distance between (-7, 4) and (-2, 4).")
  (step "The y-coordinates are the same, so use the x-coordinates: -7 and -2.")
  (step "Both are left of the y-axis: the same side.")
  (step "|-7| = 7 and |-2| = 2. Subtract: 7 - 2 = 5.")
  (answer "5 units"))
```

```check
(number
  (ask "Now you: find the distance between (1, -8) and (1, -3).")
  (answer 5) (unit "units") (from "abs(-8) - abs(-3)")
  (wrong-if 11 "Both points are below the x-axis, on the same side. Subtract: 8 - 3.")
  (hint "|-8| = 8 and |-3| = 3. Same side."))
```

---

## Practice

```check
(number
  (ask "Find the distance between (-3, 5) and (6, 5).")
  (answer 9) (unit "units") (from "abs(-3) + abs(6)")
  (wrong-if 3 "-3 and 6 are on opposite sides of the y-axis. Add: 3 + 6.")
  (hint "Opposite sides: add."))
```

```check
(number
  (ask "Find the distance between (0, 4) and (0, -4).")
  (answer 8) (unit "units") (from "abs(4) + abs(-4)")
  (wrong-if 0 "The two points are reflections across the x-axis, each 4 units from it: 4 + 4.")
  (hint "Each is 4 units from the x-axis."))
```

---

```check
(number
  (ask "Find the distance between (-2.5, 1) and (-2.5, 3.5).")
  (answer 2.5) (unit "units") (from "abs(3.5) - abs(1)")
  (wrong-if 4.5 "Both are above the x-axis, on the same side. Subtract: 3.5 - 1.")
  (hint "Use the y-coordinates: 1 and 3.5."))
```

```check
(number
  (ask "Find the distance between (-9, -6) and (-1, -6).")
  (answer 8) (unit "units") (from "abs(-9) - abs(-1)")
  (wrong-if 10 "Both are left of the y-axis, on the same side. Subtract: 9 - 1.")
  (hint "|-9| = 9 and |-1| = 1."))
```

For two points on a horizontal or vertical line, add the absolute values of the coordinates that differ if the points are on opposite sides of the axis, and subtract them if they are on the same side.
