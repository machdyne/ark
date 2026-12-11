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

# Lecture

## A bigger map

You have used a grid with two axes. You start at 0, then go right and
go up. That only covers one corner.

But a number line goes past 0. So the axes can too.

The x-axis goes on to the left. The y-axis goes on down. Now the grid
covers a whole map.

```figure
(define t (min 1 (/ (seconds) 3)))
(if (>= (said) 2)
  (m6p2-plane4 10 12 18 6 #f)
  (begin
    (m6p1-plane 118 12 108 108 6 6 1 1 "x" "y")
    (if (>= (said) 1)
      (begin
        (arrow 118 120 (- 118 (* 100 t)) 120 'warm 2)
        (arrow 118 120 118 (+ 120 (* 100 t)) 'warm 2)))))
(text 275 60 "right" 'centre 'small)
(text 275 76 "and up" 'centre 'small)
(if (>= (said) 1) (text 275 120 "and past 0" 'centre 'small 'bold))
```

---

## Negative on both axes

On the x-axis, negative numbers are to the left of the origin. The
origin is the point where the axes cross.

On the y-axis, negative numbers are below the origin.

So a negative x-coordinate means go left. A negative y-coordinate means
go down.

```figure
(m6p2-plane4 10 12 18 6 #f)
(plot-point -4 0 'warm "")
(text 275 60 "x < 0: left" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (plot-point 0 -4 'cool "")
    (text 275 90 "y < 0: down" 'centre 'small 'bold)))
(if (>= (said) 0) (ring (gx 0) (gy 0) 6 'ink 2))
(text 275 140 "origin" 'centre 'small)
(text 275 156 "(0, 0)" 'centre 'small)
```

---

## Four quadrants

The two axes cut the plane into four parts. Each part is called a
quadrant.

They have names in Roman numerals. Quadrant I is the upper right.

Then go counterclockwise, the opposite way to a clock's hands. II is
the upper left. III is the lower left. IV is the lower right.

```figure
(define k (modulo (floor (/ (seconds) 1.2)) 4))
(m6p2-plane4 10 12 18 6 (>= (said) 1))
(if (>= (said) 2)
  (let ((sx (if (or (= k 0) (= k 3)) 1 -1)) (sy (if (< k 2) 1 -1)))
    (ring (gx (* sx 3)) (gy (* sy 3)) 26 'warm 3)))
(if (>= (said) 2) (arc 275 110 24 -60 240 'ink 1.5))
(if (>= (said) 2) (text 275 160 "counter-" 'centre 'small))
(if (>= (said) 2) (text 275 176 "clockwise" 'centre 'small))
```

---

## Going to a point

Find the point negative 4, 2. The first number is x. It says left or
right.

So start at the origin and go 4 to the left.

The second number is y. It says up or down. Go up 2.

You are in the upper left. That is Quadrant II.

```figure
(define t (seconds))
(m6p2-plane4 10 12 18 6 #t)
(text 275 60 "(-4, 2)" 'centre 'body 'bold)
(define a (if (>= (said) 1) (min 1 (/ t 1.5)) 0))
(define b (if (>= (said) 2) (min 1 (/ t 1.5)) 0))
(if (>= (said) 1) (arrow (gx 0) (gy 0) (gx (* -4 a)) (gy 0) 'warm 2))
(if (>= (said) 2) (arrow (gx -4) (gy 0) (gx -4) (gy (* 2 b)) 'warm 2))
(if (>= (said) 3) (plot-point -4 2 'warm ""))
(if (>= (said) 1) (text 275 90 "left 4" 'centre 'small))
(if (>= (said) 2) (text 275 110 "up 2" 'centre 'small))
```

---

## The signs tell you

So the signs of the two numbers tell you the quadrant.

Both positive: right and up, Quadrant I. Negative, then positive: left
and up, Quadrant II.

Both negative: left and down, Quadrant III. Positive, then negative:
right and down, Quadrant IV.

```figure
(m6p2-plane4 10 12 18 6 #t)
(text 275 50 "signs" 'centre 'small 'bold)
(text 275 74 "I  (+, +)" 'centre 'small)
(if (>= (said) 1) (text 275 98 "II  (-, +)" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 275 122 "III  (-, -)" 'centre 'small)
    (text 275 146 "IV  (+, -)" 'centre 'small)))
```

---

## On an axis

What if a coordinate is 0? Then the point is on an axis.

The point 0, negative 3 is on the y-axis, 3 below the origin. The point
5, 0 is on the x-axis.

A point on an axis is in no quadrant. The axes are the borders between
the quadrants.

```figure
(m6p2-plane4 10 12 18 6 #f)
(if (>= (said) 1)
  (begin
    (plot-point 0 -3 'warm "")
    (plot-point 5 0 'cool "")
    (text 275 80 "(0, -3)" 'centre 'small)
    (text 275 100 "(5, 0)" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 275 150 "on an axis:" 'centre 'small 'bold)
    (text 275 166 "no quadrant" 'centre 'small 'bold)))
```

---

## x comes first

Here is an easy slip: mixing up the order. In negative 4, 2, x comes
first and y second.

Swap them, and you get 2, negative 4. That is right 2 and down 4. It is
a different point, in Quadrant IV.

So always read x first: left or right. Then y: up or down.

```figure
(m6p2-plane4 10 12 18 6 #t)
(plot-point -4 2 'warm "")
(text 275 60 "(-4, 2)" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (plot-point 2 -4 'cool "")
    (text 275 90 "(2, -4)" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 275 140 "x first," 'centre 'small)
    (text 275 156 "then y" 'centre 'small)))
```

---

## An example, slowly

Which quadrant is the point 3, negative 5 in?

The x-coordinate, 3, is positive. So the point is right of the y-axis.

The y-coordinate, negative 5, is negative. So the point is below the
x-axis.

Right and below is the lower right. That is Quadrant IV.

```figure
(m6p2-plane4 10 12 18 6 (>= (said) 3))
(text 275 60 "(3, -5)" 'centre 'body 'bold)
(if (>= (said) 1) (text 275 90 "3: right" 'centre 'small))
(if (>= (said) 2) (text 275 110 "-5: down" 'centre 'small))
(if (>= (said) 2) (plot-point 3 -5 'warm ""))
(if (>= (said) 3) (text 275 150 "Quadrant IV" 'centre 'small 'bold))
```

---

## In short

With both axes past 0, the plane has four quadrants, I to IV, going
counterclockwise from the upper right.

The signs of a point's coordinates tell you its quadrant.

And a point with a 0 coordinate is on an axis, in no quadrant.

```figure
(m6p2-plane4 10 12 18 6 #t)
(if (>= (said) 1)
  (begin
    (text 275 74 "I  (+, +)" 'centre 'small)
    (text 275 98 "II  (-, +)" 'centre 'small)
    (text 275 122 "III  (-, -)" 'centre 'small)
    (text 275 146 "IV  (+, -)" 'centre 'small)))
(if (>= (said) 2) (text 275 190 "axis: none" 'centre 'small 'bold))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.NS.C.6b: signs of numbers in ordered pairs indicate locations in quadrants of the coordinate plane")
```
