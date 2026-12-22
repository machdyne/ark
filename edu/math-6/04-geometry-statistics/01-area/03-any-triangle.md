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

# Lecture

## Not every triangle is right

Last time, you found the area of a right triangle. It was half of a
rectangle.

But most triangles have no right angle. Look at this one. Its base is
6 units, and its top corner is 4 units above the base.

Two copies of it will not make a rectangle. But they always make a
parallelogram.

```figure
(if (= (said) 0)
  (begin
    (frame 60 90 120 80 'grey 1)
    (m6p4-shape '(60 170 180 170 60 90) 'warm)
    (m6p4-right 60 170 0))
  (begin
    (m6p4-shape '(60 170 180 170 100 90) 'warm)
    (line 100 90 100 170 'ink 1.5)
    (m6p4-right 100 170 0)
    (text 120 188 "base 6" 'centre 'small)
    (text 106 134 "4" 'small 'bold)))
(if (>= (said) 2) (text 160 40 "two copies: a parallelogram" 'centre 'body 'bold))
```

---

## Two copies

Make a copy of the triangle. Turn it half way round, and fit it
against the slanted side on the right.

The two triangles fit together with no gap. Together they make a
parallelogram.

The parallelogram has the same base as the triangle, 6, and the same
height, 4.

```figure
(still (m6p4-shape '(60 170 180 170 100 90) 'warm))
(define f (if (>= (said) 1) 1 (clamp (/ (- (seconds) 1) 3) 0 1)))
(define c (cos (* pi f)))
(define s (sin (* pi f)))
(define (rx x y) (+ 140 (- (* c (- x 140)) (* s (- y 130)))))
(define (ry x y) (+ 130 (+ (* s (- x 140)) (* c (- y 130)))))
(define pts (list (rx 60 170) (ry 60 170) (rx 180 170) (ry 180 170) (rx 100 90) (ry 100 90)))
(poly pts 'cool)
(path (append pts (list (rx 60 170) (ry 60 170))) 'ink 2)
(if (>= (said) 1) (text 160 40 "a parallelogram" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (line 100 90 100 170 'ink 1.5)
    (m6p4-right 100 170 0)
    (text 120 188 "base 6" 'centre 'small)
    (text 106 134 "4" 'small 'bold)))
```

---

## Half of the parallelogram

You know the area of a parallelogram: base times height. Here that is
6 times 4, which is 24 square units.

The parallelogram is made of 2 matching triangles. So one triangle is
half of it.

Half of 24 is 12. The triangle's area is 12 square units.

```figure
(still
  (m6p4-shape '(180 170 220 90 100 90) 'cool)
  (m6p4-shape '(60 170 180 170 100 90) 'warm)
  (text 120 186 "6" 'centre 'small 'bold)
  (text 106 134 "4" 'small 'bold)
  (text 160 40 "6 · 4 = 24 square units" 'centre 'body))
(if (>= (said) 1) (text 160 64 "2 matching triangles" 'centre 'small))
(if (>= (said) 2) (text 160 210 "half of 24 = 12 square units" 'centre 'body 'bold))
```

---

## The formula

Every triangle and its turned copy make a parallelogram with the same
base and height. So every triangle has the same formula.

A equals one half times b times h. It is the same formula as for a
right triangle.

The height goes from the base to the opposite corner. It meets the
base at a right angle.

```figure
(still (text 160 40 "every triangle: half a parallelogram" 'centre 'small 'bold))
(if (>= (said) 1) (math 160 90 "A = (1/2)bh" 28))
(if (>= (said) 2)
  (begin
    (m6p4-trih 150 270 200 190 130)
    (text 145 170 "at a right angle" 'right 'small)
    (text 210 214 "base" 'centre 'small)))
```

---

## Slide the top corner

Now slide the top corner along a line parallel to the base. The base
stays 6, and the height stays 4.

The triangle changes shape. But its area stays 12 square units the
whole time.

Watch what happens past the end of the base. The corner hangs over,
and the height falls outside the triangle.

```figure
(still
  (line 40 90 290 90 'grey 1)
  (text 160 190 "base 6" 'centre 'small))
(define px (+ 170 (* 110 (sin (* 0.6 (seconds))))))
(m6p4-trih 100 220 170 px 90)
(text (+ px 6) 134 "4" 'small 'bold)
(if (>= (said) 1) (text 160 40 "area: 12 square units" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 214 "past the end: the height is outside" 'centre 'small))
```

---

## A height outside

Here is a triangle with an obtuse angle. Its base is 4 units. The top
corner hangs past the end of the base.

To find the height, extend the base with a thin line. Then go straight
down from the corner to that line. The height is 4.

The formula still works. One half times 4 times 4 is 8 square units.

Why? Its turned copy still makes a parallelogram with base 4 and
height 4. That is 16, and half of 16 is 8.

```figure
(if (>= (said) 3)
  (begin
    (poly '(300 90 220 90 160 170) 'cool)
    (path '(300 90 220 90 160 170 300 90) 'ink 2)
    (text 160 214 "parallelogram: 4 · 4 = 16, half is 8" 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (m6p4-trih 80 160 170 220 90)
    (text 226 134 "height 4" 'small))
  (path '(80 170 160 170 220 90 80 170) 'ink 2))
(text 120 188 "base 4" 'centre 'small)
(if (>= (said) 2) (math 120 55 "(1/2) * 4 * 4 = 8"))
```

---

## A slanted side is not the height

Here is a trap. This triangle has a base of 8, a height of 4, and a
slanted side of 5.

The slanted side does not meet the base at a right angle. So it is
not the height.

The area is one half times 8 times 4, which is 16 square units. Using
the 5 gives 20, which is too much.

```figure
(still
  (m6p4-trih 70 230 170 130 90)
  (text 150 188 "8" 'centre 'small 'bold)
  (text 136 134 "4" 'small 'bold)
  (text 92 128 "5" 'right 'small 'bold))
(if (>= (said) 1)
  (begin
    (line 70 170 130 90 'bad 3)
    (text 90 70 "slanted: not h" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "(1/2) · 8 · 4 = 16, not 20" 'centre 'small 'bold))
```

---

## An example, slowly

A sail is a triangle. Its base is 3 meters, and its height is 5
meters. How much cloth does it need?

Use A equals one half times b times h. That is one half, times 3,
times 5.

3 times 5 is 15. Half of 15 is 7.5.

So the sail needs 7.5 square meters of cloth. Square meters, because
it is an area.

```figure
(still
  (m6p4-trih 100 160 170 110 70)
  (text 130 188 "3 m" 'centre 'small)
  (text 114 125 "5 m" 'small))
(if (>= (said) 1) (math 230 90 "A = (1/2)bh"))
(if (>= (said) 2)
  (begin
    (text 230 130 "3 · 5 = 15" 'centre 'small)
    (text 230 150 "half: 7.5" 'centre 'small)))
(if (>= (said) 3) (text 160 214 "7.5 square meters" 'centre 'body 'bold))
```

---

## In short

Two copies of any triangle make a parallelogram. So a triangle's area
is half of that parallelogram's.

A equals one half times b times h, for every triangle.

The height meets the base at a right angle. It can fall inside the
triangle or outside it. And a slanted side is not the height.

```figure
(still
  (m6p4-shape '(180 170 220 90 100 90) 'cool)
  (m6p4-shape '(60 170 180 170 100 90) 'warm))
(if (>= (said) 1) (math 160 55 "A = (1/2)bh" 24))
(if (>= (said) 2) (text 160 205 "height: inside or outside" 'centre 'small 'bold))
```
