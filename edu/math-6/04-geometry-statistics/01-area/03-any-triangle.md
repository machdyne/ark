# Area of any triangle

```lesson
(objective "Find the area of any triangle as half of a parallelogram made of two copies of it, with the height inside or outside the triangle.")
(standards "6.G.A.1")
(minutes 25)
```

Two copies of any triangle make a parallelogram, so a triangle's area is half of that parallelogram's area.

This triangle has a base of 6 and a height of 4. Turn a copy of it upside down and fit it against one side.

```figure
(define c (toggle 'copy "Add the copy"))
(if c (poly '(180 170 220 90 100 90) 'cool))
(m6p4-shape '(60 170 180 170 100 90) #f)
(if c (m6p4-shape '(180 170 220 90 100 90) #f))
(line 100 90 100 170 'paper 3)
(line 100 90 100 170 'ink 1.5)
(m6p4-right 100 170 0)
(text 120 188 "base 6" 'centre 'small)
(text 106 134 "4" 'small)
(caption "Tick the box to add the turned copy.")
```

The 2 triangles make a parallelogram with base 6 and height 4. Its area is $6 * 4 = 24$ square units.

```check
(number
  (ask "What is the area of one triangle?")
  (answer 12) (unit "square units") (from "(1/2) * 6 * 4")
  (wrong-if 24 "24 is the parallelogram made of 2 triangles. One triangle is half.")
  (wrong-if 10 "That adds 6 + 4. The parallelogram's area is 6 · 4, and the triangle is half.")
  (hint "The parallelogram is 6 · 4 = 24.")
  (hint "Half of 24 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.1: find the area of triangles by composing into rectangles or decomposing into triangles and other shapes")
```

---

## The same formula for every triangle

Every triangle and its turned copy make a parallelogram with the same base and height. So for every triangle:

$$ A = (1/2) b h $$

The height is measured from the base to the opposite corner, at a right angle to the base.

```check
(number
  (ask "A triangle has a base of 8 cm and a height of 5 cm. What is its area?")
  (answer 20) (unit "square cm") (from "(1/2) * 8 * 5")
  (wrong-if 40 "40 is the parallelogram, 8 · 5. The triangle is half.")
  (wrong-if 6.5 "That is half of 8 + 5. Multiply the base by the height first.")
  (hint "A = (1/2) · 8 · 5"))
```

---

## A height outside the triangle

In this triangle, one angle is obtuse. The opposite corner hangs past the end of the base. So the height falls outside the triangle.

Extend the base with a thin line. Measure the height from the corner straight down to that line.

```figure
(m6p4-trih 80 160 170 220 90)
(text 120 188 "base 4" 'centre 'small)
(text 226 134 "height 4" 'small)
(caption "The base is extended to meet the height.")
```

The formula still works: $A = (1/2) * 4 * 4 = 8$ square units.

```check
(number
  (ask "A triangle has a base of 5 m. Its height, outside the triangle, is 6 m. What is its area?")
  (answer 15) (unit "square m") (from "(1/2) * 5 * 6")
  (wrong-if 30 "30 is 5 · 6. A triangle is half of a parallelogram, so take half.")
  (hint "A height outside the triangle is used the same way."))
```

---

## Do not use a slanted side

A slanted side is not a height, unless it meets the base at a right angle.

```check
(choice
  (ask "A triangle has a base of 10 in, slanted sides of 6 in and 8 in, and a height of 4.8 in. Which product gives its area?")
  (right "(1/2) · 10 · 4.8" (true "(1/2) * 10 * 4.8 = 24"))
  (wrong "(1/2) · 10 · 8" "8 in is a slanted side. It does not meet the base at a right angle, so it is not the height.")
  (wrong "10 · 4.8" "That is the parallelogram made of 2 copies. The triangle is half of it.")
  (wrong "(1/2) · 6 · 8 · 10" "Area uses one base and its height, not every side.")
  (hint "Use the base and the height that meets it at a right angle."))
```

---

## A worked example

```example
(example
  (problem "A triangle has a base of 9 cm and a height of 5 cm. Find its area.")
  (step "A = (1/2) · b · h")
  (step "A = (1/2) · 9 · 5")
  (step "9 · 5 = 45, and half of 45 is 22.5.")
  (answer "The area is 22.5 square cm."))
```

Now one for you.

```check
(number
  (ask "A triangle has a base of 12 ft and a height of 7 ft. What is its area?")
  (answer 42) (unit "square ft") (from "(1/2) * 12 * 7")
  (wrong-if 84 "84 is 12 · 7. Take half for a triangle.")
  (hint "Half of 12 is 6. Then 6 · 7."))
```

---

## Practice

```check
(number
  (ask "A triangle has a base of 3.2 m and a height of 2.5 m. What is its area?")
  (answer 4) (unit "square m") (from "(1/2) * 3.2 * 2.5")
  (wrong-if 8 "8 is 3.2 · 2.5. A triangle is half of that.")
  (hint "3.2 · 2.5 = 8"))
```

```check
(number
  (ask "A triangle has a base of 7 in and a height of 3 1/2 in. What is its area?")
  (answer 12.25) (unit "square in") (from "(1/2) * 7 * (7/2)")
  (wrong-if 24.5 "24.5 is 7 · 3 1/2. Take half of it.")
  (wrong-if 10.5 "That is 7 · 3 · (1/2), leaving out the half inch of the height.")
  (hint "7 · 3 1/2 = 24 1/2")
  (hint "Half of 24 1/2 = ?"))
```

```check
(choice
  (ask "Two triangles have the same base and the same height. One has its height inside, the other outside. How do their areas compare?")
  (right "They are equal.")
  (wrong "The one with the height outside is larger." "The area is (1/2)bh for both. Where the height falls does not change b or h.")
  (wrong "You cannot find the area when the height is outside." "You can: extend the base, measure the height to it, and use A = (1/2)bh.")
  (hint "What does A = (1/2)bh use?"))
```

Every triangle is half of a parallelogram, so its area is $A = (1/2)bh$, wherever its height falls.
