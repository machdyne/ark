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

# Lecture

## Prisms

Last time, you opened a box out flat to make a net. A box is a
rectangular prism.

A prism is a solid with two matching, parallel faces, called its
bases. Rectangles join the two bases.

In a rectangular prism, the bases are rectangles too. Any pair of
opposite faces can be the bases.

```figure
(still
  (text 160 45 "a rectangular prism" 'centre 'body 'bold)
  (m6p4-boxo 70 170 4 2 2 30))
(if (>= (said) 1)
  (begin
    (m6p4-shape '(70 170 190 170 190 110 70 110) 'warm)
    (text 160 205 "bases joined by rectangles" 'centre 'small 'bold)))
```

---

## A triangular prism

Now make the two bases triangles. You get a triangular prism.

Think of a tent with closed ends. The two ends are matching triangles.
The two sloping sides and the floor are rectangles.

So a triangular prism has 2 triangles and 3 rectangles: 5 faces in
all.

```figure
(still
  (path '(140 140 240 140 190 60 140 140) 'ink 1.5)
  (line 50 180 140 140 'ink 1.5)
  (line 150 180 240 140 'ink 1.5)
  (line 100 100 190 60 'ink 1.5)
  (m6p4-shape '(50 180 150 180 100 100) 'warm))
(if (>= (said) 1) (text 30 50 "like a tent" 'left 'small))
(if (>= (said) 2)
  (begin
    (text 30 70 "2 triangles" 'left 'small)
    (text 30 88 "3 rectangles" 'left 'small)
    (text 160 210 "5 faces" 'centre 'body 'bold)))
```

---

## Its net

Here is a net of a triangular prism. Three rectangles sit side by
side.

Two triangles are joined to the middle rectangle, one on top and one
below.

Fold it up. The rectangles roll into a tube, and the triangles close
its two ends.

```figure
(still
  (m6p4-face 60 84 36 72 #f)
  (m6p4-face 96 84 48 72 #f)
  (m6p4-face 144 84 60 72 #f))
(if (>= (said) 1)
  (begin
    (m6p4-tri 96 84 144 84 96 48 #f)
    (m6p4-tri 96 156 144 156 96 192 #f)))
(if (>= (said) 2)
  (begin
    (text 255 110 "a tube" 'centre 'small)
    (text 255 128 "with 2 ends" 'centre 'small)))
```

---

## Why 3 rectangles?

Why 3 rectangles? Each side of a triangle base joins one rectangle,
and a triangle has 3 sides.

A common slip is to say 6 faces, like a box. A box has 4 rectangles
around its sides, plus 2 bases. A triangular prism has 3, plus 2.

```figure
(still
  (text 160 60 "a triangle has 3 sides" 'centre 'body)
  (text 160 88 "so: 3 rectangles" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 140 "box: 4 + 2 = 6" 'centre 'body)
    (text 160 170 "triangular prism: 3 + 2 = 5" 'centre 'body 'bold)))
```

---

## A pyramid

A pyramid is different. It has just one base, which is a polygon.

Its other faces are triangles. They lean in and meet at one point at
the top.

A square pyramid has a square base and 4 triangles. That is 5 faces.

```figure
(still (m6p4-shape '(70 180 170 180 215 145 115 145) 'warm))
(if (>= (said) 1)
  (begin
    (line 142 60 70 180 'ink 1.5)
    (line 142 60 170 180 'ink 1.5)
    (line 142 60 215 145 'ink 1.5)
    (line 142 60 115 145 'ink 1)
    (dot 142 60 'ink)
    (text 154 58 "top" 'left 'small)))
(if (>= (said) 2) (text 160 210 "1 square + 4 triangles = 5" 'centre 'small 'bold))
```

---

## Its net

Here is a net of a square pyramid. The square is in the middle.

A triangle is joined to each of its 4 sides.

Fold the triangles up, and their tips meet at the top.

```figure
(still (m6p4-face 132 92 56 56 #f))
(if (>= (said) 1)
  (begin
    (m6p4-tri 132 92 188 92 160 22 #f)
    (m6p4-tri 132 148 188 148 160 218 #f)
    (m6p4-tri 132 92 132 148 62 120 #f)
    (m6p4-tri 188 92 188 148 258 120 #f)))
(if (>= (said) 2) (text 30 45 "tips meet" 'left 'small 'bold))
```

---

## A triangular pyramid

A pyramid can have a triangle for its base. Then all 4 of its faces
are triangles.

Its net can be one big triangle, cut into 4 smaller ones. The middle
one is the base.

Fold the 3 corners up, and they meet at the top.

```figure
(still
  (text 160 40 "4 triangles" 'centre 'body 'bold)
  (m6p4-tri 100 190 220 190 160 86 #f))
(if (>= (said) 1) (path '(130 138 190 138 160 190 130 138) 'ink 1))
(if (>= (said) 2) (text 160 68 "fold the 3 corners up" 'centre 'small))
```

---

## Prism or pyramid?

So how do you tell them apart? A prism has 2 matching bases, joined by
rectangles.

A pyramid has 1 base, and triangles that meet at a point.

Counting faces is not enough. A triangular prism and a square pyramid
both have 5 faces. So look at the shapes of the faces too.

```figure
(still (text 160 50 "prism: 2 bases, rectangles" 'centre 'body))
(if (>= (said) 1) (text 160 85 "pyramid: 1 base, triangles" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 135 "both have 5 faces:" 'centre 'small 'bold)
    (text 160 160 "2 triangles + 3 rectangles" 'centre 'small)
    (text 160 182 "1 square + 4 triangles" 'centre 'small)))
```

---

## An example, slowly

Which solid has a net of 1 square and 4 triangles?

There is only 1 square, so there is only 1 base.

The other faces are triangles. So it is a pyramid, and its base is a
square: a square pyramid.

What about 2 squares and 4 triangles? That cannot fold into a pyramid,
because a pyramid has only one base.

```figure
(still
  (m6p4-tri 132 92 188 92 160 22 #f)
  (m6p4-tri 132 148 188 148 160 218 #f)
  (m6p4-tri 132 92 132 148 62 120 #f)
  (m6p4-tri 188 92 188 148 258 120 #f))
(if (>= (said) 1) (rect 133 93 54 54 'warm))
(m6p4-face 132 92 56 56 #f)
(if (>= (said) 2) (text 30 45 "a square pyramid" 'left 'small 'bold))
(if (>= (said) 3) (text 30 200 "2 squares: no" 'left 'small))
```

---

## In short

A prism has 2 matching, parallel bases, joined by rectangles. A
triangular prism has 2 triangles and 3 rectangles.

A pyramid has 1 base, and triangles that meet at one point. A square
pyramid has 1 square and 4 triangles.

To name a solid from its net, count the bases, and look at the other
faces.

```figure
(still
  (text 160 50 "prism: 2 matching bases" 'centre 'body 'bold)
  (text 160 75 "triangular: 2 triangles, 3 rectangles" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 120 "pyramid: 1 base, a point" 'centre 'body 'bold)
    (text 160 145 "square: 1 square, 4 triangles" 'centre 'small)))
(if (>= (said) 2) (text 160 195 "count the bases" 'centre 'body))
```
