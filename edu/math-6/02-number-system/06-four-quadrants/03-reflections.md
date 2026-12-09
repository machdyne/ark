# Reflections in the plane

```lesson
(objective "Explain that points whose coordinates differ only in signs are reflections across one or both axes, such as (4, 1) and (4, -1) across the x-axis.")
(standards "6.NS.C.6b")
(minutes 25)
(keywords "reflection (in the plane)")
```

When two points have the same coordinates except for the signs, one is a mirror image of the other across one axis or both.

(4, 1) is 1 unit above the x-axis. (4, -1) is 1 unit below it, straight under (4, 1). If you fold the plane along the x-axis, the two points land on each other.

A **reflection** across a line is the mirror image: each point goes to the point the same distance from the line, straight across on the other side. (4, -1) is the reflection of (4, 1) across the x-axis.

```figure
(m6p2-plane4 60 16 20 5 #f)
(line (gx 4) (gy 1) (gx 4) (gy -1) 'cool 2)
(plot-point 4 1 'warm)
(plot-point 4 -1 'cool)
(text (- (gx 4) 8) (- (gy 1) 6) "(4, 1)" 'right 'small)
(text (- (gx 4) 8) (+ (gy -1) 14) "(4, -1)" 'right 'small)
```

```check
(choice
  (ask "What is the reflection of (2, 3) across the x-axis?")
  (right "(2, -3)")
  (wrong "(-2, 3)" "That is across the y-axis: left and right swap. Across the x-axis, up and down swap: (2, -3).")
  (wrong "(3, 2)" "Swapping the coordinates is not a reflection across an axis. Change the sign of the y-coordinate.")
  (hint "Across the x-axis: the point goes from above to below."))
```

---

## Across the y-axis

(3, 2) and (-3, 2) have the same y-coordinate, and x-coordinates that differ only in sign. They are the same distance from the y-axis, on its two sides. Each is the reflection of the other across the y-axis.

- Across the x-axis: the y-coordinate changes sign.
- Across the y-axis: the x-coordinate changes sign.

In the figure, choose the axis to reflect (3, 2) across: x, y or both.

```figure
(define c (choice 'c '("x" "y" "both") "Reflect"))
(m6p2-plane4 60 16 20 5 #f)
(define qx (if (= c 0) 3 -3))
(define qy (if (= c 1) 2 -2))
(if (= c 2) (path (list (gx 3) (gy 2) (gx -3) (gy 2) (gx -3) (gy -2)) 'cool 2)
    (line (gx 3) (gy 2) (gx qx) (gy qy) 'cool 2))
(plot-point 3 2 'warm "(3, 2)")
(plot-point qx qy 'cool (string-append "(" (fmt qx 0) ", " (fmt qy 0) ")"))
```

```check
(choice
  (ask "(-5, 1) and (5, 1) are reflections of each other across which axis?")
  (right "The y-axis")
  (wrong "The x-axis" "Across the x-axis the y-coordinate would change sign. Here the x-coordinate does: -5 and 5.")
  (wrong "Both axes" "Across both axes, both coordinates change sign. Here only x does.")
  (hint "Which coordinate changes sign?"))
```

---

## Across both axes

Reflect (3, 2) across the y-axis to (-3, 2), then across the x-axis to (-3, -2). Both signs change. Choose "both" in the figure to see it.

So (3, 2) and (-3, -2) are related by reflections across both axes, one after the other. The order does not matter: across the x-axis first goes through (3, -2) to the same point.

```check
(choice
  (ask "Which point do you get by reflecting (4, -2) across both axes?")
  (right "(-4, 2)")
  (wrong "(-4, -2)" "That is only across the y-axis. Across both axes, both signs change: (-4, 2).")
  (wrong "(4, 2)" "That is only across the x-axis. Across both, the x-coordinate changes sign too.")
  (hint "Both coordinates change sign."))
```

---

## Worked example

```example
(example
  (problem "Reflect (-5, 3) across the x-axis.")
  (step "Across the x-axis, the point goes from above the axis to below it.")
  (step "The x-coordinate stays -5. The y-coordinate 3 changes sign: -3.")
  (step "Both points are 3 units from the x-axis.")
  (answer "(-5, -3)"))
```

```check
(choice
  (ask "Now you: reflect (-1, -4) across the y-axis.")
  (right "(1, -4)")
  (wrong "(-1, 4)" "That is across the x-axis. Across the y-axis, the x-coordinate changes sign: 1.")
  (wrong "(1, 4)" "That is across both axes. Only the x-coordinate changes sign.")
  (hint "Across the y-axis: left and right swap."))
```

---

## Practice

```check
(choice
  (ask "(6, 2) is in Quadrant I. Its reflection across the x-axis is in which quadrant?")
  (right "Quadrant IV")
  (wrong "Quadrant II" "Across the x-axis, a point goes from above to below. (6, -2) is right and below: Quadrant IV.")
  (wrong "Quadrant III" "That would be across both axes. Across the x-axis only, (6, -2): Quadrant IV.")
  (hint "Reflect: (6, -2)."))
```

```check
(choice
  (ask "Which pair are NOT reflections of each other across an axis or both axes?")
  (right "(2, 5) and (5, 2)")
  (wrong "(2, 5) and (-2, 5)" "These are reflections across the y-axis: only the x-coordinate changes sign.")
  (wrong "(2, 5) and (-2, -5)" "These are reflections across both axes: both signs change.")
  (hint "Reflections across axes change only signs."))
```

---

```check
(choice
  (ask "A point on the x-axis, (3, 0), is reflected across the x-axis. Where does it go?")
  (right "It stays at (3, 0)")
  (wrong "To (-3, 0)" "That is across the y-axis. Across the x-axis, the y-coordinate changes sign, and the opposite of 0 is 0.")
  (wrong "To (3, -3)" "Only the sign of the y-coordinate changes, and 0 has no sign to change.")
  (hint "What is the opposite of 0?"))
```

```check
(choice
  (ask "How far is (-2, 4) from the x-axis, and how far is its reflection (-2, -4)?")
  (right "Both are 4 units from the x-axis" (true "abs(4) = abs(-4)"))
  (wrong "4 units and -4 units" "A distance is never negative. |-4| = 4: both are 4 units away.")
  (wrong "2 units each" "2 is the distance from the y-axis. From the x-axis, use the y-coordinates: 4.")
  (hint "Use the absolute value of the y-coordinates."))
```

When two points differ only in the signs of their coordinates, they are reflections across the x-axis, the y-axis, or both.
