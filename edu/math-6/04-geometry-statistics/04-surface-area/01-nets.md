# Nets

```lesson
(objective "Tell whether a flat pattern of rectangles is a net that folds into a given rectangular prism or cube, and draw a net for one.")
(standards "6.G.A.4")
(minutes 25)
(keywords "net (of a solid)")
```

You can unfold a box into a flat pattern, and fold the pattern back into the box.

A **net** of a solid is a flat pattern of its faces that folds up into the solid, with no gaps and no overlaps.

Here is a net of a rectangular prism 4 by 3 by 2. The lines inside are folds.

```figure
(m6p4-face 88 30 64 32 "4 by 2")
(m6p4-face 88 62 64 48 "4 by 3")
(m6p4-face 88 110 64 32 "4 by 2")
(m6p4-face 88 142 64 48 "4 by 3")
(m6p4-face 40 110 48 32 "3 by 2")
(m6p4-face 152 110 48 32 "3 by 2")
(m6p4-boxo 232 140 4 3 2 14)
(caption "A net and the box it folds into")
```

Fold the 2 small side faces up. Then roll the strip of 4 faces around: front, top, back, bottom.

```check
(number
  (ask "How many faces does the net of a rectangular prism have?")
  (answer 6) (unit "faces") (from "6")
  (wrong-if 4 "The strip has 4 faces, but the 2 ends close the box. A rectangular prism has 6 faces.")
  (wrong-if 3 "You may see only 3 faces in a drawing. The box has 3 more at the back, the bottom and the other side.")
  (hint "Count the rectangles in the net."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.4: represent three-dimensional figures using nets made up of rectangles and triangles")
```

---

## Matching faces

Opposite faces of a rectangular prism match. So a net has 3 pairs of matching rectangles: here two 4 by 3, two 4 by 2 and two 3 by 2.

```check
(choice
  (ask "Which 6 rectangles make a net of a box 5 by 2 by 1?")
  (right "Two 5 by 2, two 5 by 1 and two 2 by 1")
  (wrong "Six 5 by 2" "That is a box with every face 5 by 2, which cannot be. Opposite faces match in pairs: 5 by 2, 5 by 1 and 2 by 1.")
  (wrong "Two 5 by 2 and four 2 by 1" "The long sides need faces 5 units long too: two 5 by 1.")
  (wrong "One 5 by 2, one 5 by 1 and one 2 by 1" "That is only 3 faces. Each face has a matching face opposite it, so there are 6.")
  (hint "Each pair of opposite faces uses 2 of the 3 edges: 5 and 2, 5 and 1, 2 and 1."))
```

---

## Nets of a cube

A cube's 6 faces are all squares. Not every pattern of 6 squares is a net.

```figure
(m6p4-face 48 60 24 24 #f)
(m6p4-face 24 84 24 24 #f)
(m6p4-face 48 84 24 24 #f)
(m6p4-face 72 84 24 24 #f)
(m6p4-face 96 84 24 24 #f)
(m6p4-face 48 108 24 24 #f)
(text 72 160 "A" 'centre 'body)
(m6p4-face 190 72 24 24 #f)
(m6p4-face 214 72 24 24 #f)
(m6p4-face 238 72 24 24 #f)
(m6p4-face 190 96 24 24 #f)
(m6p4-face 214 96 24 24 #f)
(m6p4-face 238 96 24 24 #f)
(text 226 160 "B" 'centre 'body)
```

Pattern A folds into a cube: the row of 4 rolls into a ring, and the 2 squares close the ends. Pattern B does not: fold it, and two squares land on the same face, so one face stays open.

```check
(choice
  (ask "A pattern has 5 squares in a cross. Is it a net of a cube?")
  (right "No: a cube has 6 faces, so one side stays open.")
  (wrong "Yes: it folds into a box." "It folds into a box with no lid. A net of a solid must cover every face.")
  (hint "Count the faces of a cube."))
```

---

## A worked example

```example
(example
  (problem "Draw a net of a cube with edges 3 cm.")
  (step "A cube has 6 faces, each a 3 cm by 3 cm square.")
  (step "Draw 4 squares in a row: they wrap around the sides.")
  (step "Draw 1 square above the second square and 1 below it: they close the top and bottom.")
  (answer "A cross of 6 squares, each 3 cm by 3 cm, is a net of the cube."))
```

```check
(choice
  (ask "In that cross, you move the bottom square from under the second square to under the fourth. Is it still a net?")
  (right "Yes: the bottom square still folds up to close one end.")
  (wrong "No: the 2 end squares must be in the same column." "Each end square closes a different end of the ring of 4, so they can hang from different squares of the row.")
  (hint "Imagine rolling the row of 4 into a ring. Where does each end square fold?"))
```

---

## Practice

```check
(choice
  (ask "A pattern has 6 squares in one row. Is it a net of a cube?")
  (right "No: after 4 squares the ring is closed, the last 2 squares overlap the first 2, and both ends stay open.")
  (wrong "Yes: it has 6 squares, like a cube." "Having 6 squares is not enough. They must fold with no gaps and no overlaps.")
  (hint "Roll the row: after 4 squares, the ring is closed."))
```

```check
(number
  (ask "A net of a box 6 cm by 4 cm by 2 cm has how many faces that are 6 cm by 4 cm?")
  (answer 2) (unit "faces") (from "2")
  (wrong-if 1 "The top and the bottom are both 6 by 4. Opposite faces match.")
  (wrong-if 4 "Only the top and bottom are 6 by 4. The other faces are 6 by 2 and 4 by 2.")
  (hint "Opposite faces match in pairs."))
```

A net is a flat pattern of a solid's faces that folds into it with no gaps and no overlaps.

# Lecture

## Flattening a box

Take an empty cereal box. Carefully cut along some of its edges, and
open it out flat.

You get a flat shape made of rectangles. Each rectangle was one face of
the box.

Boxes are made this way, too. They start as flat cardboard, and are
folded up.

```figure
(m6p4-boxo 40 170 4 3 2 22)
(text 90 210 "a box" 'centre 'small)
(if (>= (said) 1)
  (begin
    (arrow 170 120 195 120 'ink 2)
    (m6p4-face 240 40 40 20 #f)
    (m6p4-face 240 60 40 30 #f)
    (m6p4-face 240 90 40 20 #f)
    (m6p4-face 240 110 40 30 #f)
    (m6p4-face 210 90 30 20 #f)
    (m6p4-face 280 90 30 20 #f)
    (text 260 170 "flat" 'centre 'small)))
(if (>= (said) 2) (text 160 228 "flat cardboard, folded up" 'centre 'small 'bold))
```

---

## A net

A flat pattern of a solid's faces that folds up into the solid is
called a net.

When it folds, every face must be covered. There must be no gaps, and
no faces on top of each other.

So a net has exactly the faces of the solid, joined in the right way.

```figure
(text 160 40 "net: folds into the solid" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 90 "no gaps" 'centre 'body)
    (text 160 115 "no overlaps" 'centre 'body)))
(if (>= (said) 2) (text 160 170 "every face, once" 'centre 'big 'bold))
```

---

## A net of a box

Here is a net of a box that is 4 by 3 by 2. The lines inside the
pattern are folds.

There is a strip of 4 faces down the middle, and 2 small faces on the
sides.

Count them: 6 faces. A box has 6 faces: front, back, top, bottom, left
and right.

```figure
(m6p4-face 88 30 64 32 "4 by 2")
(m6p4-face 88 62 64 48 "4 by 3")
(m6p4-face 88 110 64 32 "4 by 2")
(m6p4-face 88 142 64 48 "4 by 3")
(if (>= (said) 1)
  (begin
    (m6p4-face 40 110 48 32 "3 by 2")
    (m6p4-face 152 110 48 32 "3 by 2")))
(m6p4-boxo 232 140 4 3 2 14)
(if (>= (said) 2) (text 160 220 "6 faces" 'centre 'body 'bold))
```

---

## Folding it up

Fold the 2 small side faces up. They become the two ends.

Then roll the strip of 4 around: front, top, back and bottom. Watch the
faces light up in turn.

The last face meets the first one. The box is closed.

```figure
(define k (modulo (floor (/ (seconds) 1.2)) 4))
(define fy (cond ((< k 0.5) 30) ((< k 1.5) 62) ((< k 2.5) 110) (else 142)))
(define fh (cond ((< k 0.5) 32) ((< k 1.5) 48) ((< k 2.5) 32) (else 48)))
(define fname (cond ((< k 0.5) "front") ((< k 1.5) "top") ((< k 2.5) "back") (else "bottom")))
(if (>= (said) 1) (rect 88 fy 64 fh 'cool))
(m6p4-face 88 30 64 32 #f)
(m6p4-face 88 62 64 48 #f)
(m6p4-face 88 110 64 32 #f)
(m6p4-face 88 142 64 48 #f)
(m6p4-face 40 110 48 32 #f)
(m6p4-face 152 110 48 32 #f)
(text 64 100 "end" 'centre 'tiny)
(text 176 100 "end" 'centre 'tiny)
(if (>= (said) 1) (text 250 120 fname 'centre 'body 'bold))
(if (>= (said) 2) (text 250 220 "closed" 'centre 'body 'bold))
```

---

## Faces in pairs

Opposite faces of a box match. The top and the bottom are the same
size. So are the front and back, and the two ends.

So a net of a box has 3 pairs of matching rectangles. Here: two 4 by 3,
two 4 by 2, and two 3 by 2.

Each pair uses two of the box's three edge lengths.

```figure
(m6p4-face 88 30 64 32 "4 by 2")
(m6p4-face 88 62 64 48 "4 by 3")
(m6p4-face 88 110 64 32 "4 by 2")
(m6p4-face 88 142 64 48 "4 by 3")
(m6p4-face 40 110 48 32 "3 by 2")
(m6p4-face 152 110 48 32 "3 by 2")
(if (>= (said) 1)
  (begin
    (text 260 60 "2 of 4 by 3" 'centre 'small)
    (text 260 80 "2 of 4 by 2" 'centre 'small)
    (text 260 100 "2 of 3 by 2" 'centre 'small)))
(if (>= (said) 2) (text 260 150 "3 pairs" 'centre 'body 'bold))
```

---

## Nets of a cube

A cube has 6 faces, and they are all squares. Here is one net of a
cube: a cross.

The row of 4 squares rolls into a ring. The square above and the square
below close the two ends.

You can even move an end square along the row. It still folds up to
close its end.

```figure
(m6p4-face 48 60 30 30 #f)
(m6p4-face 18 90 30 30 #f)
(m6p4-face 48 90 30 30 #f)
(m6p4-face 78 90 30 30 #f)
(m6p4-face 108 90 30 30 #f)
(if (>= (said) 2) (m6p4-face 108 120 30 30 #f) (m6p4-face 48 120 30 30 #f))
(if (>= (said) 1)
  (begin
    (text 240 110 "ring of 4," 'centre 'small)
    (text 240 128 "2 ends" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "still a net" 'centre 'body 'bold))
```

---

## Not every pattern works

Here is the trap. Six squares is not enough. They must be joined the
right way.

Put 6 squares in two rows of 3. Fold it, and two squares land on the
same face. One face stays open.

Six squares in one long row fail too. After 4 squares, the ring is
closed, and the last 2 overlap. And 5 squares make a box with no lid.

```figure
(m6p4-face 40 50 26 26 #f)
(m6p4-face 66 50 26 26 #f)
(m6p4-face 92 50 26 26 #f)
(m6p4-face 40 76 26 26 #f)
(m6p4-face 66 76 26 26 #f)
(m6p4-face 92 76 26 26 #f)
(text 79 124 "not a net" 'centre 'small 'bold)
(if (>= (said) 2)
  (begin
    (for-range 0 6 (lambda (i) (m6p4-face (+ 40 (* 26 i)) 150 26 26 #f)))
    (text 120 196 "not a net" 'centre 'small 'bold)
    (m6p4-face 240 60 26 26 #f)
    (m6p4-face 214 86 26 26 #f)
    (m6p4-face 240 86 26 26 #f)
    (m6p4-face 266 86 26 26 #f)
    (m6p4-face 240 112 26 26 #f)
    (text 253 160 "no lid" 'centre 'small 'bold)))
```

---

## An example, slowly

Draw a net of a cube with edges 3 centimeters.

A cube has 6 faces. Each one is a square, 3 centimeters on each side.

Draw 4 squares in a row. They wrap around the sides.

Then draw 1 square above the second square, and 1 below it. They close
the top and the bottom. That is a net.

```figure
(define s 34)
(if (>= (said) 1) (text 160 30 "6 squares, 3 cm by 3 cm" 'centre 'small 'bold))
(if (>= (said) 2)
  (for-range 0 4 (lambda (i) (m6p4-face (+ 60 (* s i)) 100 s s "3 cm"))))
(if (>= (said) 3)
  (begin
    (m6p4-face (+ 60 s) (- 100 s) s s "3 cm")
    (m6p4-face (+ 60 s) (+ 100 s) s s "3 cm")
    (text 250 120 "a net" 'centre 'body 'bold)))
```

---

## In short

A net is a flat pattern of a solid's faces. It folds into the solid
with no gaps and no overlaps.

A box has 6 faces, in 3 matching pairs. A cube has 6 squares.

Not every pattern of 6 faces is a net. Fold it in your mind to check.

```figure
(m6p4-face 88 30 64 32 #f)
(m6p4-face 88 62 64 48 #f)
(m6p4-face 88 110 64 32 #f)
(m6p4-face 88 142 64 48 #f)
(m6p4-face 40 110 48 32 #f)
(m6p4-face 152 110 48 32 #f)
(if (>= (said) 1) (text 260 90 "6 faces," 'centre 'small 'bold))
(if (>= (said) 1) (text 260 108 "3 pairs" 'centre 'small 'bold))
(if (>= (said) 2) (text 260 160 "fold to check" 'centre 'small))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.4: represent three-dimensional figures using nets made up of rectangles and triangles")
```
