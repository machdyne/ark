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
