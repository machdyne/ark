# Parallelograms

```lesson
(objective "Classify quadrilaterals by their parallel and perpendicular sides, and explain why rectangles, rhombuses and squares are all parallelograms.")
(standards "4.G.A.2")
(minutes 20)
(keywords "parallelogram")
```

You can sort 4-sided shapes by their sides.

A **parallelogram** is a quadrilateral with 2 pairs of parallel sides. The sides that face each other are parallel.

```figure
(m4p4-shape '(40 170 220 170 280 70 100 70) 'grey)
(caption "2 pairs of parallel sides")
```

```check
(number
  (ask "How many pairs of parallel sides does a parallelogram have?")
  (answer 2) (from "2")
  (wrong-if 1 "Top and bottom are parallel, and so are the 2 slanted sides: 2 pairs.")
  (wrong-if 4 "There are 4 sides, which make 2 pairs.")
  (hint "Opposite sides pair up."))
```

---

## Rectangles are parallelograms

A rectangle has 4 right angles. The sides that face each other are parallel. So it is a parallelogram.

Its sides that meet are perpendicular too.

```figure
(m4p4-shape '(60 60 260 60 260 170 60 170) #f)
(m4p4-right 60 170 0)
(m4p4-right 260 170 90)
(m4p4-right 260 60 180)
(m4p4-right 60 60 270)
(caption "A rectangle: a parallelogram with right angles")
```

```check
(choice
  (ask "Is every rectangle a parallelogram?")
  (right "Yes: it has 2 pairs of parallel sides.")
  (wrong "No: a parallelogram must slant." "A parallelogram only needs 2 pairs of parallel sides. A rectangle has them, so it counts.")
  (hint "Does a rectangle have 2 pairs of parallel sides?"))
```

---

## Rhombuses and squares

A rhombus has 4 equal sides. The sides that face each other are parallel. So it is one too.

A square is a rectangle and a rhombus. So it is one too.

```figure
(m4p4-shape '(60 170 180 170 240 66.1 120 66.1) 'grey)
(caption "A rhombus: 4 equal sides, opposite sides parallel")
```

```check
(choice
  (ask "Which of these are parallelograms?")
  (right "rectangles, rhombuses and squares")
  (wrong "only shapes that slant" "Rectangles and squares do not slant, but their opposite sides are parallel. They are parallelograms.")
  (wrong "only rectangles" "Rhombuses and squares also have 2 pairs of parallel sides.")
  (hint "Check for 2 pairs of parallel sides."))
```

---

## Not a parallelogram

Some 4-sided shapes have just 1 pair of parallel sides, or none. Those are not in this group.

```figure
(m4p4-shape '(40 170 280 170 220 70 100 70) 'grey)
(caption "Only 1 pair of parallel sides")
```

```check
(choice
  (ask "Is this shape a parallelogram?")
  (right "No: only 1 pair of sides is parallel.")
  (wrong "Yes: it has 4 sides." "Every quadrilateral has 4 sides. A parallelogram needs 2 pairs of parallel sides; this has 1.")
  (hint "Are the slanted sides parallel?"))
```

---

## A worked example

```example
(example
  (problem "A quadrilateral has 2 pairs of parallel sides and 4 right angles. Name it.")
  (step "2 pairs of parallel sides: it is a parallelogram.")
  (step "4 right angles: its sides that meet are perpendicular.")
  (step (choice (ask "So it is also a:") (right "rectangle")
          (wrong "rhombus" "We do not know its sides are equal. 4 right angles make it a rectangle.")))
  (answer "A rectangle, which is a parallelogram."))
```

---

## Practice

```check
(choice
  (ask "A parallelogram has no right angles. Can it have perpendicular sides?")
  (right "No: perpendicular sides meet at right angles.")
  (wrong "Yes: its sides meet." "Sides that meet are perpendicular only at a square corner. This one has none.")
  (hint "What angle do perpendicular sides make?"))
```

```check
(choice
  (ask "Which is true?")
  (right "Every square is a parallelogram.")
  (wrong "Every parallelogram is a square." "A parallelogram can slant and have sides of different lengths. Only some are squares.")
  (wrong "No square is a parallelogram." "A square has 2 pairs of parallel sides, so it is a parallelogram.")
  (hint "Squares have 2 pairs of parallel sides."))
```

A shape with 2 pairs of parallel sides is a parallelogram: so are rectangles, rhombuses and squares.

# Lecture

## Shapes with 4 sides

Last time you sorted triangles by their angles. Now look at shapes
with 4 straight sides: quadrilaterals.

There are many kinds. Today you sort them by their sides. Are the
sides that face each other parallel?

```figure
(still
  (m4p4-shape '(30 110 110 110 130 50 50 50) 'grey)
  (m4p4-shape '(170 50 240 50 240 110 170 110) 'grey)
  (m4p4-shape '(40 190 130 190 110 140 70 140) 'grey)
  (m4p4-shape '(180 190 280 180 260 130 195 145) 'grey))
(if (>= (said) 1) (text 160 212 "do facing sides stay apart?" 'centre 'small 'bold))
```

---

## Two pairs

Look at this shape. The top and bottom sides are parallel. They never
meet.

The two slanted sides are parallel, too.

A quadrilateral with 2 pairs of parallel sides is called a
parallelogram.

The name even has the word parallel inside it.

```figure
(still (m4p4-shape '(40 170 220 170 280 70 100 70) #f))
(line 100 70 280 70 'warm 5)
(line 40 170 220 170 'warm 5)
(if (>= (said) 1)
  (begin
    (line 40 170 100 70 'cool 5)
    (line 220 170 280 70 'cool 5)))
(if (>= (said) 2) (text 160 205 "a parallelogram" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 40 "parallel + ogram" 'centre 'small))
```

---

## Push it over

Here is a way to picture it. Start with a rectangle.

Now push the top side over. The shape leans, but the top stays
parallel to the bottom.

The slanted sides move together, so they stay parallel too. At every
step, it is a parallelogram.

So a rectangle is just a parallelogram that does not lean.

```figure
(define s (if (and (>= (said) 1) (< (said) 3)) (* 30 (- 1 (cos (* 0.9 (seconds))))) 0))
(m4p4-shape (list 60 170 220 170 (+ 220 s) 70 (+ 60 s) 70) 'grey)
(if (or (= (said) 0) (>= (said) 3))
  (begin
    (m4p4-right 60 170 0) (m4p4-right 220 170 90)
    (m4p4-right 220 70 180) (m4p4-right 60 70 270)))
(if (= (said) 0) (text 140 205 "a rectangle" 'centre 'body 'bold))
(if (and (>= (said) 1) (< (said) 3)) (text 160 205 "still 2 pairs of parallel sides" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 205 "a parallelogram that does not lean" 'centre 'small 'bold))
```

---

## Rectangles and squares

A rectangle has 4 right angles. Its sides that face each other are
parallel. So every rectangle is a parallelogram.

Its sides that meet are perpendicular. They meet at right angles.

A square is a rectangle with 4 equal sides. So a square is a
parallelogram, too.

```figure
(still
  (m4p4-shape '(30 70 170 70 170 160 30 160) #f)
  (text 100 185 "rectangle" 'centre 'small))
(if (>= (said) 1)
  (begin
    (m4p4-right 30 160 0) (m4p4-right 170 160 90)
    (m4p4-right 170 70 180) (m4p4-right 30 70 270)))
(if (>= (said) 2)
  (begin
    (m4p4-shape '(200 80 280 80 280 160 200 160) 'grey)
    (text 240 185 "square" 'centre 'small)))
(if (>= (said) 0) (text 160 40 "facing sides parallel" 'centre 'small))
```

---

## A rhombus

A rhombus has 4 equal sides.

Its sides that face each other are parallel, too. So a rhombus is a
parallelogram.

A rhombus can lean. A square is a rhombus that does not lean.

```figure
(still (m4p4-shape '(60 170 180 170 240 66 120 66) 'grey))
(text 120 190 "4 equal sides" 'centre 'small)
(if (>= (said) 1)
  (begin
    (line 120 66 240 66 'warm 5)
    (line 60 170 180 170 'warm 5)
    (line 60 170 120 66 'cool 5)
    (line 180 170 240 66 'cool 5)
    (text 250 120 "2 pairs" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 212 "a square: a rhombus that does not lean" 'centre 'small))
```

---

## Not a parallelogram

Some quadrilaterals miss out. The one on the left has only 1 pair of
parallel sides.

Its top and bottom are parallel. But its slanted sides lean toward each
other. Make them longer, and they would meet.

The one on the right has no parallel sides at all. Neither shape is a
parallelogram.

```figure
(still
  (m4p4-shape '(30 170 170 170 140 90 60 90) 'grey)
  (text 100 200 "1 pair" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 60 90 75 50 'bad 2)
    (line 140 90 125 50 'bad 2)
    (text 100 40 "they would meet" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m4p4-shape '(200 170 290 160 270 90 215 110) 'grey)
    (text 245 200 "no pairs" 'centre 'small)))
```

---

## One big family

Put it all together. Parallelograms are a big group.

Rectangles are inside it. So are rhombuses.

Squares are in both. A square is a rectangle and a rhombus at once.

So every square is a parallelogram. But not every parallelogram is a
square.

```figure
(still
  (frame 25 30 270 175 'ink 2)
  (text 160 47 "parallelograms" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (ring 119 125 70 'cool 2)
    (ring 201 125 70 'warm 2)
    (text 90 129 "rectangles" 'centre 'small)
    (text 230 129 "rhombuses" 'centre 'small)))
(if (>= (said) 2) (text 160 129 "squares" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 223 "every square is one" 'centre 'small))
```

---

## An example, slowly

A quadrilateral has 2 pairs of parallel sides, 4 equal sides, and no
right angles. What is it?

2 pairs of parallel sides: it is a parallelogram.

4 equal sides: it is a rhombus, too.

No right angles, so it is not a rectangle, and not a square. It is a
rhombus, and a parallelogram.

```figure
(still (m4p4-shape '(100 110 190 110 235 32 145 32) 'grey))
(if (>= (said) 1) (text 160 140 "2 pairs parallel: parallelogram" 'centre 'small))
(if (>= (said) 2) (text 160 162 "4 equal sides: rhombus" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 184 "no right angles: not a square" 'centre 'small)
    (text 160 210 "a rhombus and a parallelogram" 'centre 'small 'bold)))
```

---

## In short

A parallelogram is a quadrilateral with 2 pairs of parallel sides.

Rectangles, rhombuses and squares all have 2 pairs. So they are all
parallelograms.

A shape with only 1 pair, or none, is not one.

```figure
(still (m4p4-shape '(40 110 180 110 230 40 90 40) 'grey))
(if (>= (said) 1)
  (begin
    (m4p4-shape '(30 190 90 190 90 150 30 150) #f)
    (m4p4-shape '(130 190 170 190 190 155.4 150 155.4) #f)
    (m4p4-shape '(230 190 270 190 270 150 230 150) #f)))
(if (>= (said) 2) (text 160 215 "1 pair or none: not one" 'centre 'small))
```
