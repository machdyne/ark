# Four quadrants

```lesson
(objective "Extend both axes past 0 to make four quadrants, name them I to IV, and tell a point's quadrant from the signs of its coordinates.")
(standards "6.NS.C.6" "6.NS.C.6b")
(minutes 25)
```

The axes of the coordinate plane are number lines, so they go on past 0 too: the x-axis to the left, the y-axis down.

On the x-axis, negative numbers are left of the origin. On the y-axis, negative numbers are below it. The two axes cut the plane into four quadrants.

The quadrants are named with the Roman numerals I, II, III and IV; these are the usual names. Quadrant I is the upper right. Then go counterclockwise: II upper left, III lower left, IV lower right.

```figure
(m6p2-plane4 50 10 18 6 #t)
```

```check
(choice
  (ask "Which quadrant is the lower left one?")
  (right "Quadrant III")
  (wrong "Quadrant II" "Quadrant II is the upper left. Counting counterclockwise from the upper right: I, II, III, IV.")
  (wrong "Quadrant IV" "Quadrant IV is the lower right, the last one going counterclockwise.")
  (hint "Start at the upper right with I and go counterclockwise."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.NS.C.6b: signs of numbers in ordered pairs indicate locations in quadrants of the coordinate plane")
```

---

## Signs in each quadrant

A point's x-coordinate tells you left or right of the y-axis; its y-coordinate tells you up or down from the x-axis. So the signs of the coordinates tell you the quadrant.

| Quadrant | x-coordinate | y-coordinate |
|---|---|---|
| I | positive | positive |
| II | negative | positive |
| III | negative | negative |
| IV | positive | negative |

```check
(choice
  (ask "In which quadrant is the point (-4, 2)?")
  (right "Quadrant II")
  (wrong "Quadrant I" "In Quadrant I both coordinates are positive. -4 is negative, so the point is left of the y-axis.")
  (wrong "Quadrant IV" "In Quadrant IV the x-coordinate is positive and the y-coordinate negative. Here it is the other way.")
  (wrong "Quadrant III" "In Quadrant III both are negative. The y-coordinate 2 is positive, so the point is above the x-axis.")
  (hint "x = -4: left. y = 2: up."))
```

---

## Points on an axis

A point with a coordinate of 0 lies on an axis. It is in no quadrant: the axes are the borders between the quadrants.

(0, -3) is on the y-axis, 3 below the origin. (5, 0) is on the x-axis.

```figure
(m6p2-plane4 50 10 18 6 #f)
(plot-point 0 -3 'warm "(0, -3)")
(plot-point 5 0 'cool)
(text (- (gx 5) 4) (- (gy 0) 8) "(5, 0)" 'right 'small)
```

```check
(choice
  (ask "Where is the point (-6, 0)?")
  (right "On the x-axis, in no quadrant")
  (wrong "In Quadrant II" "Its y-coordinate is 0, so it is not above the x-axis: it is on it.")
  (wrong "On the y-axis" "Points on the y-axis have x-coordinate 0. This one has y-coordinate 0.")
  (hint "Which coordinate is 0?"))
```

---

## Worked example

```example
(example
  (problem "In which quadrant is (3, -5)?")
  (step "The x-coordinate 3 is positive: right of the y-axis.")
  (step "The y-coordinate -5 is negative: below the x-axis.")
  (step "Right and below is the lower right.")
  (answer "Quadrant IV"))
```

```check
(choice
  (ask "Now you: in which quadrant is (-2, -7)?")
  (right "Quadrant III")
  (wrong "Quadrant I" "Both coordinates are negative, so the point is left and below: the lower left.")
  (wrong "Quadrant II" "Quadrant II has a positive y-coordinate. -7 is negative: below the x-axis.")
  (hint "Left and down."))
```

---

## Practice

```check
(choice
  (ask "A point is in Quadrant IV. Which can its coordinates be?")
  (right "(6, -1)")
  (wrong "(-6, 1)" "That is left and up: Quadrant II. Quadrant IV is right and down.")
  (wrong "(-6, -1)" "That is left and down: Quadrant III.")
  (wrong "(6, 1)" "That is right and up: Quadrant I.")
  (hint "Quadrant IV: x positive, y negative."))
```

```check
(choice
  (ask "In which quadrant is (1.5, 4)?")
  (right "Quadrant I")
  (wrong "No quadrant: 1.5 is not an integer" "Coordinates can be any rational numbers. Both are positive, so it is in Quadrant I.")
  (wrong "Quadrant II" "Quadrant II needs a negative x-coordinate. 1.5 is positive.")
  (hint "Are both coordinates positive?"))
```

---

```check
(choice
  (ask "Which point is in no quadrant?")
  (right "(0, 4)")
  (wrong "(-1, 4)" "This one is in Quadrant II: left and up.")
  (wrong "(4, -1)" "This one is in Quadrant IV: right and down.")
  (hint "A point with a 0 coordinate is on an axis."))
```

```check
(choice
  (ask "Both coordinates of a point are negative. Where is it?")
  (right "Quadrant III, left of the y-axis and below the x-axis")
  (wrong "Quadrant I" "In Quadrant I both are positive. Negative x is left, negative y is down.")
  (wrong "Quadrant IV" "In Quadrant IV only the y-coordinate is negative.")
  (hint "Negative x: left. Negative y: down."))
```

The axes divide the plane into Quadrants I to IV, and the signs of a point's coordinates tell you which one it is in.
