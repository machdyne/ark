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
