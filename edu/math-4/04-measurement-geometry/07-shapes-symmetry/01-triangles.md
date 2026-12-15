# Right, acute and obtuse triangles

```lesson
(objective "Classify triangles by their angles as right, acute or obtuse, and find the right triangles in a set of shapes.")
(standards "4.G.A.2")
(minutes 20)
(keywords "right triangle" "acute triangle" "obtuse triangle")
```

You can sort triangles by their angles.

A **right triangle** has 1 right angle. Its other 2 angles are acute.

```figure
(m4p4-shape '(60 180 260 180 60 60) #f)
(m4p4-right 60 180 0)
(caption "A right triangle")
```

```check
(number
  (ask "How many right angles does a right triangle have?")
  (answer 1) (from "1")
  (wrong-if 2 "With 2 right angles, the other 2 sides would be parallel and never meet. A triangle has just 1.")
  (hint "Look for the small square."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 4, 4.G.A.2: recognize right triangles as a category")
```

---

## An obtuse triangle

An **obtuse triangle** has 1 obtuse angle. Its other 2 angles are acute.

```figure
(m4p4-shape '(30 180 290 180 110 110) #f)
(angle-mark 110 110 18 -139 -21)
(caption "An obtuse triangle: the top angle is obtuse")
```

```check
(choice
  (ask "A triangle has angles of 120°, 35° and 25°. What kind is it?")
  (right "obtuse" (true "120 > 90"))
  (wrong "acute" "35° and 25° are acute, but 120° is obtuse. One obtuse angle makes an obtuse triangle.")
  (wrong "right" "No angle is 90°, so it is not a right triangle.")
  (hint "Is any angle more than 90°?"))
```

---

## An acute triangle

An **acute triangle** has 3 acute angles. All of them are less than 90°.

```figure
(m4p4-shape '(60 190 260 190 180 50) 'grey)
(caption "An acute triangle: all 3 angles acute")
```

```check
(choice
  (ask "A triangle has angles of 60°, 70° and 50°. What kind is it?")
  (right "acute" (true "60 + 70 + 50 = 180"))
  (wrong "obtuse" "No angle is more than 90°. All 3 are acute.")
  (wrong "right" "No angle is 90°.")
  (hint "Is every angle less than 90°?"))
```

---

## Sort them

```figure
(define k (choice 'k '("A" "B" "C") "Triangle"))
(cond ((= k 0) (m4p4-shape '(70 190 250 190 250 60) #f) (m4p4-right 250 190 90))
      ((= k 1) (m4p4-shape '(40 190 290 190 90 130) #f))
      (else (m4p4-shape '(70 190 250 190 150 50) #f)))
```

```check
(choice
  (ask "Choose each triangle. Which one is a right triangle?")
  (right "A")
  (wrong "B" "B has a wide angle at the top: it is obtuse, not right.")
  (wrong "C" "C's angles are all narrower than a square corner: acute.")
  (hint "Look for the small square."))
```

```check
(choice
  (ask "What kind of triangle is B?")
  (right "obtuse")
  (wrong "acute" "The top angle of B is wider than a square corner: obtuse.")
  (wrong "right" "No angle of B is a square corner.")
  (hint "Compare the top angle with a square corner."))
```

---

## A worked example

```example
(example
  (problem "A triangle has angles of 90°, 45° and 45°. What kind is it?")
  (step "Look for a right angle: 90° is a right angle.")
  (step "The other 2 angles, 45° each, are acute.")
  (step (choice (ask "So it is:") (right "a right triangle")
          (wrong "an acute triangle" "An acute triangle has all 3 angles acute. This one has a 90° angle.")))
  (answer "A right triangle."))
```

---

## Practice

```check
(choice
  (ask "Cut a square corner to corner. What kind of triangles do you get?")
  (right "right triangles")
  (wrong "obtuse triangles" "Each piece keeps one square corner of the square: a right angle.")
  (wrong "acute triangles" "Each piece has a square corner, so not all its angles are acute.")
  (hint "Each piece keeps one corner of the square."))
```

```check
(choice
  (ask "Can a triangle have 2 obtuse angles?")
  (right "No: it can have at most 1.")
  (wrong "Yes: like a wide roof." "2 angles wider than square corners would open the sides away from each other, so they could not meet. A triangle has at most 1 obtuse angle.")
  (hint "Try to draw one."))
```

Name a triangle by its angles: 1 right angle makes it right, 1 obtuse angle makes it obtuse, and 3 acute angles make it acute.

# Lecture

## Three kinds of angles

You know three kinds of angles. Today you use them to sort triangles.

A right angle is a square corner. It is 90 degrees.

An acute angle is smaller than a right angle. It is less than 90
degrees.

An obtuse angle is bigger than a right angle, but it is not a
straight line.

```figure
(if (>= (said) 1)
  (begin
    (m4p4-angle 130 150 60 0 90 #f)
    (m4p4-right 130 150 0)
    (text 160 185 "right" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m4p4-angle 20 150 60 0 50 #f)
    (text 50 185 "acute" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (m4p4-angle 250 150 55 0 130 #f)
    (text 260 185 "obtuse" 'centre 'small)))
```

---

## A right triangle

A triangle has 3 angles. We name it by them.

A right triangle has 1 right angle. You can see the small square in
its corner.

Its other 2 angles are acute.

```figure
(still (m4p4-shape '(60 180 260 180 60 60) #f))
(if (>= (said) 1) (m4p4-right 60 180 0))
(if (>= (said) 2)
  (begin
    (angle-mark 260 180 26 149 180)
    (angle-mark 60 60 20 270 329)
    (text 200 90 "2 acute angles" 'centre 'small)))
(caption "a right triangle")
```

---

## An obtuse triangle

An obtuse triangle has 1 obtuse angle. Here it is the wide angle at
the top.

Its other 2 angles are acute.

```figure
(still (m4p4-shape '(30 180 290 180 110 110) #f))
(angle-mark 110 110 18 -139 -21)
(if (>= (said) 0) (text 110 90 "obtuse" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (angle-mark 30 180 30 0 41)
    (angle-mark 290 180 30 159 180)))
(caption "an obtuse triangle")
```

---

## An acute triangle

An acute triangle has 3 acute angles. Every one is less than 90
degrees.

No corner is square, and no corner is wide.

```figure
(still (m4p4-shape '(60 190 260 190 180 50) 'grey))
(if (>= (said) 0)
  (begin
    (angle-mark 60 190 26 0 49)
    (angle-mark 260 190 26 120 180)
    (angle-mark 180 50 20 229 300)))
(caption "an acute triangle: all 3 angles acute")
```

---

## Only one

Could a triangle have 2 right angles? Try it. Stand two sides up
straight, at both ends of the bottom.

They go up side by side, and they never meet. So you can not close
the triangle.

The same thing happens with 2 obtuse angles. The sides lean away from
each other. So a triangle has at most one angle that is right or
obtuse.

```figure
(define g (* 150 (clamp (/ (modulo (seconds) 5) 3) 0 1)))
(line 80 200 240 200 'ink 2)
(if (>= (said) 0)
  (begin
    (line 80 200 80 (- 200 g) 'ink 2)
    (line 240 200 240 (- 200 g) 'ink 2)
    (m4p4-right 80 200 0)
    (m4p4-right 240 200 90)))
(if (>= (said) 1) (text 160 30 "they never meet" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 228 "at most 1 right or obtuse angle" 'centre 'small))
```

---

## How to sort

To sort a triangle, look at its biggest angle.

Hold the corner of a sheet of paper in it. If the angle fits the
corner just right, it is a right angle.

If the angle is wider than the paper corner, it is obtuse. If every
angle is narrower, the triangle is acute.

```figure
(still (m4p4-shape '(40 190 290 190 90 130) #f))
(if (>= (said) 1)
  (begin
    (line 90 130 (m4p4-px 90 130 60 -129.8) (m4p4-py 90 130 60 -129.8) 'cool 4)
    (line 90 130 (m4p4-px 90 130 60 -39.8) (m4p4-py 90 130 60 -39.8) 'cool 4)
    (m4p4-right 90 130 -129.8)
    (text 90 60 "a paper corner" 'centre 'small)))
(if (>= (said) 2) (text 230 150 "wider: obtuse" 'centre 'small 'bold))
```

---

## A mistake to watch for

This triangle has 2 acute angles. Some people call it acute.

But every triangle has at least 2 acute angles! So those 2 do not
tell you much.

The angle that names it is the biggest one. Here it is obtuse, so this
is an obtuse triangle.

```figure
(still (m4p4-shape '(30 180 290 180 110 110) #f))
(angle-mark 30 180 30 0 41)
(angle-mark 290 180 30 159 180)
(if (>= (said) 0) (text 160 210 "2 acute angles" 'centre 'small))
(if (>= (said) 2)
  (begin
    (angle-mark 110 110 18 -139 -21)
    (text 110 90 "the biggest: obtuse" 'centre 'small 'bold)))
```

---

## An example, slowly

A triangle has angles of 100, 50 and 30 degrees. What kind is it?

Is there a right angle? No angle is 90 degrees.

Is there an obtuse angle? 100 is more than 90. So yes.

One obtuse angle makes it an obtuse triangle. The other two, 50 and
30, are acute, as they must be.

```figure
(still (m4p4-shape '(40 190 280 190 201.7 96.7) #f))
(angle-mark 40 190 30 0 30 "30")
(angle-mark 280 190 26 130 180 "50")
(angle-mark 201.7 96.7 16 -150 -50 "100")
(if (>= (said) 1) (text 70 36 "90? no" 'centre 'small))
(if (>= (said) 2) (text 70 84 "100 > 90: obtuse" 'centre 'small 'bold))
(if (>= (said) 3) (caption "an obtuse triangle"))
```

---

## A ladder

You can find right triangles around you. Lean a ladder on a wall.

The wall stands straight up from flat ground. The wall and the ground
make a right angle.

The wall, the ground and the ladder make a right triangle.

```figure
(still
  (line 30 200 300 200 'ink 2)
  (line 240 200 240 40 'ink 2))
(line 120 200 240 70 'warm 4)
(if (>= (said) 1) (m4p4-right 240 200 90))
(if (>= (said) 2) (m4p4-shape '(120 200 240 200 240 70) #f))
(if (>= (said) 2) (caption "a right triangle"))
```

---

## In short

Name a triangle by its biggest angle.

A right angle makes a right triangle. An obtuse angle makes an obtuse
triangle.

If all 3 angles are acute, it is an acute triangle.

```figure
(still (text 160 30 "the biggest angle" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m4p4-shape '(20 120 100 120 20 60) #f) (m4p4-right 20 120 0)
    (text 60 140 "right" 'centre 'small)
    (m4p4-shape '(120 120 210 120 145 90) #f)
    (text 165 140 "obtuse" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m4p4-shape '(225 120 305 120 270 55) #f)
    (text 265 140 "acute" 'centre 'small)))
```
