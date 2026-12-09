# Area of a right triangle

```lesson
(objective "Find the area of a right triangle as half of a rectangle, A = (1/2)bh, such as a right triangle whose sides at the right angle are 6 and 4 units long has an area of 12 square units.")
(standards "6.G.A.1")
(minutes 25)
```

A right triangle is half of a rectangle, so its area is half the rectangle's area.

Draw a rectangle 6 units by 4 units. A line from one corner to the opposite corner cuts it into 2 right triangles. They match exactly, so each one is half.

```figure
(poly '(70 160 220 160 70 60) 'warm)
(frame 70 60 150 100 'ink 2)
(line 70 160 220 60 'ink 2)
(m6p4-right 70 160 0)
(text 145 178 "6" 'centre 'small)
(text 62 114 "4" 'right 'small)
(caption "Two matching right triangles make a 6 by 4 rectangle.")
```

```check
(number
  (ask "The rectangle is 6 by 4. What is the area of one of the triangles?")
  (answer 12) (unit "square units") (from "(1/2) * 6 * 4")
  (wrong-if 24 "24 is the whole rectangle. The triangle is only half of it.")
  (wrong-if 5 "That is half of 6 + 4. Multiply first: 6 · 4 = 24, then take half.")
  (hint "The rectangle's area is 6 · 4.")
  (hint "Half of 24 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.1: find the area of right triangles by composing into rectangles")
```

---

## Base and height of a triangle

Any side of a triangle can be its **base**. The **height** of a triangle is the distance from the base to the opposite corner, measured at a right angle to the base.

In a right triangle, the 2 sides at the right angle meet at a right angle. So one of them is a base, and the other is its height.

```check
(choice
  (ask "A right triangle has sides of 3, 4 and 5 cm. The right angle is between the 3 cm and 4 cm sides. Which pair is a base and its height?")
  (right "3 cm and 4 cm")
  (wrong "4 cm and 5 cm" "The 5 cm side is opposite the right angle. It does not meet the 4 cm side at a right angle.")
  (wrong "3 cm and 5 cm" "The 5 cm side slants across. A height must meet its base at a right angle.")
  (hint "Which 2 sides make the right angle?"))
```

---

## The formula

The rectangle's area is $b * h$. The triangle is half of it:

$$ A = (1/2) b h $$

You can also write $A = (1/2) * b * h$.

```check
(number
  (ask "A right triangle has sides of 10 m and 7 m at its right angle. What is its area?")
  (answer 35) (unit "square m") (from "(1/2) * 10 * 7")
  (wrong-if 70 "70 is the rectangle. The triangle is half of it.")
  (wrong-if 17 "That adds the sides. Multiply them, then take half.")
  (hint "A = (1/2) · 10 · 7"))
```

---

## Which sides to use

This right triangle has sides of 3, 4 and 5 units. The long side, 5, is across from the right angle.

```figure
(m6p4-shape '(70 190 190 190 70 100) 'cool)
(m6p4-right 70 190 0)
(text 130 208 "4" 'centre 'small)
(text 62 150 "3" 'right 'small)
(text 140 140 "5" 'small)
(caption "Drawn 30 units to 1 unit")
```

```check
(number
  (ask "What is the area of this triangle?")
  (answer 6) (unit "square units") (from "(1/2) * 4 * 3")
  (wrong-if 7.5 "That uses the long side 5. It does not meet the 3 side at a right angle, so it is not a height.")
  (wrong-if 10 "That uses the long side 5. Use the 2 sides at the right angle: 4 and 3.")
  (wrong-if 12 "That is the whole rectangle, 4 · 3. Take half.")
  (hint "Use the 2 sides that make the right angle.")
  (hint "(1/2) · 4 · 3 = ?"))
```

---

## A worked example

```example
(example
  (problem "A right triangle has sides of 5 1/2 inches and 4 inches at its right angle. Find its area.")
  (step "A = (1/2) · b · h")
  (step "A = (1/2) · 5 1/2 · 4")
  (step "Take half of 4 first: (1/2) · 4 = 2.")
  (step "2 · 5 1/2 = 11")
  (answer "The area is 11 square inches."))
```

Now one for you.

```check
(number
  (ask "A right triangle has sides of 9 m and 6 m at its right angle. What is its area?")
  (answer 27) (unit "square m") (from "(1/2) * 9 * 6")
  (wrong-if 54 "54 is the rectangle. A right triangle is half of it.")
  (hint "Half of 9 · 6."))
```

---

## Practice

```check
(number
  (ask "A right triangle has sides of 2.5 cm and 3 cm at its right angle. What is its area?")
  (answer 3.75) (unit "square cm") (from "(1/2) * 2.5 * 3")
  (wrong-if 7.5 "7.5 is the rectangle, 2.5 · 3. Take half.")
  (wrong-if 2.75 "That is half of 2.5 + 3. Multiply first.")
  (hint "2.5 · 3 = 7.5"))
```

```check
(choice
  (ask "A right triangle and a rectangle have the same base and the same height. How do their areas compare?")
  (right "The triangle's area is half of the rectangle's.")
  (wrong "They are equal." "Two copies of the triangle fill the rectangle, so one copy is only half.")
  (wrong "The triangle's area is a third of the rectangle's." "Two matching triangles fill the rectangle, not three.")
  (hint "How many copies of the triangle fill the rectangle?"))
```

```check
(number
  (ask "A triangular flag is a right triangle. Its sides at the right angle are 12 inches and 8 inches. What is its area?")
  (answer 48) (unit "square in") (from "(1/2) * 12 * 8")
  (wrong-if 96 "96 is 12 · 8, the rectangle. Take half.")
  (hint "A = (1/2) · 12 · 8"))
```

A right triangle is half of a rectangle, so its area is $A = (1/2)bh$.
