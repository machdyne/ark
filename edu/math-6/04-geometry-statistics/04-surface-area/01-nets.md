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
