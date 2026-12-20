# Plotting points in four quadrants

```lesson
(objective "Plot and read points with integer, fraction and decimal coordinates in all four quadrants and on the axes, such as (-3, 2) and (1.5, -2.5).")
(standards "6.NS.C.6c")
(minutes 25)
```

To plot a point anywhere in the plane, start at the origin, move along the x-axis, then up or down.

To plot (-3, 2): the x-coordinate -3 says go 3 to the left. The y-coordinate 2 says go 2 up. As in grade 5, x comes first.

Drag the ring: the figure shows the point's coordinates, to the nearest half.

```figure
(define p (drag 'p 108 64))
(m6p2-plane4 56 12 26 4 #f)
(define x (clamp (/ (round (* 2 (- (/ (- (car p) 56) 26) 4))) 2) -4 4))
(define y (clamp (/ (round (* 2 (- 4 (/ (- (cadr p) 12) 26)))) 2) -4 4))
(plot-point x y 'warm)
(text 160 234 (string-append "(" (fmt x 1) ", " (fmt y 1) ")") 'centre 'body 'bold)
```

```check
(choice
  (ask "How do you get to the point (-3, 2) from the origin?")
  (right "3 to the left, then 2 up")
  (wrong "3 to the right, then 2 up" "-3 is a negative x-coordinate: it goes left of the origin.")
  (wrong "2 to the left, then 3 up" "The first coordinate is x, across: -3. The second is y, up or down: 2.")
  (wrong "3 down, then 2 to the right" "Start with the x-coordinate, across. -3 goes left, and 2 goes up.")
  (hint "x first: across. Then y: up or down."))
```

---

## Fractions and decimals

Coordinates can be fractions and decimals. (1.5, -2.5) is 1.5 to the right and 2.5 down: halfway between the grid lines.

```figure
(m6p2-plane4 56 12 26 4 #f)
(plot-point 1.5 -2.5 'warm "B")
(plot-point -2.5 -1 'cool "D")
(plot-point -1 3.5 'cool "E")
```

```check
(text
  (ask "What is the y-coordinate of point D?")
  (accept "-1") (accept "- 1")
  (wrong-if "-2.5" "-2.5 is D's x-coordinate, across. The y-coordinate is how far up or down: 1 down.")
  (wrong-if "1" "D is below the x-axis, so its y-coordinate is negative.")
  (hint "Is D above or below the x-axis? How far?"))
```

```check
(choice
  (ask "What are the coordinates of point E?")
  (right "(-1, 3 1/2)")
  (wrong "(3 1/2, -1)" "That swaps the coordinates. x first: E is 1 to the left. Then y: 3 1/2 up.")
  (wrong "(1, 3 1/2)" "E is left of the y-axis, so its x-coordinate is negative: -1.")
  (wrong "(-1, 3)" "E is halfway between the grid lines 3 and 4 going up: 3 1/2.")
  (hint "E is 1 to the left and 3 1/2 up."))
```

---

## Points on the axes

When a coordinate is 0, you do not move in that direction. (0, -2.5) is on the y-axis, 2.5 below the origin. (-4, 0) is on the x-axis, 4 to the left.

```check
(choice
  (ask "Where is the point (0, -2.5)?")
  (right "On the y-axis, 2.5 below the origin")
  (wrong "On the x-axis, 2.5 left of the origin" "The x-coordinate is 0, so you do not move across at all. Then 2.5 down: on the y-axis.")
  (wrong "In Quadrant III" "With x-coordinate 0 the point is on the y-axis, not in a quadrant.")
  (hint "x = 0: no move across."))
```

---

## Worked example

```example
(example
  (problem "Plot the point (-1/2, -3).")
  (step "x = -1/2: go half a unit to the left of the origin.")
  (step "y = -3: go 3 units down.")
  (step "Both coordinates are negative, so the point is in Quadrant III.")
  (answer "Half a unit left and 3 down, in Quadrant III"))
```

```check
(choice
  (ask "Now you: how do you plot (2.5, -0.5)?")
  (right "2.5 to the right, then half a unit down")
  (wrong "2.5 to the left, then half a unit up" "2.5 is positive: right. -0.5 is negative: down.")
  (wrong "Half a unit to the right, then 2.5 down" "x first: 2.5 across. Then y: 0.5 down.")
  (hint "Positive x: right. Negative y: down."))
```

---

## Practice

```figure
(m6p2-plane4 56 12 26 4 #f)
(plot-point -3.5 2 'warm "F")
(plot-point 3 -1.5 'cool "G")
(plot-point 0 2.5 'cool "H")
```

```check
(text
  (ask "What is the x-coordinate of point F?")
  (accept "-3.5") (accept "- 3.5") (accept "-3 1/2") (accept "-7/2")
  (wrong-if "-3" "F is halfway between -3 and -4 across: -3.5.")
  (wrong-if "2" "2 is F's y-coordinate. Across, F is 3.5 to the left.")
  (hint "F is between -3 and -4 on the x-axis."))
```

```check
(choice
  (ask "What are the coordinates of point G?")
  (right "(3, -1.5)")
  (wrong "(-1.5, 3)" "That swaps the coordinates. G is 3 across to the right, then 1.5 down.")
  (wrong "(3, 1.5)" "G is below the x-axis, so its y-coordinate is negative.")
  (hint "x first: 3. Then down 1.5."))
```

---

```check
(choice
  (ask "What are the coordinates of point H?")
  (right "(0, 2.5)")
  (wrong "(2.5, 0)" "H is on the y-axis, so its x-coordinate is 0: (0, 2.5).")
  (wrong "(0, 2)" "H is halfway between 2 and 3 up the y-axis: 2.5.")
  (hint "H is on the y-axis."))
```

```check
(choice
  (ask "Which point is 4 units left of the origin and 1/2 unit up?")
  (right "(-4, 1/2)")
  (wrong "(4, 1/2)" "Left of the origin is a negative x-coordinate: -4.")
  (wrong "(1/2, -4)" "x first: -4 across. Then y: 1/2 up.")
  (hint "Left: negative x. Up: positive y."))
```

To plot a point, start at the origin, move across by the x-coordinate (left if negative), then up or down by the y-coordinate (down if negative).

# Lecture

## Across, then up or down

Last time, you met the four quadrants. Now you will plot points
anywhere in the plane.

Take the point negative 3, 2. Start at the origin. The x-coordinate,
negative 3, says go 3 to the left.

The y-coordinate, 2, says go 2 up. The point goes there.

It is in Quadrant II, just as its signs say: negative, then positive.

```figure
(define t (seconds))
(m6p2-plane4 28 24 22 4 #f)
(text 255 50 "(-3, 2)" 'centre 'body 'bold)
(define a (if (>= (said) 1) (min 1 (/ t 1.5)) 0))
(define b (if (>= (said) 2) (min 1 (/ t 1.5)) 0))
(if (> a 0) (arrow (gx 0) (gy 0) (gx (* -3 a)) (gy 0) 'warm 2))
(if (>= (said) 1) (text 255 76 "left 3" 'centre 'small))
(if (> b 0) (arrow (gx -3) (gy 0) (gx -3) (gy (* 2 b)) 'warm 2))
(if (>= (said) 2)
  (begin
    (text 255 94 "up 2" 'centre 'small)
    (plot-point -3 2 'warm "")))
(if (>= (said) 3)
  (begin
    (text 255 150 "Quadrant II" 'centre 'small 'bold)
    (text 255 168 "(-, +)" 'centre 'small)))
```

---

## Reading a point

Reading a point works the other way round. Start at the origin, and
look at the point.

How far across is it? This point is 2 to the right, so x is 2.

How far up or down? It is 3 down, so y is negative 3. The point is 2,
negative 3.

```figure
(m6p2-plane4 28 24 22 4 #f)
(plot-point 2 -3 'warm "")
(if (>= (said) 1)
  (begin
    (line (gx 0) (gy 0) (gx 2) (gy 0) 'cool 3)
    (text 255 60 "x = 2" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (line (gx 2) (gy 0) (gx 2) (gy -3) 'cool 3)
    (text 255 84 "y = -3" 'centre 'body)
    (text 255 150 "(2, -3)" 'centre 'body 'bold)))
```

---

## Between the grid lines

Coordinates do not have to be integers. Take the point 1.5,
negative 2.5.

Go 1.5 to the right. That is halfway between 1 and 2.

Then go 2.5 down, halfway between 2 and 3 below the x-axis. The point
sits in the middle of a grid square.

```figure
(define t (seconds))
(m6p2-plane4 28 24 22 4 #f)
(text 255 50 "(1.5, -2.5)" 'centre 'small 'bold)
(define a (if (>= (said) 1) (min 1 (/ t 1.5)) 0))
(define b (if (>= (said) 2) (min 1 (/ t 1.5)) 0))
(if (> a 0) (arrow (gx 0) (gy 0) (gx (* 1.5 a)) (gy 0) 'warm 2))
(if (>= (said) 1) (text 255 76 "right 1.5" 'centre 'small))
(if (> b 0) (arrow (gx 1.5) (gy 0) (gx 1.5) (gy (* -2.5 b)) 'warm 2))
(if (>= (said) 2)
  (begin
    (text 255 94 "down 2.5" 'centre 'small)
    (plot-point 1.5 -2.5 'warm "")
    (text 255 150 "mid-square" 'centre 'small 'bold)))
```

---

## Fractions

Fractions work the same way. Plot the point negative one half, 2.

Negative one half says go half a unit to the left. Then 2 says go 2
up.

The point is just to the left of the y-axis, in Quadrant II.

```figure
(m6p2-plane4 28 24 22 4 #f)
(text 255 50 "(-1/2, 2)" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (arrow (gx 0) (gy 0) (gx -0.5) (gy 0) 'warm 2)
    (arrow (gx -0.5) (gy 0) (gx -0.5) (gy 2) 'warm 2)
    (plot-point -0.5 2 'warm "")
    (text 255 76 "left 1/2" 'centre 'small)
    (text 255 94 "up 2" 'centre 'small)))
(if (>= (said) 2) (text 255 150 "Quadrant II" 'centre 'small 'bold))
```

---

## On an axis

When a coordinate is 0, you do not move that way at all.

The point 0, 1.5 has no move across. Go 1.5 up, and you land on the
y-axis.

The point negative 3, 0 has no move up or down. It lands on the
x-axis, 3 to the left of the origin.

```figure
(m6p2-plane4 28 24 22 4 #f)
(text 255 150 "0: no move" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (plot-point 0 1.5 'warm "")
    (text 255 60 "(0, 1.5)" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point -3 0 'cool "")
    (text 255 84 "(-3, 0)" 'centre 'small)))
```

---

## Two slips

When you read a point, two slips are common.

The first is forgetting a negative sign. A point below the x-axis
always has a negative y-coordinate. This one is 1, negative 2.5,
and not 1, 2.5.

The second is swapping the coordinates. The point negative 2.5, 1 is
somewhere else entirely.

```figure
(m6p2-plane4 28 24 22 4 #f)
(if (>= (said) 1)
  (begin
    (plot-point 1 -2.5 'warm "")
    (text 255 50 "(1, -2.5)" 'centre 'small 'bold)
    (text 255 68 "not (1, 2.5)" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point -2.5 1 'cool "")
    (text 255 150 "(-2.5, 1)" 'centre 'small 'bold)
    (text 255 168 "another point" 'centre 'small)))
```

---

## A map

A map often works like this plane. Put the origin at a fountain in the
middle of a park.

East is to the right, and north is up. So a negative x is west, and a
negative y is south.

A bench at negative 2, negative 3 is 2 grid squares west of the
fountain and 3 grid squares south.

```figure
(m6p2-plane4 28 24 22 4 #f)
(ring (gx 0) (gy 0) 6 'cool 2)
(text 255 50 "fountain" 'centre 'small)
(text 255 66 "(0, 0)" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 255 140 "right: east" 'centre 'small)
    (text 255 156 "up: north" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point -2 -3 'warm "")
    (text 255 186 "bench" 'centre 'small 'bold)
    (text 255 202 "(-2, -3)" 'centre 'small)))
```

---

## An example, slowly

Here is one slowly: plot the point negative 3.5, negative 1.5.

Start at the origin. The x-coordinate is negative 3.5, so go 3.5 to
the left. That is halfway between 3 and 4.

The y-coordinate is negative 1.5, so go 1.5 down. That is halfway
between 1 and 2.

Both coordinates are negative, so the point should be in Quadrant III,
the lower left. It is.

```figure
(define t (seconds))
(m6p2-plane4 28 24 22 4 #f)
(text 255 50 "(-3.5, -1.5)" 'centre 'small 'bold)
(define a (if (>= (said) 1) (min 1 (/ t 1.5)) 0))
(define b (if (>= (said) 2) (min 1 (/ t 1.5)) 0))
(if (> a 0) (arrow (gx 0) (gy 0) (gx (* -3.5 a)) (gy 0) 'warm 2))
(if (>= (said) 1) (text 255 76 "left 3.5" 'centre 'small))
(if (> b 0) (arrow (gx -3.5) (gy 0) (gx -3.5) (gy (* -1.5 b)) 'warm 2))
(if (>= (said) 2)
  (begin
    (text 255 94 "down 1.5" 'centre 'small)
    (plot-point -3.5 -1.5 'warm "")))
(if (>= (said) 3) (text 255 150 "Quadrant III" 'centre 'small 'bold))
```

---

## In short

To plot a point, start at the origin. Move across by the x-coordinate:
left if it is negative.

Then move up or down by the y-coordinate: down if it is negative.

Fractions and decimals land between grid lines. And a 0 puts the
point on an axis.

```figure
(m6p2-plane4 28 24 22 4 #f)
(text 255 50 "x: across" 'centre 'small 'bold)
(text 255 66 "- is left" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 255 140 "y: up, down" 'centre 'small 'bold)
    (text 255 156 "- is down" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point 1.5 -2.5 'warm "")
    (plot-point 0 1.5 'cool "")))
```
