# Packing a prism with small cubes

```lesson
(objective "Find the volume of a rectangular prism with fraction edges by packing it with cubes of edge 1/2 and counting them, and show it equals the product of the edge lengths.")
(standards "6.G.A.2")
(minutes 25)
```

You can find the volume of a prism with fraction edges by filling it with cubes of edge 1/2 unit and counting them.

This rectangular prism is $2 1/2$ units long, 1 unit wide and $1 1/2$ units tall. Cubes with edges 1/2 unit pack it with no gaps:

- $2 1/2$ units hold 5 halves across;
- 1 unit holds 2 halves back;
- $1 1/2$ units hold 3 halves up.

```figure
(m6p4-box 60 190 5 2 3 26)
(text 125 210 "2 1/2" 'centre 'small)
(text 52 155 "1 1/2" 'right 'small)
(text 222 188 "1" 'small)
(caption "A drawing of the solid prism, packed with 1/2-unit cubes")
```

```check
(number
  (ask "How many cubes with edges 1/2 unit fill the prism?")
  (answer 30) (unit "cubes") (from "5 * 2 * 3")
  (wrong-if 10 "10 is one layer, 5 · 2. There are 3 layers up.")
  (wrong-if 15 "15 is the front face, 5 · 3. There are 2 cubes from front to back.")
  (hint "5 across, 2 back, 3 up.")
  (hint "5 · 2 · 3 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.2: find the volume by packing it with unit cubes of the appropriate unit fraction edge lengths, and show that the volume is the same as would be found by multiplying the edge lengths")
```

---

## From cubes to cubic units

Each small cube is 1/8 cubic unit, because 8 of them fill a unit cube. So 30 of them are:

$$ 30 * (1/8) = 30/8 = 3 3/4 $$

```check
(number
  (ask "A prism holds 12 cubes with edges 1/2 unit. What is its volume, in cubic units?")
  (answer 1.5) (unit "cubic units") (from "12 / 8")
  (wrong-if 6 "That counts each small cube as 1/2 cubic unit. Each is 1/8: 8 fill a unit cube.")
  (wrong-if 12 "12 is the number of small cubes. Each one is only 1/8 cubic unit.")
  (hint "Every 8 small cubes make 1 cubic unit.")
  (hint "12 ÷ 8 = ?"))
```

---

## The same as multiplying the edges

Multiply the edge lengths of the prism:

$$ 2 1/2 * 1 * 1 1/2 = (5/2) * 1 * (3/2) = 15/4 = 3 3/4 $$

That is the same as counting: 30 small cubes, $30/8 = 3 3/4$ cubic units. Counting halves gives $5 * 2 * 3$ on top and $2 * 2 * 2 = 8$ below, just as multiplying the fractions does.

```check
(choice
  (ask "A prism is 1 1/2 by 1 by 1/2 units. Which is its volume?")
  (right "3/4 cubic unit: 6 small cubes, and 6/8 = 3/4" (true "(3/2) * 1 * (1/2) = 6/8"))
  (wrong "6 cubic units" "6 is the number of cubes with edges 1/2. Each is 1/8 cubic unit, so 6/8.")
  (wrong "3 cubic units" "That adds the edges: 1 1/2 + 1 + 1/2. Volume multiplies them.")
  (hint "Count halves: 3 across, 2 back, 1 up.")
  (hint "(3/2) · 1 · (1/2) = ?"))
```

---

## A worked example

```example
(example
  (problem "A prism is 2 by 1 1/2 by 1 units. Find its volume by packing it with 1/2-unit cubes.")
  (step "Halves along each edge: 4 across, 3 back, 2 up.")
  (step "Cubes: 4 · 3 · 2 = 24.")
  (step "Volume: 24 · (1/8) = 3 cubic units.")
  (step "Check: 2 · 1 1/2 · 1 = 3.")
  (answer "3 cubic units."))
```

Now one for you.

```check
(number
  (ask "A prism is 1/2 by 1/2 by 3 units. How many cubes with edges 1/2 unit fill it?")
  (answer 6) (unit "cubes") (from "1 * 1 * 6")
  (wrong-if 3 "3 units hold 6 halves, not 3.")
  (hint "Halves: 1 across, 1 back, 6 up."))
```

---

## Practice

```check
(number
  (ask "What is the volume of that 1/2 by 1/2 by 3 prism, in cubic units?")
  (answer 0.75) (unit "cubic units") (from "(1/2) * (1/2) * 3")
  (wrong-if 6 "6 is the number of small cubes. Each is 1/8 cubic unit: 6/8.")
  (wrong-if 4 "That adds the edges. Multiply them: (1/2) · (1/2) · 3.")
  (hint "6 small cubes · 1/8 = ?"))
```

```check
(number
  (ask "A box is 3 by 2 by 1 1/2 units. How many cubes with edges 1/2 unit fill it?")
  (answer 72) (unit "cubes") (from "6 * 4 * 3")
  (wrong-if 9 "9 is the volume in cubic units. Each cubic unit holds 8 small cubes.")
  (wrong-if 18 "That counts 3 · 2 · 3. Count halves on every edge: 6 across, 4 back, 3 up.")
  (hint "Halves: 6, 4 and 3."))
```

```check
(number
  (ask "Check: what is 3 · 2 · 1 1/2, the volume of that box in cubic units?")
  (answer 9) (unit "cubic units") (from "3 * 2 * (3/2)")
  (wrong-if 72 "72 is the number of small cubes. 72 ÷ 8 = 9 cubic units.")
  (hint "6 · 1 1/2 = ?"))
```

Packing with 1/2-unit cubes and multiplying the edge lengths give the same volume.
