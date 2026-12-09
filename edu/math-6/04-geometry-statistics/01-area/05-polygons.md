# Area of composite figures

```lesson
(objective "Find the area of a composite figure by cutting it into rectangles and triangles, or by subtracting a part from a larger rectangle.")
(standards "6.G.A.1")
(minutes 25)
(keywords "composite figure")
```

You can find the area of a shape made of pieces by finding the area of each piece.

A **composite figure** is a shape made of simpler shapes, such as rectangles and triangles. The corners of a polygon are its vertices.

This composite figure is a rectangle 8 by 5 with a triangle on top. The triangle has a base of 8 and a height of 3.

```figure
(m6p4-shape '(70 200 230 200 230 100 150 40 70 100) #f)
(line 70 100 230 100 'ink 1)
(line 150 40 150 100 'cool 1.5)
(m6p4-right 150 100 0)
(text 150 216 "8" 'centre 'small)
(text 238 154 "5" 'small)
(text 156 80 "3" 'small)
(caption "A rectangle and a triangle")
```

```check
(number
  (ask "What is the area of the whole figure?")
  (answer 52) (unit "square units") (from "8 * 5 + (1/2) * 8 * 3")
  (wrong-if 64 "That counts the triangle as 8 · 3. A triangle is half of that: 12.")
  (wrong-if 40 "40 is only the rectangle. Add the triangle on top.")
  (hint "Rectangle: 8 · 5 = 40.")
  (hint "Triangle: (1/2) · 8 · 3 = 12."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.1: find the area of polygons by composing into rectangles or decomposing into triangles and other shapes")
```

---

## Subtract a part

Sometimes it is easier to start with a big rectangle and take a part away.

This figure is a rectangle 10 by 6 with a 4 by 3 corner cut out.

```figure
(m6p4-shape '(60 60 180 60 180 120 260 120 260 180 60 180) #f)
(path '(180 60 260 60 260 120) 'cool 1.5)
(text 160 196 "10" 'centre 'small)
(text 52 124 "6" 'right 'small)
(text 220 54 "4" 'centre 'small)
(text 268 94 "3" 'small)
(caption "The 4 by 3 corner at the top right is cut out.")
```

```check
(number
  (ask "What is the area of the figure?")
  (answer 48) (unit "square units") (from "10 * 6 - 4 * 3")
  (wrong-if 60 "60 is the whole rectangle. Take away the cut-out corner, 4 · 3.")
  (wrong-if 72 "That adds the corner. It was cut out, so subtract it.")
  (hint "Big rectangle: 10 · 6 = 60.")
  (hint "60 - 12 = ?"))
```

---

## Two ways, one area

You can also cut the same figure into 2 rectangles:

- the bottom strip, 10 by 3;
- the top left part, 6 by 3.

$10 * 3 + 6 * 3 = 30 + 18 = 48$, the same as before.

```check
(choice
  (several)
  (ask "Which ways give the area of a composite figure? Choose all that are right.")
  (right "Cut it into rectangles and triangles, and add their areas.")
  (right "Find a bigger rectangle around it, and subtract the parts that are not in the figure.")
  (wrong "Multiply its 2 longest sides." "That gives the area of a rectangle, but a composite figure is not one rectangle. Find the pieces.")
  (wrong "Add the lengths of all its sides." "That gives the perimeter, the distance around. Area counts square units inside.")
  (hint "Area is the sum of the areas of the pieces."))
```

---

## A worked example

```example
(example
  (problem "A shape is a 6 by 4 rectangle with a right triangle cut off one corner. The triangle's sides at the right angle are 2 and 2. Find the area.")
  (step "Rectangle: 6 · 4 = 24")
  (step "Cut-off triangle: (1/2) · 2 · 2 = 2")
  (step "Subtract: 24 - 2 = 22")
  (answer "The area is 22 square units."))
```

Now one for you.

```check
(number
  (ask "A flag shape is a 5 by 4 rectangle with a triangle on one end. The triangle has a base of 4 and a height of 3. What is the area?")
  (answer 26) (unit "square units") (from "5 * 4 + (1/2) * 4 * 3")
  (wrong-if 32 "That counts the triangle as 4 · 3. Take half: 6.")
  (wrong-if 20 "20 is only the rectangle. Add the triangle.")
  (hint "Rectangle 20, triangle (1/2) · 4 · 3."))
```

---

## Practice

```check
(number
  (ask "A yard is a 12 m by 8 m rectangle. A 3 m by 2 m shed stands in it. What is the area of the yard without the shed?")
  (answer 90) (unit "square m") (from "12 * 8 - 3 * 2")
  (wrong-if 96 "96 is the whole yard. Take away the shed.")
  (wrong-if 102 "That adds the shed. The shed covers part of the yard, so subtract it.")
  (hint "12 · 8 - 3 · 2 = ?"))
```

```check
(number
  (ask "An L-shaped room is cut into 2 rectangles: 7 ft by 4 ft and 3 ft by 5 ft. What is the area of the room?")
  (answer 43) (unit "square ft") (from "7 * 4 + 3 * 5")
  (wrong-if 19 "That adds all 4 lengths. Find each rectangle's area, then add.")
  (hint "7 · 4 = 28 and 3 · 5 = 15."))
```

```check
(number
  (ask "A figure is a 9 by 6 rectangle with a triangle cut out. The triangle has a base of 4 and a height of 3. What is the area left?")
  (answer 48) (unit "square units") (from "9 * 6 - (1/2) * 4 * 3")
  (wrong-if 42 "That takes away 4 · 3. The cut-out triangle is half of that: 6.")
  (wrong-if 60 "That adds the triangle. It was cut out, so subtract it.")
  (hint "54 - (1/2) · 4 · 3 = ?"))
```

To find the area of a composite figure, add the areas of its pieces, or subtract the missing parts from a bigger shape.
