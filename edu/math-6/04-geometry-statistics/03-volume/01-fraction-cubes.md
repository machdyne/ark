# Cubes with fraction edges

```lesson
(objective "Show that 8 cubes with edges 1/2 unit long fill a unit cube, so each has a volume of 1/8 cubic unit, and that 27 cubes with edges 1/3 unit fill it too.")
(standards "6.G.A.2")
(minutes 20)
```

Small cubes with fraction edges fill a unit cube exactly, so each one is a fraction of a cubic unit.

A unit cube has edges 1 unit long and a volume of 1 cubic unit. Cut each edge in half. The cube splits into small cubes with edges 1/2 unit long.

```figure
(define t (toggle 'thirds "Cut into thirds"))
(if t (m6p4-box 70 200 3 3 3 40) (m6p4-box 70 200 2 2 2 60))
(text 62 144 "1 unit" 'right 'small)
(caption "A drawing of a solid unit cube")
```

The front layer is 2 cubes across and 2 cubes up. There are 2 layers, front and back.

```check
(number
  (ask "How many cubes with edges 1/2 unit fill the unit cube?")
  (answer 8) (unit "cubes") (from "2 * 2 * 2")
  (wrong-if 4 "4 is only the front layer. There is a back layer of 4 more.")
  (wrong-if 2 "Each edge holds 2 small cubes, but the cube has 3 directions: across, up and back.")
  (hint "2 across, 2 up, 2 back.")
  (hint "2 · 2 · 2 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.2: find the volume of a right rectangular prism with fractional edge lengths by packing it with unit cubes of the appropriate unit fraction edge lengths")
```

---

## The volume of one small cube

8 equal cubes fill 1 cubic unit exactly, with no gaps and no overlaps. So each one is 1/8 of a cubic unit.

You can also multiply its edges: $(1/2) * (1/2) * (1/2) = 1/8$.

```check
(fraction
  (ask "What is the volume of one cube with edges 1/2 unit long, in cubic units?")
  (answer 1 8) (equivalent)
  (true "(1/2) * (1/2) * (1/2) = 1/8")
  (wrong-if (1 2) "1/2 is the length of an edge, not the volume. 8 such cubes fill 1 cubic unit.")
  (wrong-if (3 2) "That adds the 3 edges. Volume multiplies them: (1/2) · (1/2) · (1/2).")
  (hint "8 of them make 1 cubic unit."))
```

---

## Thirds

Now cut each edge into 3 equal parts. Tick the box in the figure. The small cubes have edges 1/3 unit long.

```check
(number
  (ask "How many cubes with edges 1/3 unit fill the unit cube?")
  (answer 27) (unit "cubes") (from "3 * 3 * 3")
  (wrong-if 9 "9 is one layer. There are 3 layers, front to back.")
  (wrong-if 3 "That counts one edge. Count across, up and back: 3 · 3 · 3.")
  (hint "3 across, 3 up, 3 back."))
```

```check
(fraction
  (ask "What is the volume of one cube with edges 1/3 unit long, in cubic units?")
  (answer 1 27) (equivalent)
  (true "(1/3) * (1/3) * (1/3) = 1/27")
  (wrong-if (1 9) "1/9 is (1/3) · (1/3), only 2 edges. A cube has 3 edges to multiply: 27 small cubes fill the unit cube, so each is 1/27.")
  (wrong-if (1 3) "1/3 is an edge, not a volume.")
  (hint "27 of them make 1 cubic unit."))
```

---

## A worked example

```example
(example
  (problem "What is the volume of 3 cubes with edges 1/2 unit long?")
  (step "One such cube is 1/8 cubic unit.")
  (step "3 of them: 3 · (1/8) = 3/8.")
  (answer "3/8 cubic unit."))
```

Now one for you.

```check
(fraction
  (ask "What is the volume of 5 cubes with edges 1/2 unit long, in cubic units?")
  (answer 5 8) (equivalent)
  (true "5 * (1/8) = 5/8")
  (wrong-if (5 2) "That uses 1/2 as the volume. Each cube is 1/8 cubic unit.")
  (hint "5 · (1/8) = ?"))
```

---

## Practice

```check
(number
  (ask "Cut each edge of a unit cube into 4 equal parts. How many small cubes are there?")
  (answer 64) (unit "cubes") (from "4 * 4 * 4")
  (wrong-if 16 "16 is one layer. There are 4 layers.")
  (wrong-if 12 "That adds 4 + 4 + 4. Count the cubes: 4 · 4 · 4.")
  (hint "4 across, 4 up, 4 back."))
```

```check
(choice
  (ask "Why is a cube with edges 1/2 unit not 1/2 cubic unit?")
  (right "Halving every edge halves the cube 3 times: 8 of the small cubes fill the unit cube.")
  (wrong "It is 1/2 cubic unit, because its edges are 1/2." "2 of these small cubes are only one row. It takes 8 to fill the unit cube.")
  (wrong "It is 1/4 cubic unit, because 2 · 2 = 4." "That counts one layer. The cube has a back layer too: 2 · 2 · 2 = 8.")
  (hint "Count how many fill the unit cube."))
```

A cube with edges 1/2 unit is 1/8 cubic unit, and a cube with edges 1/3 unit is 1/27 cubic unit, because 8 or 27 of them fill a unit cube.

# Lecture

## The unit cube

Here is a cube. Each of its edges is 1 unit long. It is called a unit
cube.

Its volume, the space it fills, is 1 cubic unit. We measure volume by
counting cubes like this one.

But what if the cubes are smaller than 1 unit? Then each one is a
fraction of a cubic unit. Let's find out which fraction.

```figure
(m6p4-box 90 200 1 1 1 120)
(text 82 144 "1 unit" 'right 'small)
(if (>= (said) 1) (text 160 228 "1 cubic unit" 'centre 'body 'bold))
(if (>= (said) 2) (text 10 40 "smaller cubes?" 'left 'small))
```

---

## Cut each edge in half

Cut each edge of the unit cube in half. The cube splits into small
cubes. Each small cube has edges one half unit long.

How many are there? Look at the front layer. It is 2 across and 2 up.
That is 4.

But there is a back layer too, with 4 more. So there are 8 small cubes.

```figure
(define w (if (>= (said) 2) 2 1))
(if (>= (said) 1)
  (m6p4-box 30 200 2 w 2 60)
  (m6p4-box 30 200 2 2 2 60))
(text 90 222 "edges: 1/2 unit" 'centre 'small)
(if (>= (said) 1) (text 262 60 (if (= w 1) "front: 4" "2 layers: 8") 'centre 'body 'bold))
```

---

## One eighth each

8 equal small cubes fill the unit cube exactly. There are no gaps and
no overlaps.

So each small cube is one eighth of a cubic unit.

You can also multiply the three edges. One half times one half times
one half is one eighth.

```figure
(m6p4-box 30 200 2 2 2 60)
(text 262 60 "8 fill 1" 'centre 'body 'bold)
(if (>= (said) 1) (begin (text 262 96 "each" 'centre 'small) (math 262 122 "1/8" 18)))
(if (>= (said) 2) (math 160 226 "(1/2) * (1/2) * (1/2) = 1/8" 16))
```

---

## Why not one half?

Here is the big trap. Its edges are one half, so some people think its
volume is one half too.

But watch. Cut the cube in half one way: you get halves. Cut again the
second way: quarters. Cut the third way: eighths.

Halving every edge halves the cube three times. So it is one eighth,
not one half.

```figure
(define k (if (>= (said) 1) (min 3 (+ 1 (floor (/ (seconds) 1.5)))) 0))
(m6p4-boxo 30 200 2 2 2 60)
(if (= k 0) (m6p4-box 30 200 1 1 1 60))
(if (= k 1) (m6p4-box 30 200 1 2 2 60))
(if (= k 2) (m6p4-box 30 200 1 2 1 60))
(if (= k 3) (m6p4-box 30 200 1 1 1 60))
(if (= k 0)
  (begin
    (text 262 60 "edge 1/2:" 'centre 'small 'bold)
    (text 262 78 "volume 1/2?" 'centre 'small 'bold))
  (text 262 60 (cond ((= k 1) "halves") ((= k 2) "quarters") (else "eighths")) 'centre 'body 'bold))
(if (>= (said) 2) (text 160 228 "halved 3 times: 1/8" 'centre 'body 'bold))
```

---

## Thirds

Now cut each edge into 3 equal parts. The small cubes have edges one
third unit long.

Each layer is 3 across and 3 up: 9 cubes. And there are 3 layers. So
there are 27 small cubes.

Each one is one twenty-seventh of a cubic unit. One third times one
third times one third.

```figure
(m6p4-box 30 200 3 (if (>= (said) 1) 3 1) 3 40)
(text 90 222 "edges: 1/3 unit" 'centre 'small)
(if (>= (said) 1) (text 262 60 "9 x 3 = 27" 'centre 'body 'bold))
(if (>= (said) 2) (begin (text 262 96 "each" 'centre 'small) (math 262 122 "1/27" 18)))
```

---

## Do not stop at one layer

Watch for one more slip. Some people count just one layer, 9 cubes, and
say each cube is one ninth.

But one ninth is only two edges multiplied. A cube has three edges to
multiply: across, up and back.

So always count every layer.

```figure
(m6p4-box 30 200 3 1 3 40)
(text 250 60 "one layer: 9" 'centre 'small)
(if (>= (said) 1) (math 240 110 "(1/3) * (1/3) = 1/9" 16))
(if (>= (said) 2) (text 160 228 "across, up and back" 'centre 'body 'bold))
```

---

## An example, slowly

What is the volume of 3 cubes with edges one half unit long?

One such cube is one eighth of a cubic unit.

3 of them is 3 times one eighth. That is three eighths of a cubic unit.

Check with the picture: 3 of the 8 small cubes fill three eighths of the
unit cube.

```figure
(m6p4-boxo 30 200 2 2 2 60)
(m6p4-box 30 200 2 1 1 60)
(m6p4-box 30 140 1 1 1 60)
(if (>= (said) 1) (begin (text 262 46 "1 cube" 'centre 'small) (math 262 72 "1/8" 16)))
(if (>= (said) 2) (math 262 110 "3 * (1/8) = 3/8" 16))
```

---

## In short

Cut each edge of a unit cube in half, and 8 small cubes fill it. So
each is one eighth of a cubic unit.

Cut each edge into thirds, and 27 fill it. So each is one twenty-seventh.

To check, multiply the three edges. And count every layer.

```figure
(m6p4-box 30 190 2 2 2 40)
(m6p4-box 180 190 3 3 3 26)
(math 90 220 "1/8" 18)
(math 230 220 "1/27" 18)
(if (>= (said) 2) (text 160 40 "multiply the three edges" 'centre 'body 'bold))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.2: find the volume of a right rectangular prism with fractional edge lengths by packing it with unit cubes of the appropriate unit fraction edge lengths")
```
