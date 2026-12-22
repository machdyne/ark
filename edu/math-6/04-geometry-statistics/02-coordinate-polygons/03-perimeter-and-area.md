# Perimeter and area in the plane

```lesson
(objective "Find the perimeter and the area of rectangles and the area of right triangles drawn in the coordinate plane from their vertices' coordinates.")
(standards "6.G.A.3" "6.G.A.1")
(minutes 25)
```

You can find the perimeter and area of a shape in the plane from its vertices' coordinates.

The rectangle with vertices (-3, 2), (4, 2), (4, -1) and (-3, -1) has:

- a length of $3 + 4 = 7$ units, from the x-coordinates;
- a width of $2 + 1 = 3$ units, from the y-coordinates.

```figure
(m6p4-plane4 20 20 20 5 1)
(rect (gx -3) (gy 2) (* 7 20) (* 3 20) 'cool)
(path (list (gx -3) (gy 2) (gx 4) (gy 2) (gx 4) (gy -1) (gx -3) (gy -1) (gx -3) (gy 2)) 'ink 2)
(text 236 70 "length 7" 'small)
(text 236 90 "width 3" 'small)
```

```check
(number
  (ask "What is the perimeter of this rectangle?")
  (answer 20) (unit "units") (from "7 + 3 + 7 + 3")
  (wrong-if 21 "21 is the area, 7 · 3. The perimeter is the distance around: add all 4 sides.")
  (wrong-if 10 "That adds only 2 sides. A rectangle has 4: 7 + 3 + 7 + 3.")
  (hint "Add all 4 sides.")
  (hint "7 + 3 + 7 + 3 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.3: use coordinates to find the length of a side; apply these techniques to real-world and mathematical problems")
```

---

## Area of the rectangle

The area is length times width.

```check
(number
  (ask "What is the area of the rectangle with length 7 and width 3?")
  (answer 21) (unit "square units") (from "7 * 3")
  (wrong-if 20 "20 is the perimeter. The area counts the unit squares inside: 7 · 3.")
  (hint "Count the squares inside, or multiply 7 · 3."))
```

---

## A right triangle

The triangle P (-2, -3), Q (3, -3), R (-2, 4) has a right angle at P.

- PQ is level: $2 + 3 = 5$ units.
- PR is upright: $3 + 4 = 7$ units.

PQ and PR meet at the right angle, so they are a base and its height.

```figure
(m6p4-plane4 20 20 20 5 1)
(poly (list (gx -2) (gy -3) (gx 3) (gy -3) (gx -2) (gy 4)) 'cool)
(path (list (gx -2) (gy -3) (gx 3) (gy -3) (gx -2) (gy 4) (gx -2) (gy -3)) 'ink 2)
(plot-point -2 -3 'ink "P")
(plot-point 3 -3 'ink "Q")
(plot-point -2 4 'ink "R")
```

```check
(number
  (ask "What is the area of triangle PQR?")
  (answer 17.5) (unit "square units") (from "(1/2) * 5 * 7")
  (wrong-if 35 "35 is 5 · 7, the rectangle around the triangle. The triangle is half.")
  (wrong-if 6 "That is half of 5 + 7. Multiply the base by the height, then take half.")
  (hint "A = (1/2) · 5 · 7"))
```

---

## A worked example

```example
(example
  (problem "Find the perimeter and the area of the square with vertices (-2, 2), (2, 2), (2, -2) and (-2, -2).")
  (step "Side from (-2, 2) to (2, 2): 2 + 2 = 4 units.")
  (step "All 4 sides of a square are 4 units.")
  (step "Perimeter: 4 + 4 + 4 + 4 = 16 units.")
  (step "Area: 4 · 4 = 16 square units.")
  (answer "Perimeter 16 units, area 16 square units: the same number, but different measures."))
```

Now one for you.

```check
(number
  (ask "A rectangle has vertices (-5, -1), (1, -1), (1, 3) and (-5, 3). What is its area?")
  (answer 24) (unit "square units") (from "(5 + 1) * (1 + 3)")
  (wrong-if 20 "20 is the perimeter, 6 + 4 + 6 + 4. The area is 6 · 4.")
  (wrong-if 16 "That uses 5 - 1 = 4 for the length. -5 and 1 are on opposite sides of the y-axis, so add: 5 + 1 = 6. Then 6 · 4 = 24.")
  (hint "Length: 5 + 1 = 6. Width: 1 + 3 = 4."))
```

---

## Practice

```check
(number
  (ask "What is the perimeter of the rectangle with vertices (-5, -1), (1, -1), (1, 3) and (-5, 3)?")
  (answer 20) (unit "units") (from "6 + 4 + 6 + 4")
  (wrong-if 24 "24 is the area. The perimeter adds the 4 sides: 6 + 4 + 6 + 4.")
  (hint "The sides are 6 and 4."))
```

```check
(number
  (ask "A right triangle has vertices (0, 0), (6, 0) and (0, -4). What is its area?")
  (answer 12) (unit "square units") (from "(1/2) * 6 * 4")
  (wrong-if 24 "24 is 6 · 4. Take half for a triangle.")
  (hint "The sides along the axes are 6 and 4 long."))
```

```check
(number
  (ask "A rectangle has vertices (-4, 5), (2, 5), (2, -3) and (-4, -3). What is its area?")
  (answer 48) (unit "square units") (from "(4 + 2) * (5 + 3)")
  (wrong-if 28 "28 is the perimeter. The area is 6 · 8.")
  (wrong-if 4 "Opposite sides of an axis add. The length is 4 + 2 = 6, and the width is 5 + 3 = 8.")
  (hint "Length 6, width 8."))
```

Find the side lengths from the coordinates, then use them for the perimeter and the area.

# Lecture

## Putting the sides together

Last time, you found the length of a side from its coordinates. Now
you put the sides together, to find the perimeter and the area.

Here is the rectangle again. Its vertices are negative 3, 2; then 4,
2; then 4, negative 1; then negative 3, negative 1.

Its top side crosses the y-axis, so it is 3 plus 4, which is 7 units
long. Its right side crosses the x-axis: 2 plus 1 is 3 units.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(if (>= (said) 1)
  (begin
    (rect (gx -3) (gy 2) 140 60 'cool)
    (path (list (gx -3) (gy 2) (gx 4) (gy 2) (gx 4) (gy -1) (gx -3) (gy -1) (gx -3) (gy 2)) 'ink 2)))
(if (>= (said) 2)
  (begin
    (text 265 60 "length 7" 'centre 'small 'bold)
    (text 265 80 "width 3" 'centre 'small 'bold)))
```

---

## Perimeter: the way around

The perimeter is the distance all the way around. Walk around the
rectangle and count the units.

Along the top is 7. Down the side is 3. Back along the bottom is 7,
and up the other side is 3.

So 7 plus 3 plus 7 plus 3 is 20. The perimeter is 20 units.

A common slip is to add only 2 sides and get 10. A rectangle has 4
sides.

```figure
(still
  (m6p4-plane4 20 20 20 5 1)
  (path (list (gx -3) (gy 2) (gx 4) (gy 2) (gx 4) (gy -1) (gx -3) (gy -1) (gx -3) (gy 2)) 'ink 2)
  (text 265 50 "walked" 'centre 'small))
(graph 20 20 200 200 -5 5 -5 5)
(define s (modulo (* 2 (seconds)) 20))
(define wx (cond ((< s 7) (+ -3 s)) ((< s 10) 4) ((< s 17) (- 4 (- s 10))) (else -3)))
(define wy (cond ((< s 7) 2) ((< s 10) (- 2 (- s 7))) ((< s 17) -1) (else (+ -1 (- s 17)))))
(circle (gx wx) (gy wy) 5 'warm)
(text 265 70 (fmt (floor s) 0) 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 130 72 "7" 'centre 'small 'bold)
    (text 130 158 "7" 'centre 'small 'bold)
    (text 208 128 "3" 'left 'small 'bold)
    (text 52 128 "3" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 265 120 "7+3+7+3" 'centre 'small)
    (text 265 142 "= 20" 'centre 'body 'bold)))
(if (>= (said) 3) (text 265 185 "not 10" 'centre 'small))
```

---

## Area: the squares inside

The area is the number of unit squares inside. Here there are 3 rows,
with 7 squares in each.

So the area is 7 times 3, which is 21 square units.

Perimeter and area are different measures. The perimeter, 20, is a
length, in units. The area, 21, counts squares, in square units.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(define k (if (>= (said) 1) 3 (min 3 (+ 1 (floor (/ (seconds) 0.8))))))
(for-range 0 k (lambda (i) (rect (gx -3) (gy (- 2 i)) 140 20 'cool)))
(for-range 0 8 (lambda (i) (line (gx (+ -3 i)) (gy 2) (gx (+ -3 i)) (gy -1) 'ink 1)))
(for-range 0 4 (lambda (j) (line (gx -3) (gy (- 2 j)) (gx 4) (gy (- 2 j)) 'ink 1)))
(path (list (gx -3) (gy 2) (gx 4) (gy 2) (gx 4) (gy -1) (gx -3) (gy -1) (gx -3) (gy 2)) 'ink 2)
(if (>= (said) 1)
  (begin
    (text 265 60 "7 · 3 = 21" 'centre 'small 'bold)
    (text 265 78 "square" 'centre 'small)
    (text 265 94 "units" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 265 140 "around: 20" 'centre 'small)
    (text 265 158 "inside: 21" 'centre 'small)))
```

---

## A right triangle

Now a right triangle. P is at negative 2, negative 3. Q is at 3,
negative 3. R is at negative 2, 4.

PQ is level. P is 2 left of the y-axis, and Q is 3 right of it. So PQ
is 2 plus 3, which is 5 units.

PR goes straight up. P is 3 below the x-axis, and R is 4 above it. So
PR is 3 plus 4, which is 7 units.

PQ and PR meet at a right angle. So they are a base and its height.

```figure
(still
  (m6p4-plane4 20 20 20 5 1)
  (poly (list (gx -2) (gy -3) (gx 3) (gy -3) (gx -2) (gy 4)) 'cool)
  (path (list (gx -2) (gy -3) (gx 3) (gy -3) (gx -2) (gy 4) (gx -2) (gy -3)) 'ink 2)
  (plot-point -2 -3 'ink "P")
  (plot-point 3 -3 'ink "Q")
  (plot-point -2 4 'ink "R"))
(graph 20 20 200 200 -5 5 -5 5)
(if (>= (said) 1) (text 265 60 "PQ: 5" 'centre 'small 'bold))
(if (>= (said) 2) (text 265 80 "PR: 7" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (m6p4-right (gx -2) (gy -3) 0)
    (text 265 115 "base and" 'centre 'small)
    (text 265 131 "height" 'centre 'small)))
```

---

## Half of a rectangle

The triangle is half of a rectangle, 5 units by 7 units. That
rectangle has an area of 35 square units.

So the triangle's area is half of 35, which is 17.5 square units.

With the formula, one half times 5 times 7 is 17.5. Do not add the
sides: half of 5 plus 7 is 6, and that is not the area.

```figure
(still
  (m6p4-plane4 20 20 20 5 1)
  (poly (list (gx -2) (gy -3) (gx 3) (gy -3) (gx -2) (gy 4)) 'cool)
  (path (list (gx -2) (gy -3) (gx 3) (gy -3) (gx -2) (gy 4) (gx -2) (gy -3)) 'ink 2)
  (frame (gx -2) (gy 4) 100 140 'ink 1)
  (text 265 60 "5 · 7 = 35" 'centre 'small))
(if (>= (said) 1) (text 265 85 "half: 17.5" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 265 120 "(1/2)·5·7" 'centre 'small)
    (text 265 140 "not 6" 'centre 'small)))
```

---

## An example, slowly

Here is one to do slowly. A square has vertices at negative 2, 2; at
2, 2; at 2, negative 2; and at negative 2, negative 2.

The top side goes from negative 2 to 2. It crosses the y-axis, so it
is 2 plus 2, which is 4 units. All 4 sides of a square are 4 units.

The perimeter is 4 plus 4 plus 4 plus 4, which is 16 units.

The area is 4 times 4, which is 16 square units.

The same number, 16, but not the same thing. One is a length around
the square. The other counts the squares inside.

```figure
(still
  (m6p4-plane4 20 20 20 5 1)
  (path (list (gx -2) (gy 2) (gx 2) (gy 2) (gx 2) (gy -2) (gx -2) (gy -2) (gx -2) (gy 2)) 'ink 2.5))
(if (>= (said) 1) (text 265 60 "side 4" 'centre 'small 'bold))
(if (>= (said) 2) (text 265 85 "around: 16" 'centre 'small))
(if (>= (said) 3) (text 265 105 "inside: 16" 'centre 'small))
(if (>= (said) 4)
  (begin
    (text 265 145 "same 16," 'centre 'small 'bold)
    (text 265 161 "different" 'centre 'small 'bold)
    (text 265 177 "measures" 'centre 'small 'bold)))
```

---

## In short

First find the side lengths from the coordinates. Add when a side
crosses an axis, and subtract when it does not.

The perimeter adds all the sides. The area of a rectangle is length
times width, in square units.

A right triangle in the plane is half of a rectangle: one half times
the base times the height.

```figure
(still (text 160 50 "sides from coordinates" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "perimeter: add all the sides" 'centre 'body)
    (text 160 130 "area: length times width" 'centre 'body)))
(if (>= (said) 2) (math 160 185 "A = (1/2)bh" 24))
```
