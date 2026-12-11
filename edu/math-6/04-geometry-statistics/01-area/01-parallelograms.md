# Area of a parallelogram

```lesson
(objective "Find the area of a parallelogram by cutting off a triangle and moving it to make a rectangle, and use A = bh with its base and height.")
(standards "6.G.A.1")
(minutes 25)
```

You can find the area of a parallelogram by turning it into a rectangle.

A parallelogram has 2 pairs of parallel sides. Any side can be its **base**. Its **height** is the distance between the base and the opposite side, measured at a right angle to the base.

```figure
(m6p4-shape '(60 180 210 180 260 80 110 80) #f)
(line 110 80 110 180 'cool 1.5)
(m6p4-right 110 180 0)
(text 135 198 "base 6" 'centre 'small)
(text 116 135 "height 4" 'small)
(caption "The line with the small square is the height.")
```

The base here is 6 units long, and the height is 4 units.

```check
(choice
  (ask "What is the height of a parallelogram?")
  (right "The distance from the base to the opposite side, at a right angle to the base")
  (wrong "The length of a slanted side"
    "A slanted side leans, so it is longer than the distance straight across. The height meets the base at a right angle.")
  (wrong "The longest side"
    "The height is not a side at all in most parallelograms. It is the straight distance between two parallel sides.")
  (hint "Look at the line with the small square at its foot."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.1: find the area of special quadrilaterals by composing into rectangles or decomposing into triangles and other shapes")
```

---

## Cut and move

Cut along the height. That cuts off a right triangle on the left. Slide the triangle to the right side.

```figure
(define m (toggle 'moved "Move it"))
(if m
    (begin
      (poly '(210 180 260 180 260 80) 'warm)
      (m6p4-shape '(110 180 260 180 260 80 110 80) #f)
      (line 210 180 260 80 'ink 1))
    (begin
      (poly '(60 180 110 180 110 80) 'warm)
      (m6p4-shape '(60 180 210 180 260 80 110 80) #f)
      (line 110 80 110 180 'cool 1.5)))
(caption "Tick the box to move the shaded triangle.")
```

The pieces now make a rectangle. It is 6 units long and 4 units wide. Nothing was added or lost, so the area stays the same.

```check
(number
  (ask "What is the area of this parallelogram, with base 6 and height 4?")
  (answer 24) (unit "square units") (from "6 * 4")
  (wrong-if 10 "That adds 6 + 4. The area of the rectangle is its length times its width.")
  (wrong-if 12 "That is half of 6 · 4. The parallelogram became a whole rectangle, so nothing is halved.")
  (hint "The rectangle is 6 by 4.")
  (hint "6 · 4 = ?"))
```

---

## The formula

Every parallelogram can be cut and moved this way. The rectangle's length is the base, and its width is the height. So:

$$ A = b * h $$

You can also write $A = bh$. Here A is the area, b the base and h the height.

```check
(number
  (ask "A parallelogram has a base of 9 feet and a height of 5 feet. What is its area?")
  (answer 45) (unit "square ft") (from "9 * 5")
  (wrong-if 14 "That adds the base and the height. Multiply them: A = bh.")
  (wrong-if 28 "28 is the perimeter of a 9 by 5 rectangle. The area is 9 · 5.")
  (hint "A = b · h"))
```

---

## The slanted side is not the height

This parallelogram has a base of 8, slanted sides of 5 and a height of 4.

```figure
(m6p4-shape '(50 170 210 170 270 90 110 90) #f)
(line 110 90 110 170 'cool 1.5)
(m6p4-right 110 170 0)
(text 130 188 "8" 'centre 'small)
(text 116 134 "4" 'small)
(text 250 134 "5" 'small)
(caption "Base 8, slanted side 5, height 4")
```

```check
(number
  (ask "What is the area of this parallelogram?")
  (answer 32) (unit "square units") (from "8 * 4")
  (wrong-if 40 "That uses the slanted side, 5. The slanted side leans, so it is longer than the height. Use the height 4.")
  (wrong-if 26 "26 is the perimeter: 8 + 5 + 8 + 5. The area is base times height.")
  (hint "Use the base and the height, the line with the small square.")
  (hint "8 · 4 = ?"))
```

---

## Any side can be the base

Turn a parallelogram so another side is at the bottom. That side is now the base, and the height is measured at a right angle to it. The shape is the same, so its area is the same.

```check
(choice
  (ask "Two parallelograms both have a base of 7 cm and a height of 3 cm. One leans much more than the other. How do their areas compare?")
  (right "They are equal: both are 21 square cm." (true "7 * 3 = 21"))
  (wrong "The one that leans more has a greater area."
    "Leaning makes the slanted sides longer, but the area is base times height. Both are 7 · 3.")
  (wrong "The one that leans more has a smaller area."
    "Cut and move each into a rectangle. Both rectangles are 7 by 3.")
  (hint "A = bh uses only the base and the height."))
```

---

## A worked example

```example
(example
  (problem "A garden bed is a parallelogram. Its base is 7.5 meters and its height is 4 meters. Find its area.")
  (step "Use A = bh.")
  (step "A = 7.5 · 4")
  (step "7.5 · 4 = 30")
  (answer "The area is 30 square meters."))
```

Now one for you.

```check
(number
  (ask "A parallelogram has a base of 12 inches and a height of 3 1/2 inches. What is its area?")
  (answer 42) (unit "square in") (from "12 * (7/2)")
  (wrong-if 36 "That leaves out the 1/2. 12 · 3 1/2 = 36 + 6.")
  (wrong-if 15.5 "That adds. Multiply the base by the height.")
  (hint "12 · 3 = 36 and 12 · 1/2 = 6."))
```

---

## Practice

```check
(number
  (ask "A parallelogram has a base of 2.5 cm and a height of 1.2 cm. What is its area?")
  (answer 3) (unit "square cm") (from "2.5 * 1.2")
  (wrong-if 3.7 "That adds 2.5 + 1.2. Multiply: A = bh.")
  (wrong-if 1.5 "That is half of the product. A parallelogram's area is the whole product.")
  (hint "2.5 · 1.2 = ?"))
```

```check
(number
  (ask "A parallelogram has a base of 10 ft, slanted sides of 3 ft and a height of 2 3/4 ft. What is its area?")
  (answer 27.5) (unit "square ft") (from "10 * (11/4)")
  (wrong-if 30 "That uses the slanted side, 3 ft. The height is 2 3/4 ft.")
  (hint "Use the base and the height, not the slanted side.")
  (hint "10 · 2 3/4 = 20 + 7 1/2"))
```

The area of a parallelogram is base times height, $A = bh$, because cutting and moving makes it a rectangle.

# Lecture

## A leaning shape

You know how to find the area of a rectangle. Count the squares, or
multiply the length by the width.

But what about this shape? It looks like a rectangle that has been
pushed over. Its sides lean.

It is a parallelogram: a shape with 2 pairs of parallel sides. How much
space does it cover?

```figure
(if (= (said) 0)
  (begin
    (grid 60 80 6 4 25)
    (text 135 200 "6 x 4 = 24" 'centre 'small 'bold))
  (begin
    (m6p4-shape '(60 180 210 180 260 80 110 80) 'grey)
    (if (>= (said) 2) (text 160 210 "2 pairs of parallel sides" 'centre 'small))))
(text 160 40 (if (= (said) 0) "a rectangle" "a parallelogram") 'centre 'body 'bold)
```

---

## Base and height

Any side can be the base. Here, the bottom side is the base. It is 6
units long.

The height is the distance straight across, from the base to the
opposite side. It meets the base at a right angle. The small square
shows the right angle.

Here, the height is 4 units.

```figure
(m6p4-shape '(60 180 210 180 260 80 110 80) #f)
(text 135 198 "base 6" 'centre 'small)
(if (>= (said) 1)
  (begin
    (line 110 80 110 180 'cool 1.5)
    (m6p4-right 110 180 0)))
(if (>= (said) 2) (text 116 135 "height 4" 'small 'bold))
```

---

## Cut and move

Here is the trick. Cut along the height. That cuts off a triangle on
the left.

Now slide the triangle over to the right side. Watch it go.

It fits exactly. The two pieces make a rectangle!

```figure
(define t (seconds))
(define f (if (>= (said) 1) (clamp (/ (- t 1) 2) 0 1) 0))
(define dx (* 150 f))
(m6p4-shape '(110 180 210 180 260 80 110 80) #f)
(poly (list (+ 60 dx) 180 (+ 110 dx) 180 (+ 110 dx) 80) 'warm)
(path (list (+ 60 dx) 180 (+ 110 dx) 180 (+ 110 dx) 80 (+ 60 dx) 180) 'ink 1.5)
(line 110 80 110 180 'cool 1.5)
(if (>= (said) 2) (text 160 215 "a rectangle, 6 by 4" 'centre 'body 'bold))
```

---

## Nothing lost

The new rectangle is 6 units long and 4 units wide. Its area is 6
times 4, which is 24 square units.

You did not add anything, and you did not lose anything. You only moved
a piece.

So the parallelogram has the same area: 24 square units.

```figure
(grid 110 80 6 4 25)
(poly '(210 180 260 180 260 80) 'warm)
(grid 110 80 6 4 25)
(if (>= (said) 0) (text 185 210 "6 x 4 = 24 square units" 'centre 'small 'bold))
(if (>= (said) 1) (text 60 60 "only moved" 'centre 'small))
(if (>= (said) 2) (text 185 40 "parallelogram: 24 too" 'centre 'body 'bold))
```

---

## The formula

Every parallelogram can be cut and moved like this. The rectangle's
length is the base. Its width is the height.

So the area is the base times the height: A equals b times h.

You can write it A equals bh. A is the area, b is the base, and h is the
height.

```figure
(m6p4-shape '(60 160 210 160 260 70 110 70) #f)
(line 110 70 110 160 'cool 1.5)
(m6p4-right 110 160 0)
(text 135 176 "b" 'centre 'body 'bold)
(text 118 120 "h" 'body 'bold)
(if (>= (said) 1) (math 160 215 "A = b * h" 24))
(if (>= (said) 2) (math 160 36 "A = bh" 24))
```

---

## The slanted side is not the height

This is the big trap. This parallelogram has a base of 8, slanted sides
of 5, and a height of 4.

Some people multiply 8 by 5 and get 40. But the slanted side leans. It
is longer than the distance straight across.

Use the height, at a right angle to the base. The area is 8 times 4,
which is 32.

```figure
(m6p4-shape '(50 170 210 170 270 90 110 90) #f)
(line 110 90 110 170 'cool 1.5)
(m6p4-right 110 170 0)
(text 130 188 "8" 'centre 'small)
(text 116 134 "4" 'small 'bold)
(text 250 134 "5" 'small)
(if (>= (said) 1) (text 160 40 "8 x 5 = 40 ?  no" 'centre 'body))
(if (>= (said) 2) (text 160 220 "8 x 4 = 32" 'centre 'big 'bold))
```

---

## Leaning does not matter

Now watch a parallelogram lean more and less. Its base stays 6, and its
height stays 4.

The slanted sides get longer and shorter. But the area never changes.

It is always 6 times 4, which is 24. Only the base and the height
count.

```figure
(define s (+ 25 (* 60 (sin (* 0.8 (seconds))))))
(m6p4-shape (list 60 180 210 180 (+ 210 s) 80 (+ 60 s) 80) 'grey)
(line 30 80 30 180 'cool 1.5)
(text 24 135 "4" 'right 'small 'bold)
(text 135 198 "6" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 40 "the slant changes" 'centre 'small))
(if (>= (said) 2) (text 160 225 "area: always 24" 'centre 'body 'bold))
```

---

## An example, slowly

A garden bed is a parallelogram. Its base is 7.5 meters. Its height is
4 meters. What is its area?

Use A equals b times h.

7.5 times 4. Think: 7 times 4 is 28, and half of 4 is 2. So it is 30.

The area is 30 square meters. Square meters, because it is an area.

```figure
(m6p4-shape '(40 160 220 160 270 70 90 70) #f)
(line 90 70 90 160 'cool 1.5)
(m6p4-right 90 160 0)
(text 130 178 "7.5 m" 'centre 'small)
(text 96 120 "4 m" 'small)
(if (>= (said) 1) (math 160 36 "A = b * h" 20))
(if (>= (said) 2) (text 160 205 "7.5 x 4 = 28 + 2 = 30" 'centre 'body))
(if (>= (said) 3) (text 160 228 "30 square meters" 'centre 'body 'bold))
```

---

## In short

Cut a triangle off a parallelogram and move it. You get a rectangle with
the same area.

So the area of a parallelogram is base times height: A equals bh.

The height is at a right angle to the base. Do not use a slanted side
in its place.

```figure
(m6p4-shape '(60 160 210 160 260 70 110 70) #f)
(line 110 70 110 160 'cool 1.5)
(m6p4-right 110 160 0)
(math 160 40 "A = bh" 24)
(if (>= (said) 2) (text 160 200 "height: at a right angle" 'centre 'small 'bold))
```
