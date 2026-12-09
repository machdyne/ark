# Area of other quadrilaterals

```lesson
(objective "Find the area of a rhombus and of a quadrilateral with one pair of parallel sides by cutting it into triangles and rectangles.")
(standards "6.G.A.1")
(minutes 25)
```

You can find the area of a quadrilateral by cutting it into triangles and rectangles whose areas you know.

A rhombus has 4 sides of the same length. Cut this one along the line from its left corner to its right corner. That line is 8 units long. The top and bottom corners are each 3 units from it.

```figure
(m6p4-shape '(80 120 160 60 240 120 160 180) #f)
(line 80 120 240 120 'ink 1.5)
(line 160 60 160 120 'cool 1.5)
(line 160 120 160 180 'cool 1.5)
(m6p4-right 160 120 0)
(text 120 114 "8" 'centre 'small)
(text 166 94 "3" 'small)
(text 166 156 "3" 'small)
(caption "A rhombus cut into 2 triangles")
```

Each triangle has a base of 8 and a height of 3.

```check
(number
  (ask "What is the area of the rhombus?")
  (answer 24) (unit "square units") (from "2 * ((1/2) * 8 * 3)")
  (wrong-if 12 "12 is one triangle. The rhombus is 2 of them.")
  (wrong-if 48 "That is 8 · 6, with no halves. Each triangle is half of 8 · 3.")
  (hint "One triangle: (1/2) · 8 · 3 = 12.")
  (hint "Two triangles = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.1: find the area of special quadrilaterals by decomposing into triangles and other shapes")
```

---

## One pair of parallel sides

This quadrilateral has one pair of parallel sides: the bottom, 10 units, and the top, 6 units. The height between them is 4 units.

Cut straight down from the top corners. You get a rectangle and 2 right triangles.

```figure
(m6p4-shape '(40 190 240 190 180 110 60 110) #f)
(poly '(40 190 60 190 60 110) 'warm)
(poly '(180 190 240 190 180 110) 'warm)
(line 60 110 60 190 'ink 1.5)
(line 180 110 180 190 'ink 1.5)
(text 120 102 "6" 'centre 'small)
(text 50 208 "1" 'centre 'small)
(text 120 208 "6" 'centre 'small)
(text 210 208 "3" 'centre 'small)
(text 66 154 "4" 'small)
(caption "Bottom side: 1 + 6 + 3 = 10")
```

- The rectangle is 6 by 4.
- The left triangle has a base of 1 and a height of 4.
- The right triangle has a base of 3 and a height of 4.

```check
(number
  (ask "What is the area of the whole quadrilateral?")
  (answer 32) (unit "square units") (from "6 * 4 + (1/2) * 1 * 4 + (1/2) * 3 * 4")
  (wrong-if 40 "That is 10 · 4, a whole rectangle. The 2 corners are triangles, only half filled.")
  (wrong-if 24 "24 is only the rectangle. Add the 2 triangles: 2 and 6.")
  (hint "Rectangle: 6 · 4 = 24.")
  (hint "Triangles: (1/2) · 1 · 4 = 2 and (1/2) · 3 · 4 = 6."))
```

---

## Another way to cut

Cut the same shape along a line from corner to corner instead. You get 2 triangles with the same height, 4:

- one with the bottom side, 10, as its base;
- one with the top side, 6, as its base.

```check
(number
  (ask "The triangle with base 10 has an area of 20. What is the area of the triangle with base 6 and height 4?")
  (answer 12) (unit "square units") (from "(1/2) * 6 * 4")
  (wrong-if 24 "24 is 6 · 4. A triangle is half of that.")
  (hint "A = (1/2) · 6 · 4"))
```

So the area is $20 + 12 = 32$ again. Any fair cut gives the same area.

---

## A worked example

```example
(example
  (problem "A quadrilateral has parallel sides of 8 m and 5 m, 3 m apart. Cut straight down from the top corners: the bottom splits into 1 m, 5 m and 2 m.")
  (step "Rectangle: 5 · 3 = 15")
  (step "Left triangle: (1/2) · 1 · 3 = 1.5")
  (step "Right triangle: (1/2) · 2 · 3 = 3")
  (step "Add: 15 + 1.5 + 3 = 19.5")
  (answer "The area is 19.5 square meters."))
```

Now one for you.

```check
(number
  (ask "A quadrilateral has parallel sides of 12 cm and 8 cm, 5 cm apart. The bottom splits into 1 cm, 8 cm and 3 cm. What is its area?")
  (answer 50) (unit "square cm") (from "8 * 5 + (1/2) * 1 * 5 + (1/2) * 3 * 5")
  (wrong-if 60 "60 is 12 · 5. The corners are triangles, so they count only half.")
  (wrong-if 40 "40 is only the rectangle, 8 · 5. Add the triangles: 2.5 and 7.5.")
  (hint "Rectangle: 8 · 5 = 40.")
  (hint "Triangles: (1/2) · 1 · 5 and (1/2) · 3 · 5."))
```

---

## Practice

```check
(number
  (ask "A rhombus is cut into 2 triangles along a line 10 cm long. Each triangle has a height of 2 cm. What is the area of the rhombus?")
  (answer 20) (unit "square cm") (from "2 * ((1/2) * 10 * 2)")
  (wrong-if 10 "10 is one triangle. The rhombus has 2.")
  (hint "One triangle: (1/2) · 10 · 2."))
```

```check
(choice
  (ask "Which way always works for a quadrilateral with one pair of parallel sides?")
  (right "Cut it from corner to corner into 2 triangles, find their areas and add them.")
  (wrong "Multiply the 2 parallel sides." "The 2 parallel sides are not a base and a height. Cut the shape into pieces whose areas you know.")
  (wrong "Multiply the longest side by a slanted side." "A slanted side is not a height. Area needs a height at a right angle.")
  (hint "Which pieces have areas you can find?"))
```

```check
(number
  (ask "A rhombus has sides of 5 m and a height of 4.8 m. A rhombus is a parallelogram. What is its area?")
  (answer 24) (unit "square m") (from "5 * 4.8")
  (wrong-if 25 "That uses 5 · 5. A side next to the base leans; use the height, 4.8.")
  (wrong-if 12 "That takes half. A parallelogram's area is the whole of base times height.")
  (hint "A = bh with b = 5 and h = 4.8."))
```

Cut a quadrilateral into rectangles and triangles, find each area, and add them.
