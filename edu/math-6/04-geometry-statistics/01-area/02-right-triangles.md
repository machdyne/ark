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
(line 70 60 220 160 'ink 2)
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

# Lecture

## Cut a rectangle

Last time, you cut a triangle off a parallelogram and moved it to make
a rectangle. Now you use a rectangle to find the area of a triangle.

Draw a rectangle 6 units by 4 units. Then draw a line from one corner
to the opposite corner.

The line cuts the rectangle into 2 right triangles. Each one has a
right angle, where two sides of the rectangle meet.

```figure
(still
  (frame 85 60 150 100 'ink 2)
  (text 160 180 "6" 'centre 'small 'bold)
  (text 75 115 "4" 'right 'small 'bold))
(if (>= (said) 2)
  (begin
    (m6p4-shape '(85 60 85 160 235 160) 'warm)
    (m6p4-right 85 160 0)
    (m6p4-right 235 60 180)
    (text 160 205 "2 right triangles" 'centre 'small 'bold)))
(if (>= (said) 1) (line 85 60 235 160 'ink 2))
```

---

## They match

Are the 2 triangles the same size? Turn the top one half way round, and
watch.

It lands exactly on the bottom one. They match, so each triangle is
exactly half of the rectangle.

```figure
(still (m6p4-shape '(85 60 85 160 235 160) 'warm))
(define f (if (>= (said) 1) 1 (clamp (/ (- (seconds) 1) 3) 0 1)))
(define a (* pi f))
(define c (cos a))
(define s (sin a))
(define (px x y) (+ 160 (- (* c x) (* s y))))
(define (py x y) (+ 110 (+ (* s x) (* c y))))
(path (list (px -75 -50) (py -75 -50) (px 75 -50) (py 75 -50)
            (px 75 50) (py 75 50) (px -75 -50) (py -75 -50)) 'ink 2)
(if (>= (said) 1) (text 160 212 "each one: half" 'centre 'body 'bold))
```

---

## Half the area

The rectangle's area is 6 times 4, which is 24 square units.

The triangle is half of that. Half of 24 is 12. So the right triangle
has an area of 12 square units.

```figure
(still
  (m6p4-shape '(85 60 85 160 235 160) 'warm)
  (grid 85 60 6 4 25)
  (line 85 60 235 160 'ink 2))
(text 160 185 "rectangle: 24 square units" 'centre 'small)
(if (>= (said) 1) (text 160 207 "triangle: 12 square units" 'centre 'small 'bold))
```

---

## Base and height

A triangle has a base and a height, too. Any side of a triangle can be
its base.

The height is the distance from the base to the opposite corner. It is
measured at a right angle to the base.

In a right triangle, the 2 sides at the right angle already meet at a
right angle. So one of them is the base, and the other is its height.

```figure
(still
  (m6p4-shape '(85 60 85 160 235 160) #f)
  (m6p4-right 85 160 0)
  (text 160 180 "base 6" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 85 60 85 160 'cool 3)
    (text 77 115 "height 4" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 207 "the sides at the right angle: b and h" 'centre 'small 'bold))
```

---

## The formula

The rectangle's area is base times height: b times h. The triangle is
half of it.

So the area of a right triangle is: A equals one half times b times h.

For the 6 by 4 triangle, that is one half times 6 times 4. That gives
12 square units, as before.

```figure
(still
  (text 160 40 "rectangle" 'centre 'small)
  (math 160 62 "b * h"))
(if (>= (said) 1) (math 160 110 "A = (1/2)bh" 28))
(if (>= (said) 2) (math 160 165 "(1/2) * 6 * 4 = 12"))
```

---

## Not the long side

This right triangle has sides of 3, 4 and 5 units. The long side, 5,
is across from the right angle.

The long side slants. It does not meet the other sides at a right
angle, so it is not a height.

Use the 2 sides at the right angle: one half times 4 times 3, which is
6 square units. Answers like 7.5 or 10 come from using the 5.

```figure
(still
  (m6p4-shape '(70 190 190 190 70 100) 'cool)
  (m6p4-right 70 190 0)
  (text 130 208 "4" 'centre 'small 'bold)
  (text 62 150 "3" 'right 'small 'bold)
  (text 140 140 "5" 'small 'bold))
(if (>= (said) 1) (text 240 110 "5: it slants" 'centre 'small))
(if (>= (said) 2)
  (begin
    (math 160 50 "(1/2) * 4 * 3 = 6")
    (text 240 150 "not 7.5, not 10" 'centre 'small)))
```

---

## Multiply, then halve

Two other slips are common. One is to forget the half. For the 6 by 4
triangle, 24 is the whole rectangle, not the triangle.

The other is to add the sides. Half of 6 plus 4 is 5, but that is not
the area. Multiply first, then take half.

```figure
(still (text 160 50 "a 6 by 4 right triangle" 'centre 'body 'bold))
(text 160 95 "24: the whole rectangle" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 130 "5: half of 6 + 4" 'centre 'body)
    (text 160 185 "12 square units" 'centre 'big 'bold)))
```

---

## An example, slowly

A right triangle has sides of 5 and a half inches and 4 inches at its
right angle. What is its area?

Use A equals one half times b times h. That is one half, times 5 and a
half, times 4.

You can multiply in any order. So take half of 4 first: that is 2.

Then 2 times 5 and a half is 11. So the area is 11 square inches.

```figure
(still
  (m6p4-shape '(60 70 60 150 170 150) #f)
  (m6p4-right 60 150 0)
  (text 115 168 "5 1/2 in" 'centre 'small)
  (text 52 112 "4 in" 'right 'small))
(if (>= (said) 1) (math 245 90 "A = (1/2)bh" 18))
(if (>= (said) 2) (text 245 130 "half of 4 = 2" 'centre 'small))
(if (>= (said) 3) (text 160 205 "2 times 5 1/2 = 11 square inches" 'centre 'small 'bold))
```

---

## A flag

Right triangles are all around: flags, ramps, sails and the ends of
roofs. Say a flag is a right triangle, with sides of 12 inches and 8
inches at its right angle.

The cloth it needs is one half times 12 times 8. 12 times 8 is 96, and
half of 96 is 48 square inches.

```figure
(still
  (line 70 40 70 190 'ink 3)
  (m6p4-shape '(72 50 252 50 72 170) 'warm)
  (m6p4-right 72 50 270)
  (text 162 40 "12 in" 'centre 'small)
  (text 62 115 "8 in" 'right 'small))
(if (>= (said) 1) (text 160 207 "half of 96 = 48 square inches" 'centre 'small 'bold))
```

---

## In short

A right triangle is half of a rectangle with the same base and height.

So its area is A equals one half times b times h, using the 2 sides at
the right angle.

Multiply them, then take half. And leave the long, slanted side out.

```figure
(still
  (text 160 40 "half of a rectangle" 'centre 'body 'bold)
  (frame 85 60 150 100 'grey 1)
  (m6p4-shape '(85 60 85 160 235 160) 'warm)
  (m6p4-right 85 160 0))
(if (>= (said) 1) (math 160 192 "A = (1/2)bh" 24))
```
