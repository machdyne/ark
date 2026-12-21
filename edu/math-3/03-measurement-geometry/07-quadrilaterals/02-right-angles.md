# Right angles

```lesson
(objective "Find right angles, square corners, in shapes.")
(standards "3.G.A.1")
(minutes 20)
(keywords "right angle")
```

You can find square corners in shapes.

A **right angle** is a square corner, like the corner of a sheet of paper. A small square drawn in a corner shows a right angle.

```figure
(ms-shape '(80 40 240 40 240 200 80 200) #f)
(ms-corner 80 200 80 40 240 40)
(ms-corner 80 40 240 40 240 200)
(ms-corner 240 40 240 200 80 200)
(ms-corner 240 200 80 200 80 40)
(caption "A sheet of paper: a small square marks each right angle")
```

```check
(number
  (ask "How many right angles does a sheet of paper have?")
  (answer 4)
  (wrong-if 1 "Look at every corner, not just 1. All 4 corners of the paper are square.")
  (wrong-if 2 "Check all 4 corners. Each one is a square corner.")
  (hint "Count the small squares."))
```

---

## Open and close a corner

Move the slider to open and close the corner. Find where it makes a right angle.

```figure
(define k (slider 'k 1 9 2 "Open" 1))
(define a (deg->rad (+ 15 (* 15 k))))
(define ex (+ 110 (* 120 (cos a))))
(define ey (- 180 (* 120 (sin a))))
(line 110 180 270 180 'ink 3)
(line 110 180 ex ey 'ink 3)
(if (= k 5) (ms-corner 270 180 110 180 ex ey) (arc 110 180 22 0 (+ 15 (* 15 k)) 'ink 1))
(caption (cond ((= k 5) "A right angle: a square corner")
               ((< k 5) "Less than a right angle")
               (else "More than a right angle")))
```

```check
(choice
  (ask "Set the slider to 2. Is the corner a right angle?")
  (right "No: it is less")
  (wrong "Yes"
    "A right angle is a square corner. This corner is narrower than the corner of a sheet of paper.")
  (wrong "No: it is more"
    "This corner is narrower than a square corner, not wider. So it is less than a right angle.")
  (hint "Compare it with the corner of a sheet of paper."))
```

---

## Check with a corner

To test a corner, hold the corner of a sheet of paper in it. If the 2 sides fit along the paper's edges, it is a right angle.

This house shape has some right angles. They are marked.

```figure
(ms-shape '(60 200 60 140 140 80 220 140 220 200) #f)
(ms-corner 60 140 60 200 220 200)
(ms-corner 60 200 220 200 220 140)
(caption "2 corners are marked as right angles.")
```

```check
(number
  (ask "How many right angles does the house shape have?")
  (answer 2)
  (wrong-if 5 "The house has 5 corners, but only the 2 at the bottom are square. The roof corners are not.")
  (wrong-if 4 "The 2 corners where the roof meets the walls are wider than a square corner.")
  (hint "Count the small squares."))
```

---

## A worked example

```figure
(ms-shape '(70 190 70 60 250 190) #f)
(ms-corner 70 60 70 190 250 190)
```

```example
(example
  (problem "How many right angles does this triangle have?")
  (step "Look at each of the 3 corners.")
  (step "The bottom left corner is square: it has the small square.")
  (step "The other 2 corners are narrower than a square corner.")
  (answer "The triangle has 1 right angle."))
```

---

## Now you finish one

```figure
(ms-shape '(60 60 190 60 260 190 60 190) #f)
(ms-corner 60 190 60 60 190 60)
(ms-corner 260 190 60 190 60 60)
```

This shape has 4 corners. The 2 corners on the left are marked.

```check
(number
  (ask "How many right angles does this shape have?")
  (answer 2)
  (wrong-if 4 "It has 4 corners, but the 2 on the right are not square. One is wider and one is narrower.")
  (wrong-if 1 "Look at both corners on the left. Each has a small square.")
  (hint "Count the small squares."))
```

---

## Practice

```check
(choice
  (ask "Which has a right angle?")
  (right "The corner of a door")
  (wrong "The tip of a slice of pizza"
    "A pizza slice tip is narrow, less than a square corner.")
  (wrong "The edge of a round plate"
    "A round plate has no corners at all.")
  (hint "Which one is a square corner?"))
```

```check
(number
  (ask "How many right angles does a square have?")
  (answer 4)
  (wrong-if 0 "Every corner of a square is a square corner. That is 4 right angles.")
  (hint "Think of a square tile. Are its corners square?"))
```

Now you can find right angles: the square corners in shapes.

# Lecture

## A square corner

Look at the corner of a sheet of paper. It is a square corner.

A square corner has a special name. It is called a right angle.

To show a right angle, draw a small square in the corner.

A sheet of paper has 4 right angles, one in every corner.

```figure
(still (ms-shape '(80 40 240 40 240 200 80 200) #f))
(if (>= (said) 1) (text 160 126 "right angle" 'centre 'big 'bold))
(if (>= (said) 2) (ms-corner 240 200 80 200 80 40))
(if (>= (said) 3)
  (begin
    (ms-corner 80 200 80 40 240 40)
    (ms-corner 80 40 240 40 240 200)
    (ms-corner 240 40 240 200 80 200)))
```

---

## Open and close a corner

A corner is where 2 sides meet. It can be narrow, or wide.

This corner is narrower than a square corner. It is less than a right angle.

This corner is wider than a square corner. It is more than a right angle.

Only one opening is just right: the square corner, a right angle.

```figure
(still (line 110 180 270 180 'ink 3))
(define ang (cond ((= (said) 0) (+ 90 (* 55 (sin (* 0.8 (seconds))))))
                  ((= (said) 1) 45)
                  ((= (said) 2) 135)
                  (else 90)))
(define ex (+ 110 (* 120 (cos (deg->rad ang)))))
(define ey (- 180 (* 120 (sin (deg->rad ang)))))
(line 110 180 ex ey 'ink 3)
(if (>= (said) 3)
  (ms-corner 270 180 110 180 ex ey)
  (arc 110 180 22 0 ang 'ink 1))
(if (= (said) 1) (text 160 212 "less than a right angle" 'centre 'small))
(if (= (said) 2) (text 160 212 "more than a right angle" 'centre 'small))
(if (>= (said) 3) (text 160 212 "a right angle" 'centre 'body 'bold))
```

---

## Test with paper

How can you tell if a corner is a right angle? Use the corner of a sheet of paper.

Put the paper's corner in the shape's corner. If both sides lie along the paper's edges, it is a right angle.

If a side cuts across the paper, the corner is narrower. If there is a gap, the corner is wider.

```figure
(still
  (rect 110 100 90 80 'grey)
  (frame 110 100 90 80 'ink 1)
  (text 214 94 "paper" 'left 'small)
  (line 110 180 270 180 'ink 3))
(define ang (cond ((<= (said) 1) 90)
                  ((< (modulo (seconds) 4) 2) 70)
                  (else 115)))
(define ex (+ 110 (* 120 (cos (deg->rad ang)))))
(define ey (- 180 (* 120 (sin (deg->rad ang)))))
(line 110 180 ex ey 'ink 3)
(if (= (said) 1) (text 160 212 "it fits: a right angle" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 212 (if (= ang 70) "across the paper: narrower" "a gap: wider") 'centre 'small))
```

---

## A house shape

This house shape has 5 corners. Which ones are right angles?

Test the 2 bottom corners. They are square, so they get small squares.

The corners where the roof meets the walls are wider. The top of the roof is narrower.

So the house has just 2 right angles.

```figure
(still (ms-shape '(60 200 60 130 140 30 220 130 220 200) #f))
(if (>= (said) 1)
  (begin
    (ms-corner 60 130 60 200 220 200)
    (ms-corner 60 200 220 200 220 130)))
(if (>= (said) 2)
  (begin
    (text 68 148 "wider" 'left 'small)
    (text 212 148 "wider" 'right 'small)
    (text 156 40 "narrower" 'left 'small)))
(if (>= (said) 3) (text 140 170 "2 right angles" 'centre 'body 'bold))
```

---

## Turned around

Here is a slip people make. They think a right angle must have 1 side flat along the bottom.

But turn a sheet of paper. Its corners stay square.

A right angle can face any way. Test it with a paper corner, not with your eyes alone.

```figure
(define a (if (>= (said) 1) (* 0.5 (seconds)) 0))
(define (pt k) (list (+ 160 (* 60 (cos (+ a (* k 1.5708))))) (- 110 (* 60 (sin (+ a (* k 1.5708)))))))
(define p0 (pt 0)) (define p1 (pt 1)) (define p2 (pt 2))
(ms-shape (append p0 p1 p2 (pt 3)) #f)
(ms-corner (car p0) (cadr p0) (car p1) (cadr p1) (car p2) (cadr p2))
(if (>= (said) 2) (text 160 206 "still a right angle" 'centre 'body 'bold))
```

---

## An example, slowly

How many right angles does this triangle have?

Look at each of its 3 corners, one at a time.

The bottom right corner is square. Put a paper corner there, and it fits.

The other 2 corners are narrower than a square corner. So the triangle has 1 right angle.

```figure
(still (ms-shape '(240 50 240 190 60 190) #f))
(if (>= (said) 1)
  (begin
    (dot 240 50 'warm) (dot 240 190 'warm) (dot 60 190 'warm)))
(if (>= (said) 2) (ms-corner 240 50 240 190 60 190))
(if (>= (said) 3)
  (begin
    (text 206 64 "narrower" 'right 'small)
    (text 60 210 "narrower" 'centre 'small)
    (text 120 90 "1 right angle" 'centre 'body 'bold)))
```

---

## All around you

Right angles are all around you.

The corners of a door, a window, a book and a floor tile are right angles.

Square corners help things fit together. Square tiles meet with no gaps.

```figure
(still (ms-shape '(50 190 50 40 130 40 130 190) #f))
(if (>= (said) 1)
  (begin
    (ms-corner 50 190 50 40 130 40)
    (ms-corner 50 40 130 40 130 190)
    (circle 118 120 4 'ink)
    (text 90 210 "door" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (ms-tiles 170 60 3 3 36 'grey)
    (text 224 190 "tiles" 'centre 'small)))
```

---

## In short

A right angle is a square corner, like the corner of a sheet of paper.

A small square in a corner shows a right angle.

To find one, test each corner with a paper corner. Some corners are narrower, and some are wider.

```figure
(still (ms-shape '(80 60 220 60 220 170 80 170) #f))
(if (>= (said) 1) (ms-corner 80 60 80 170 220 170))
(if (>= (said) 2) (text 150 206 "test every corner" 'centre 'body 'bold))
```
