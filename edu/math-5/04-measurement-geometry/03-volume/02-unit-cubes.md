# Unit cubes

```lesson
(objective "Explain that a unit cube has edges 1 unit long and a volume of 1 cubic unit, and use unit cubes to measure volume.")
(standards "5.MD.C.3a")
(minutes 20)
(keywords "unit cube" "cubic unit")
```

You can measure volume with a cube that is 1 unit on every side.

A **unit cube** is a cube whose sides are all 1 unit long. It is like a unit square that also goes back 1 unit.

```figure
(m5p4-box 100 190 1 1 1 90)
(label 145 210 "1 unit")
(text 236 118 "1 unit" 'small)
(text 112 82 "1 unit" 'small 'right)
(caption "A unit cube: a drawing of a solid")
```

```check
(choice
  (ask "Which is a unit cube?")
  (right "a cube 1 inch long, 1 inch wide and 1 inch tall")
  (wrong "a box 1 inch long, 1 inch wide and 2 inches tall" "A unit cube is a cube: every side is 1 unit. This box is 2 inches tall.")
  (wrong "a cube 2 centimeters on every side" "Every side must be 1 unit. A cube 2 cm on every side is 8 cubes of 1 cm.")
  (wrong "a square 1 inch on each side" "A square is flat. A unit cube also goes back 1 unit.")
  (hint "1 unit long, 1 unit wide, 1 unit tall."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.MD.C.3a: a unit cube has one cubic unit of volume")
```

---

## A cubic unit

A unit cube has a volume of 1 **cubic unit**. A cubic unit is a unit of volume.

A solid packed with 5 unit cubes has a volume of 5 cubic units.

```figure
(m5p4-cubes 70 180 40 '((0 0 0) (1 0 0) (2 0 0) (3 0 0) (0 0 1)))
(caption "5 unit cubes, 1 row deep")
```

```check
(number
  (ask "What is the volume of this solid?")
  (answer 5) (unit "cubic units") (from "4 + 1")
  (wrong-if 4 "Count the cube on top too: 4 in the bottom row and 1 above.")
  (hint "Each unit cube is 1 cubic unit."))
```

---

## No gaps, no overlaps

To measure volume, pack the unit cubes with no gaps between them and no cubes overlapping.

```check
(choice
  (ask "Sam fills a box with unit cubes but leaves gaps. He counts 20 cubes. What is true?")
  (right "The volume of the box is more than 20 cubic units.")
  (wrong "The volume is exactly 20 cubic units." "The gaps are space inside the box too. Without the gaps filled, 20 is too few.")
  (wrong "The volume is less than 20 cubic units." "20 cubes fit inside, with room to spare. So the box holds more than 20 cubic units.")
  (hint "The gaps take up space that the cubes do not count."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.MD.C.3b: packed without gaps or overlaps by n unit cubes, a volume of n cubic units")
```

---

## Why cubes, not squares

Unit squares measure area: they cover a flat surface. They are flat, so they cannot fill space.

Unit cubes fill space, so they measure volume.

```check
(choice
  (ask "Which would you use to measure the space inside a box?")
  (right "unit cubes")
  (wrong "unit squares" "Unit squares cover a flat surface, like the bottom of the box. They do not fill the space inside it.")
  (wrong "a ruler" "A ruler measures length. To measure space, fill it with unit cubes.")
  (hint "Which one takes up space?"))
```

---

## A worked example

```figure
(m5p4-box 90 190 3 2 1 40)
(caption "3 cubes wide, 2 deep, 1 tall")
```

```example
(example
  (problem "This solid is 1 layer of unit cubes: 3 in front and 3 behind. What is its volume?")
  (step "The front row has 3 unit cubes.")
  (step "The back row has 3 more. You see their tops, not their fronts.")
  (step (number (ask "So the volume is how many cubic units?") (answer 6) (from "3 + 3")
          (wrong-if 3 "That is the front row. The back row adds 3 more.")))
  (answer "6 cubic units."))
```

---

## Practice

```check
(number
  (ask "A solid is packed with 14 unit cubes, with no gaps or overlaps. What is its volume?")
  (answer 14) (unit "cubic units") (from "14")
  (hint "Each unit cube is 1 cubic unit."))
```

```check
(choice
  (ask "What is the volume of 1 unit cube?")
  (right "1 cubic unit")
  (wrong "1 square unit" "A square unit measures area. A unit cube has a volume of 1 cubic unit.")
  (wrong "3 cubic units" "A unit cube is 1 unit in all 3 directions, but it is just 1 cube: 1 cubic unit.")
  (hint "How many unit cubes is it?"))
```

A unit cube has a volume of 1 cubic unit; a solid packed with n unit cubes has a volume of n cubic units.

# Lecture

## Which cube?

Last time, you measured volume by counting cubes of the same size.

But which size? If everyone picks a different cube, the counts will not
match.

So we agree on one cube. It is one unit long, one unit wide, and one
unit tall.

```figure
(if (< (said) 2)
  (begin
    (m5p4-boxo 50 170 1 1 1 30)
    (m5p4-boxo 170 170 1 1 1 70)
    (if (= (said) 1) (text 160 205 "which one?" 'centre 'body 'bold)))
  (begin
    (m5p4-box 100 180 1 1 1 80)
    (text 140 200 "1 unit" 'centre 'small)
    (text 92 144 "1 unit" 'right 'small)
    (text 222 82 "1 unit" 'left 'small)))
```

---

## A unit cube

Start with a unit square. It is one unit on each side, and it is flat.

Now let it go back one unit. Watch it grow into a solid.

That is a unit cube. It is a cube whose sides are all one unit long.

```figure
(define d (if (>= (said) 2) 1 (if (= (said) 1) (clamp (/ (modulo (seconds) 3) 2) 0 1) 0)))
(define ox (* 40 d))
(define oy (* -31 d))
(if (> d 0)
  (begin
    (poly (list 170 170 170 80 (+ 170 ox) (+ 80 oy) (+ 170 ox) (+ 170 oy)) 'cool)
    (poly (list 80 80 170 80 (+ 170 ox) (+ 80 oy) (+ 80 ox) (+ 80 oy)) 'paper)
    (path (list 80 80 (+ 80 ox) (+ 80 oy) (+ 170 ox) (+ 80 oy) (+ 170 ox) (+ 170 oy) 170 170) 'ink 2)
    (line 170 80 (+ 170 ox) (+ 80 oy) 'ink 2)))
(rect 80 80 90 90 'paper)
(frame 80 80 90 90 'ink 2)
(text 125 192 "1 unit" 'centre 'small)
(text 72 130 "1 unit" 'right 'small)
(if (>= (said) 2) (text 216 54 "1 unit" 'left 'small))
(if (>= (said) 2) (text 160 215 "a unit cube" 'centre 'body 'bold))
```

---

## One cubic unit

A unit square has an area of one square unit.

In the same way, a unit cube has a volume of one cubic unit.

A cubic unit is a unit of volume. Square units measure area. Cubic
units measure volume.

```figure
(still
  (rect 50 100 60 60 'cool)
  (frame 50 100 60 60 'ink 2)
  (text 80 190 "1 square unit" 'centre 'small))
(if (>= (said) 1)
  (begin
    (m5p4-box 190 160 1 1 1 60)
    (text 225 190 "1 cubic unit" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 36 "area: square units" 'centre 'body)
    (text 160 58 "volume: cubic units" 'centre 'body 'bold)))
```

---

## Counting cubic units

Now build a solid from unit cubes. Each cube adds one cubic unit.

There are four cubes in the bottom row, and three on top.

That is seven unit cubes in all. So the volume is seven cubic units.
Stack the same cubes as a tower, and it is still seven.

```figure
(define all '((0 0 0) (1 0 0) (2 0 0) (3 0 0) (0 0 1) (1 0 1) (2 0 1)))
(define (take l n) (if (or (= n 0) (not (pair? l))) '() (cons (car l) (take (cdr l) (- n 1)))))
(define n (if (>= (said) 1) 7 (min 7 (+ 1 (floor (/ (seconds) 0.8))))))
(m5p4-cubes 60 170 40 (take all n))
(text 160 205
  (if (>= (said) 2) "7 unit cubes = 7 cubic units" (string-append "cubic units: " (fmt n 0)))
  'centre 'body 'bold)
```

---

## No gaps, no overlaps

Pack the cubes with no gaps between them. A gap is space you did not
count.

And no overlaps. Two cubes cannot share the same space.

Packed tight, every bit of space is counted once. Then the count is the
volume.

```figure
(still
  (frame 30 50 100 75 'ink 2)
  (for-range 0 6
    (lambda (i)
      (rect (+ 36 (* 32 (modulo i 3))) (+ 56 (* 36 (floor (/ i 3)))) 22 22 'cool)
      (frame (+ 36 (* 32 (modulo i 3))) (+ 56 (* 36 (floor (/ i 3)))) 22 22 'ink 1)))
  (text 80 145 "gaps" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 190 50 100 75 'ink 2)
    (rect 212 80 28 28 'cool)
    (frame 212 80 28 28 'ink 1)
    (rect 228 70 28 28 'warm)
    (frame 228 70 28 28 'ink 1)
    (text 240 145 "overlap" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (rect 110 165 100 50 'cool)
    (grid 110 165 4 2 25)
    (text 160 34 "packed: count = volume" 'centre 'body 'bold)))
```

---

## Why not squares?

Why not measure volume with unit squares? A square is flat. It goes
back no distance at all.

Flat squares take up no space, however many you pile up. They can never
fill a box.

Unit squares cover a flat surface, so they measure area. Unit cubes
fill space, so they measure volume.

```figure
(still
  (rect 40 110 90 60 'cool)
  (grid 40 110 3 2 30)
  (text 85 196 "unit squares" 'centre 'small))
(if (>= (said) 1) (text 85 90 "no space" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (m5p4-box 185 170 3 2 1 24)
    (text 225 196 "unit cubes" 'centre 'small)
    (text 160 40 "squares: area    cubes: volume" 'centre 'small 'bold)))
```

---

## One layer, slowly

Here is one layer of unit cubes. It is four cubes wide and two cubes
deep.

The front row has four cubes. You can see their fronts.

Behind it is a second row of four. You see only their tops.

Four plus four is eight. The volume is eight cubic units.

```figure
(still (m5p4-box 60 170 4 2 1 40))
(if (>= (said) 1) (frame 58 128 164 44 'warm 3))
(if (>= (said) 2)
  (path '(78 116 238 116 256 102 96 102 78 116) 'warm 3))
(if (>= (said) 3) (text 160 205 "4 + 4 = 8 cubic units" 'centre 'body 'bold))
```

---

## Any size of unit

A unit can be any length you choose. A unit cube can be small enough to
hold, or big enough to sit on.

The volume counts how many of your unit cubes fill the solid.

So always say which unit you used. Seven small cubes and seven big
cubes are not the same space.

```figure
(still
  (m5p4-boxo 50 162 1 1 1 24)
  (m5p4-boxo 150 162 1 1 1 80)
  (text 62 182 "small" 'centre 'small)
  (text 190 182 "big" 'centre 'small))
(if (>= (said) 1) (text 160 36 "how many unit cubes?" 'centre 'body))
(if (>= (said) 2) (text 160 205 "say which unit" 'centre 'body 'bold))
```

---

## A slip to avoid

A unit cube is one unit in three directions: long, wide, and tall.

But it is still just one cube. Its volume is one cubic unit, not three.

And it is not one square unit. Square units are flat, and they measure
area.

```figure
(still
  (m5p4-box 40 150 1 1 1 70)
  (text 220 70 "1 cubic unit" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 220 110 "3 cubic units" 'centre 'body)
    (line 160 105 280 105 'bad 2)))
(if (>= (said) 2)
  (begin
    (text 220 150 "1 square unit" 'centre 'body)
    (line 160 145 280 145 'bad 2)
    (text 160 205 "1 cube: 1 cubic unit" 'centre 'body 'bold)))
```

---

## In short

A unit cube is one unit long, one unit wide, and one unit tall. Its
volume is one cubic unit.

Pack a solid with unit cubes, with no gaps and no overlaps.

Then count them. That count is the volume, in cubic units. Next, you
will try some yourself.

```figure
(still (m5p4-box 90 170 3 2 1 40))
(text 160 36 "1 unit cube = 1 cubic unit" 'centre 'body)
(if (>= (said) 1) (text 160 196 "no gaps, no overlaps" 'centre 'body))
(if (>= (said) 2) (text 160 215 "3 + 3 = 6 cubic units" 'centre 'small 'bold))
```
