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

# Lecture

## Fold the plane

Last time, you plotted points in all four quadrants. Now look at two
points: 3, 2 and 3, negative 2.

The first is 2 above the x-axis. The second is 2 below it, straight
under the first.

Fold the plane along the x-axis, and the two points land on each
other. Each one is the mirror image of the other.

```figure
(define f (min 1 (/ (modulo (seconds) 3) 2)))
(m6p2-plane4 20 24 20 4 #f)
(text 245 50 "(3, 2)" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (line (gx 3) (gy 2) (gx 3) (gy -2) 'grey 1)
    (plot-point 3 -2 'cool)
    (text 245 70 "(3, -2)" 'centre 'small 'bold)
    (text 245 110 "2 above," 'centre 'small)
    (text 245 126 "2 below" 'centre 'small)))
(plot-point 3 2 'warm)
(if (>= (said) 2)
  (begin
    (line (gx -4) (gy 0) (gx 4) (gy 0) 'warm 3)
    (ring (gx 3) (gy (- 2 (* 4 f))) 6 'warm 2)
    (text 245 170 "fold here" 'centre 'small 'bold)))
```

---

## A reflection

Moving a point like this has a name. A reflection across a line moves
each point straight across the line, to the same distance on the other
side.

So 3, negative 2 is the reflection of 3, 2 across the x-axis. And 3, 2
is the reflection of 3, negative 2.

It is like a mirror. Your mirror image seems as far behind the glass
as you are in front of it.

```figure
(m6p2-plane4 20 24 20 4 #f)
(line (gx 3) (gy 2) (gx 3) (gy -2) 'grey 1)
(plot-point 3 2 'warm)
(plot-point 3 -2 'cool)
(text 245 50 "reflection:" 'centre 'small 'bold)
(text 245 68 "straight across" 'centre 'small)
(text 245 84 "same distance" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 245 130 "(3, -2) is the" 'centre 'small)
    (text 245 146 "reflection" 'centre 'small)
    (text 245 162 "of (3, 2)" 'centre 'small)))
```

---

## Across the x-axis

Look at what happens to the coordinates. Across the x-axis, 3, 2 goes
to 3, negative 2.

The x-coordinate stays the same. The y-coordinate changes to its
opposite.

It works for every point. Negative 2, 3 goes to negative 2,
negative 3. And 1.5, negative 1 goes to 1.5, 1.

```figure
(define pairs '((3 2 "(3, 2)" "(3, -2)") (-2 3 "(-2, 3)" "(-2, -3)") (1.5 -1 "(1.5, -1)" "(1.5, 1)")))
(define p (list-ref pairs (if (>= (said) 2) (modulo (floor (/ (seconds) 2)) 3) 0)))
(m6p2-plane4 20 24 20 4 #f)
(line (gx (car p)) (gy (cadr p)) (gx (car p)) (gy (- (cadr p))) 'grey 1)
(plot-point (car p) (cadr p) 'warm)
(plot-point (car p) (- (cadr p)) 'cool)
(text 245 50 (caddr p) 'centre 'small 'bold)
(text 245 70 (cadddr p) 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 245 120 "x stays," 'centre 'small)
    (text 245 136 "y changes sign" 'centre 'small 'bold)))
```

---

## Across the y-axis

Now fold along the y-axis instead. The point 3, 2 lands on
negative 3, 2.

Across the y-axis, left and right swap. The y-coordinate stays, and
the x-coordinate changes to its opposite.

The two points are each 3 units from the y-axis, on its two sides.

```figure
(m6p2-plane4 20 24 20 4 #f)
(line (gx 0) (gy -4) (gx 0) (gy 4) 'warm 3)
(line (gx 3) (gy 2) (gx -3) (gy 2) 'grey 1)
(plot-point 3 2 'warm)
(plot-point -3 2 'cool)
(text 245 50 "(3, 2)" 'centre 'small 'bold)
(text 245 70 "(-3, 2)" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 245 120 "y stays," 'centre 'small)
    (text 245 136 "x changes sign" 'centre 'small 'bold)))
(if (>= (said) 2) (text 245 176 "3 units each" 'centre 'small))
```

---

## Which one changes?

Here is a slip that catches many people. Across the x-axis, the
x-coordinate does not change!

The point crosses the x-axis by moving up or down. So the up-and-down
number, y, is the one that changes.

Across the y-axis, the point moves left or right. So x is the one that
changes.

```figure
(text 160 40 "across the x-axis:" 'centre 'body 'bold)
(text 160 62 "x does not change!" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 90 "the point moves up or down," 'centre 'small)
    (text 160 108 "so y changes sign" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 150 "across the y-axis:" 'centre 'body 'bold)
    (text 160 174 "the point moves left or right," 'centre 'small)
    (text 160 192 "so x changes sign" 'centre 'small 'bold)))
```

---

## Across both axes

Now reflect 3, 2 across the y-axis, to negative 3, 2. Then reflect that
point across the x-axis, to negative 3, negative 2.

Both signs changed. The point went from Quadrant I to Quadrant III.

The order does not matter. Across the x-axis first gives 3, negative 2.
Then the y-axis gives negative 3, negative 2 again.

```figure
(m6p2-plane4 20 24 20 4 #f)
(path (list (gx 3) (gy 2) (gx -3) (gy 2) (gx -3) (gy -2)) 'cool 2)
(if (>= (said) 2) (path (list (gx 3) (gy 2) (gx 3) (gy -2) (gx -3) (gy -2)) 'warm 2))
(plot-point 3 2 'warm)
(plot-point -3 -2 'cool)
(text 245 50 "(3, 2)" 'centre 'small 'bold)
(text 245 70 "(-3, 2)" 'centre 'small)
(text 245 90 "(-3, -2)" 'centre 'small 'bold)
(if (>= (said) 1) (text 245 130 "I to III" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 245 166 "or by (3, -2):" 'centre 'small)
    (text 245 182 "the same end" 'centre 'small)))
```

---

## The same distance

In every reflection across an axis, the two points are the same
distance from that axis.

Negative 2, 4 and negative 2, negative 4 are both 4 units from the
x-axis. The absolute values of 4 and negative 4 are both 4.

So a reflection does not change how far a point is from the axis. It
only changes the side.

```figure
(m6p2-plane4 20 24 20 4 #f)
(line (gx -2) (gy 0) (gx -2) (gy 4) 'warm 3)
(line (gx -2) (gy 0) (gx -2) (gy -4) 'cool 3)
(plot-point -2 4 'warm)
(plot-point -2 -4 'cool)
(text 245 50 "(-2, 4)" 'centre 'small 'bold)
(text 245 70 "(-2, -4)" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 245 120 "both 4 units" 'centre 'small)
    (text 245 136 "|4| = |-4| = 4" 'centre 'small 'bold)))
(if (>= (said) 2) (text 245 180 "only the side" 'centre 'small))
```

---

## Not a reflection

Not every pair of points is a reflection across an axis. Look at 1, 4
and 4, 1.

The numbers swapped places, but no sign changed. Fold along either
axis, and the two points do not meet.

In a reflection across an axis, the numbers stay in their places. Only
signs change.

```figure
(m6p2-plane4 20 24 20 4 #f)
(plot-point 1 4 'warm)
(plot-point 4 1 'cool)
(text 245 50 "(1, 4)" 'centre 'small 'bold)
(text 245 70 "(4, 1)" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 245 120 "swapped:" 'centre 'small)
    (text 245 136 "no reflection" 'centre 'small 'bold)))
(if (>= (said) 2) (text 245 180 "signs only" 'centre 'small))
```

---

## One more, slowly

Here is one slowly. Start at negative 4, 1, in Quadrant II. Reflect it
across the y-axis.

Across the y-axis, x changes sign. Negative 4 becomes 4. The point is
now 4, 1, in Quadrant I.

Now reflect 4, 1 across the x-axis. This time y changes sign: 1 becomes
negative 1. The point is 4, negative 1, in Quadrant IV.

Compare the start and the end: negative 4, 1 and 4, negative 1. Both
signs changed, so they are reflections across both axes.

```figure
(m6p2-plane4 20 24 20 4 #f)
(if (>= (said) 1) (arrow (gx -4) (gy 1) (gx 3.7) (gy 1) 'cool 2))
(if (>= (said) 2) (arrow (gx 4) (gy 1) (gx 4) (gy -0.7) 'cool 2))
(plot-point -4 1 'warm)
(text 245 50 "(-4, 1)  II" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (plot-point 4 1 'cool)
    (text 245 76 "(4, 1)  I" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point 4 -1 'warm)
    (text 245 102 "(4, -1)  IV" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 245 150 "both signs:" 'centre 'small)
    (text 245 166 "both axes" 'centre 'small 'bold)))
```

---

## In short

A reflection across a line moves each point straight across, to the
same distance on the other side.

Across the x-axis, y changes sign. Across the y-axis, x changes sign.

Across both axes, both signs change.

```figure
(m6p2-plane4 20 24 20 4 #f)
(plot-point 3 2 'warm)
(text 245 50 "(3, 2)" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (plot-point 3 -2 'cool)
    (plot-point -3 2 'cool)
    (text 245 80 "x-axis: (3, -2)" 'centre 'small)
    (text 245 100 "y-axis: (-3, 2)" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point -3 -2 'cool)
    (text 245 130 "both: (-3, -2)" 'centre 'small 'bold)))
```
