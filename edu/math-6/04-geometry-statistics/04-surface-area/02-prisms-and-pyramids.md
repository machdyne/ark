# Prisms and pyramids

```lesson
(objective "Name triangular prisms and pyramids with square and triangular bases, and match each one with its net of rectangles and triangles.")
(standards "6.G.A.4")
(minutes 25)
(keywords "triangular prism" "pyramid (solid)")
```

Some solids have triangles for faces, and their nets show those triangles.

A **prism** is a solid with two matching, parallel faces, its bases, joined by rectangles. A rectangular prism has rectangles for bases.

A **triangular prism** is a prism whose 2 bases are triangles. A tent with closed ends has this shape.

```figure
(m6p4-face 60 84 36 72 "3 by 6")
(m6p4-face 96 84 48 72 "4 by 6")
(m6p4-face 144 84 60 72 "5 by 6")
(m6p4-tri 96 84 144 84 96 48 #f)
(m6p4-tri 96 156 144 156 96 192 #f)
(text 222 110 "2 triangles" 'small)
(text 222 128 "3 rectangles" 'small)
(caption "A net of a triangular prism")
```

The 3 rectangles roll into a tube with triangular ends. The 2 triangles close the ends.

```check
(number
  (ask "How many faces does a triangular prism have?")
  (answer 5) (unit "faces") (from "2 + 3")
  (wrong-if 6 "6 is the faces of a rectangular prism. A triangular base has 3 sides, so only 3 rectangles join the 2 bases.")
  (wrong-if 3 "That counts the rectangles only. Add the 2 triangular bases.")
  (hint "2 bases and 3 rectangles."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.4: represent three-dimensional figures using nets made up of rectangles and triangles")
```

---

## Pyramids

A **pyramid** is a solid with one base that is a polygon. Its other faces are triangles that meet at one point at the top.

A square pyramid has a square base and 4 triangles.

```figure
(m6p4-face 132 92 56 56 "square")
(m6p4-tri 132 92 188 92 160 22 #f)
(m6p4-tri 132 148 188 148 160 218 #f)
(m6p4-tri 132 92 132 148 62 120 #f)
(m6p4-tri 188 92 188 148 258 120 #f)
(caption "A net of a square pyramid")
```

Fold the 4 triangles up, and their tips meet at the top.

```check
(number
  (ask "How many faces does a square pyramid have?")
  (answer 5) (unit "faces") (from "1 + 4")
  (wrong-if 4 "The 4 triangles are not all. The square base is a face too.")
  (wrong-if 6 "A square pyramid has 1 base, not 2. It has 1 square and 4 triangles.")
  (hint "Count the square and the triangles."))
```

---

## A triangular pyramid

A triangular pyramid has a triangle for its base. So all 4 of its faces are triangles.

```figure
(m6p4-tri 100 190 220 190 160 86 #f)
(path '(130 138 190 138 160 190 130 138) 'ink 1)
(caption "A net of a triangular pyramid: fold the 3 corners up")
```

```check
(choice
  (ask "A net has 4 triangles and nothing else. What solid does it fold into?")
  (right "A triangular pyramid")
  (wrong "A triangular prism" "A triangular prism has 3 rectangles as well as 2 triangles.")
  (wrong "A square pyramid" "A square pyramid needs a square for its base.")
  (hint "Which solid has only triangles for faces?"))
```

---

## Prism or pyramid?

- A prism has 2 matching bases, joined by rectangles.
- A pyramid has 1 base, and triangles that meet at a point.

```check
(choice
  (ask "A net has 2 triangles and 3 rectangles. What solid is it?")
  (right "A triangular prism")
  (wrong "A triangular pyramid" "A pyramid's side faces are triangles, not rectangles. Rectangles join the 2 bases of a prism.")
  (wrong "A rectangular prism" "A rectangular prism has 6 rectangles and no triangles.")
  (hint "Rectangles joining 2 matching bases: a prism."))
```

---

## A worked example

```example
(example
  (problem "Name the solid with a net of 1 square and 4 triangles.")
  (step "There is only 1 base, the square.")
  (step "The other faces are triangles, so it is a pyramid.")
  (step "The base is a square.")
  (answer "A square pyramid."))
```

```check
(choice
  (ask "Which net folds into a square pyramid?")
  (right "A square with a triangle on each of its 4 sides")
  (wrong "2 squares and 4 triangles" "A pyramid has only 1 base. A second square would be a second base.")
  (wrong "A square with 4 rectangles around it" "Rectangles cannot meet at a point at the top. The side faces of a pyramid are triangles.")
  (hint "1 base, and triangles that meet at the top."))
```

---

## Practice

```check
(number
  (ask "How many faces of a triangular prism are rectangles?")
  (answer 3) (unit "faces") (from "3")
  (wrong-if 2 "2 is the number of triangular bases. Each side of a triangle joins one rectangle: 3.")
  (hint "A triangle has 3 sides."))
```

```check
(choice
  (ask "Which solid has triangles for all of its faces?")
  (right "A triangular pyramid: 4 triangles")
  (wrong "A triangular prism" "A triangular prism has only its 2 bases as triangles. Its other 3 faces are rectangles.")
  (wrong "A square pyramid" "A square pyramid has 4 triangles, but its fifth face, the base, is a square.")
  (hint "Count the faces in each net that are not triangles."))
```

A triangular prism has 2 triangles and 3 rectangles; a pyramid has 1 base and triangles that meet at a point.
