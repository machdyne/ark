# Properties of quadrilaterals

```lesson
(objective "List the properties of parallelograms, rectangles, rhombuses and squares: parallel sides, sides of the same length and right angles.")
(standards "5.G.B.3")
(minutes 25)
```

You can describe each kind of quadrilateral by its sides and angles.

A parallelogram has 2 pairs of parallel sides: top and bottom, left and right. The arrows mark the top and bottom pair. Its opposite sides are also the same length.

```figure
(m5p4-shape '(60 180 200 180 250 90 110 90) #f)
(m5p4-par 60 180 200 180) (m5p4-par 110 90 250 90)
(m5p4-tick 60 180 110 90 2) (m5p4-tick 200 180 250 90 2)
(caption "A parallelogram")
```

```check
(number
  (ask "How many pairs of parallel sides does a parallelogram have?")
  (answer 2) (unit "pairs") (from "2")
  (wrong-if 1 "Both pairs of opposite sides are parallel: top and bottom, and left and right.")
  (hint "Look at the opposite sides."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.G.B.3: attributes belonging to a category of two-dimensional figures belong to all subcategories of that category")
```

---

## A rectangle

A rectangle has 4 right angles. Its opposite sides are parallel too, so it is a parallelogram.

```figure
(m5p4-shape '(70 180 250 180 250 90 70 90) #f)
(m5p4-right 70 180 0) (m5p4-right 250 180 90) (m5p4-right 250 90 180) (m5p4-right 70 90 270)
(caption "A rectangle: 4 right angles")
```

```check
(number
  (ask "How many right angles does a rectangle have?")
  (answer 4) (unit "right angles") (from "4")
  (wrong-if 2 "Every corner of a rectangle is a right angle: all 4.")
  (hint "Look at each corner."))
```

---

## A rhombus

A rhombus has 4 sides of the same length. Its opposite sides are parallel, so it is a parallelogram too.

```figure
(m5p4-shape '(60 180 180 180 240 76.08 120 76.08) #f)
(m5p4-tick 60 180 180 180 1) (m5p4-tick 180 180 240 76.08 1)
(m5p4-tick 240 76.08 120 76.08 1) (m5p4-tick 120 76.08 60 180 1)
(caption "A rhombus: 4 sides the same length")
```

```check
(choice
  (ask "A rhombus has one side 5 cm long. What do you know about its other sides?")
  (right "They are 5 cm long too.")
  (wrong "Only the opposite side is 5 cm." "That is true of any parallelogram. A rhombus has all 4 sides the same length.")
  (wrong "Nothing: they can be any length." "A rhombus has 4 sides of the same length, so all are 5 cm.")
  (hint "A rhombus: 4 sides the same."))
```

---

## A square

A square has 4 right angles and 4 sides of the same length.

```figure
(m5p4-shape '(110 180 210 180 210 80 110 80) #f)
(m5p4-right 110 180 0) (m5p4-right 210 180 90) (m5p4-right 210 80 180) (m5p4-right 110 80 270)
(m5p4-tick 110 180 210 180 1) (m5p4-tick 210 180 210 80 1) (m5p4-tick 210 80 110 80 1) (m5p4-tick 110 80 110 180 1)
(caption "A square: 4 right angles, 4 sides the same")
```

- parallelogram: 2 pairs of parallel sides
- rectangle: a parallelogram with 4 right angles
- rhombus: a parallelogram with 4 sides the same
- square: 4 right angles and 4 sides the same

```check
(choice
  (ask "Which has all three: 2 pairs of parallel sides, 4 right angles and 4 sides the same?")
  (right "a square")
  (wrong "a rectangle" "A rectangle has 4 right angles, but its sides need not all be the same length.")
  (wrong "a rhombus" "A rhombus has 4 sides the same, but its angles need not be right angles.")
  (hint "Look at the last line of the list."))
```

---

## A worked example

```example
(example
  (problem "A quadrilateral has 2 pairs of parallel sides, 4 right angles, and sides of 3 cm and 7 cm. What is it?")
  (step "2 pairs of parallel sides: a parallelogram.")
  (step "4 right angles: a rectangle.")
  (step (choice (ask "Is it a square?") (right "No: its sides are not all the same length.")
          (wrong "Yes: it has 4 right angles." "A square also needs 4 sides the same. 3 cm and 7 cm differ.")))
  (answer "A rectangle that is not a square."))
```

---

## Practice

```check
(choice
  (ask "A quadrilateral has 4 sides of 6 cm but no right angles. What is it?")
  (right "a rhombus")
  (wrong "a square" "A square needs 4 right angles too. With none, it is a rhombus that is not a square.")
  (wrong "a rectangle" "A rectangle needs 4 right angles.")
  (hint "4 sides the same, no right angles."))
```

```check
(number
  (ask "A rectangle has sides of 8 cm and 3 cm. What is its perimeter, in cm?")
  (answer 22) (unit "cm") (from "8 + 3 + 8 + 3")
  (wrong-if 11 "That is 2 sides. Opposite sides are the same length: 8 + 3 + 8 + 3.")
  (hint "Opposite sides of a rectangle are the same length."))
```

Parallelograms have 2 pairs of parallel sides; rectangles add 4 right angles, rhombuses 4 equal sides, and squares have both.

# Lecture

## Four sides now

Last time, you named triangles in two ways, by their angles and by their
sides. Now the shapes have four sides: quadrilaterals.

To tell quadrilaterals apart, look at three things.

Are any sides parallel? Are any sides the same length? Are any angles
right angles?

```figure
(still (m5p4-shape '(40 170 140 170 150 90 60 100) #f))
(text 95 200 "a quadrilateral" 'centre 'small)
(if (>= (said) 2)
  (begin
    (text 230 90 "parallel sides?" 'centre 'small 'bold)
    (text 230 120 "same lengths?" 'centre 'small 'bold)
    (text 230 150 "right angles?" 'centre 'small 'bold)))
```

---

## A parallelogram

A parallelogram has two pairs of parallel sides. Parallel sides go the
same way, and they never meet.

The top and the bottom are one pair. The left and the right sides are
the other pair.

Its opposite sides are also the same length. The tick marks show
sides of the same length.

```figure
(still (m5p4-shape '(60 180 200 180 250 90 110 90) #f))
(m5p4-par 60 180 200 180)
(m5p4-par 110 90 250 90)
(if (>= (said) 1)
  (begin
    (line 60 180 110 90 'warm 3)
    (line 200 180 250 90 'warm 3)))
(if (>= (said) 2)
  (begin
    (m5p4-tick 60 180 110 90 2)
    (m5p4-tick 200 180 250 90 2)
    (m5p4-tick 60 180 200 180 1)
    (m5p4-tick 110 90 250 90 1)))
(text 160 40 "2 pairs of parallel sides" 'centre 'body 'bold)
```

---

## A rectangle

Now stand a parallelogram up straight. Watch its corners.

When every corner is a right angle, it is a rectangle.

A rectangle still has two pairs of parallel sides. So every rectangle is
a parallelogram too.

```figure
(define s (if (= (said) 0) (* 50 (- 1 (clamp (/ (modulo (seconds) 4) 2.5) 0 1))) 0))
(m5p4-shape (list 70 180 220 180 (+ 220 s) 90 (+ 70 s) 90) #f)
(if (>= (said) 1)
  (begin
    (m5p4-right 70 180 0) (m5p4-right 220 180 90)
    (m5p4-right 220 90 180) (m5p4-right 70 90 270)
    (text 160 40 "4 right angles" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (m5p4-par 70 180 220 180)
    (m5p4-par 70 90 220 90)
    (text 160 210 "still a parallelogram" 'centre 'body)))
```

---

## A rhombus

A rhombus has four sides of the same length. One tick on every side
shows it.

Its opposite sides are parallel, so a rhombus is a parallelogram too.

But its angles do not have to be right angles. It can lean, and it is
still a rhombus.

```figure
(define a (deg->rad (if (>= (said) 2) (+ 62 (* 12 (sin (seconds)))) 60)))
(define cx (* 110 (cos a)))
(define cy (* 110 (sin a)))
(define pts (list 90 180 200 180 (+ 200 cx) (- 180 cy) (+ 90 cx) (- 180 cy)))
(m5p4-shape pts #f)
(m5p4-tick 90 180 200 180 1)
(m5p4-tick 200 180 (+ 200 cx) (- 180 cy) 1)
(m5p4-tick (+ 200 cx) (- 180 cy) (+ 90 cx) (- 180 cy) 1)
(m5p4-tick (+ 90 cx) (- 180 cy) 90 180 1)
(text 160 40 "4 sides the same length" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 210 "opposite sides parallel" 'centre 'body))
```

---

## A square

A square has four right angles. So it is a rectangle.

It also has four sides of the same length. So it is a rhombus, too.

A square has everything on the list: parallel sides, equal sides and
right angles.

```figure
(still (m5p4-shape '(110 185 210 185 210 85 110 85) #f))
(m5p4-right 110 185 0) (m5p4-right 210 185 90)
(m5p4-right 210 85 180) (m5p4-right 110 85 270)
(text 160 40 "4 right angles: a rectangle" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (m5p4-tick 110 185 210 185 1) (m5p4-tick 210 185 210 85 1)
    (m5p4-tick 210 85 110 85 1) (m5p4-tick 110 85 110 185 1)
    (text 160 62 "4 sides the same: a rhombus" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 210 "everything on the list" 'centre 'body 'bold))
```

---

## All four together

Here are all four in one table. Every one has two pairs of parallel
sides.

A rectangle adds four right angles. A rhombus adds four sides of the
same length.

A square has both. A dash means the shape does not need that property.

```figure
(still
  (text 150 40 "parallel" 'centre 'small) (text 150 54 "pairs" 'centre 'small)
  (text 210 40 "same" 'centre 'small) (text 210 54 "length" 'centre 'small)
  (text 265 40 "right" 'centre 'small) (text 265 54 "angles" 'centre 'small)
  (for-range 0 4
    (lambda (r)
      (let ((y (+ 90 (* 28 r))) (row (list-ref '(("parallelogram" "2" "opposite" "-") ("rectangle" "2" "opposite" "4") ("rhombus" "2" "all 4" "-") ("square" "2" "all 4" "4")) r)))
        (text 25 y (car row) 'left 'small 'bold)
        (text 150 y (cadr row) 'centre 'small)
        (text 210 y (caddr row) 'centre 'small)
        (text 265 y (list-ref row 3) 'centre 'small)))))
(if (= (said) 0) (frame 130 74 40 108 'ink 2))
(if (= (said) 1)
  (begin
    (frame 238 103 54 20 'ink 2)
    (frame 180 131 60 20 'ink 2)))
(if (>= (said) 2)
  (begin
    (frame 20 159 276 20 'ink 2)
    (text 160 205 "-: not needed" 'centre 'small)))
```

---

## Not needed is not never

A common slip is to read a dash as never. A rectangle does not need four
sides of the same length. But it can have them.

Then it is a square. In the same way, a rhombus can have four right
angles. Then it is a square, too.

So a square is a special rectangle, and a special rhombus.

```figure
(define a (deg->rad (cond ((= (said) 0) 60) ((= (said) 1) (+ 75 (* 15 (sin (seconds))))) (else 90))))
(define cx (* 80 (cos a)))
(define cy (* 80 (sin a)))
(m5p4-shape (list 40 180 120 180 (+ 120 cx) (- 180 cy) (+ 40 cx) (- 180 cy)) #f)
(text 90 205 "a rhombus" 'centre 'small)
(define w (if (>= (said) 1) 80 (+ 100 (* 20 (sin (seconds))))))
(m5p4-shape (list 170 180 (+ 170 w) 180 (+ 170 w) 100 170 100) #f)
(text 210 205 "a rectangle" 'centre 'small)
(text 160 40 (if (>= (said) 2) "a square is both" "need not, but can") 'centre 'body 'bold)
```

---

## One example, slowly

A tile has four sides, each ten centimeters long. Two of its angles are
sixty degrees, and two are one hundred twenty. What is it?

First the sides. All four are the same length, so it is a rhombus. That
makes it a parallelogram too.

Then the angles. None of them is a right angle. So it is not a
rectangle, and not a square.

It is a rhombus that is not a square.

```figure
(still
  (m5p4-shape '(60 180 160 180 210 93.4 110 93.4) #f)
  (text 85 174 "60" 'centre 'small)
  (text 150 172 "120" 'right 'small))
(if (>= (said) 1)
  (begin
    (m5p4-tick 60 180 160 180 1) (m5p4-tick 160 180 210 93.4 1)
    (m5p4-tick 210 93.4 110 93.4 1) (m5p4-tick 110 93.4 60 180 1)
    (text 265 100 "10 cm" 'centre 'small)
    (text 265 120 "each side" 'centre 'small)))
(if (>= (said) 2) (text 265 150 "no right angle" 'centre 'small))
(if (>= (said) 3) (text 160 40 "a rhombus, not a square" 'centre 'body 'bold))
```

---

## In short

A parallelogram has two pairs of parallel sides, and its opposite sides
are the same length.

A rectangle is a parallelogram with four right angles. A rhombus is a
parallelogram with four sides of the same length.

A square has four right angles and four sides of the same length. Next,
you will sort some yourself.

```figure
(still
  (m5p4-shape '(40 100 110 100 130 60 60 60) #f)
  (text 85 120 "parallelogram" 'centre 'small))
(if (>= (said) 1)
  (begin
    (m5p4-shape '(170 100 270 100 270 60 170 60) #f)
    (text 220 120 "rectangle" 'centre 'small)
    (m5p4-shape '(50 185 100 185 130 145 80 145) #f)
    (text 90 205 "rhombus" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m5p4-shape '(195 185 245 185 245 135 195 135) #f)
    (text 220 205 "square" 'centre 'small)))
```
