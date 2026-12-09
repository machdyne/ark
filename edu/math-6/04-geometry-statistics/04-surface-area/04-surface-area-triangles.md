# Surface area with triangles

```lesson
(objective "Find the surface area of a triangular prism and of a pyramid from a net with every length given, such as a square pyramid with base 4 and triangles of height 5.")
(standards "6.G.A.4")
(minutes 25)
```

You find the surface area of a prism or pyramid the same way: add the areas of all the faces in its net.

This square pyramid has a base 4 by 4. Each triangle has a base of 4 and a height of 5.

```figure
(m6p4-face 132 92 56 56 "4 by 4")
(m6p4-tri 132 92 188 92 160 22 #f)
(m6p4-tri 132 148 188 148 160 218 #f)
(m6p4-tri 132 92 132 148 62 120 #f)
(m6p4-tri 188 92 188 148 258 120 #f)
(line 160 22 160 92 'cool 1.5)
(m6p4-right 160 92 0)
(text 166 62 "5" 'small)
(caption "Drawn 14 units to 1 unit")
```

- The square: $4 * 4 = 16$.
- Each triangle: $(1/2) * 4 * 5 = 10$.

```check
(number
  (ask "What is the surface area of the square pyramid?")
  (answer 56) (unit "square units") (from "4 * 4 + 4 * ((1/2) * 4 * 5)")
  (wrong-if 96 "That counts each triangle as 4 · 5 = 20. A triangle is half: 10.")
  (wrong-if 40 "40 is the 4 triangles alone. Add the square base, 16.")
  (wrong-if 26 "That counts only 1 triangle. There are 4, one on each side of the square.")
  (hint "16 + 4 · 10 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.4: use the nets to find the surface area of these figures")
```

---

## A triangular prism

This triangular prism has right-triangle bases with sides 3, 4 and 5. It is 6 units long.

```figure
(m6p4-face 60 84 36 72 "3 by 6")
(m6p4-face 96 84 48 72 "4 by 6")
(m6p4-face 144 84 60 72 "5 by 6")
(m6p4-tri 96 84 144 84 96 48 #f)
(m6p4-tri 96 156 144 156 96 192 #f)
(text 224 110 "triangles:" 'small)
(text 224 128 "sides 3, 4, 5" 'small)
(caption "Drawn 12 units to 1 unit")
```

- Each triangle: the sides 3 and 4 meet at the right angle, so $(1/2) * 3 * 4 = 6$.
- The rectangles: $3 * 6 = 18$, $4 * 6 = 24$ and $5 * 6 = 30$.

```check
(number
  (ask "What is the surface area of the triangular prism?")
  (answer 84) (unit "square units") (from "2 * 6 + 18 + 24 + 30")
  (wrong-if 78 "That counts only 1 triangle. A prism has 2 matching bases: 6 + 6.")
  (wrong-if 72 "72 is the 3 rectangles alone. Add the 2 triangles, 6 each.")
  (wrong-if 96 "That counts each triangle as 3 · 4 = 12. A triangle is half: 6.")
  (hint "Triangles: 6 + 6. Rectangles: 18 + 24 + 30."))
```

---

## A worked example

```example
(example
  (problem "A tent is a triangular prism. Each end is a triangle with base 6 ft, height 4 ft and slanted sides 5 ft. The tent is 8 ft long. Find its surface area, floor included.")
  (step "2 triangles: 2 · (1/2) · 6 · 4 = 24.")
  (step "Floor: 6 · 8 = 48.")
  (step "2 slanted sides: 2 · 5 · 8 = 80.")
  (step "Total: 24 + 48 + 80 = 152.")
  (answer "152 square feet."))
```

```check
(number
  (ask "How much cloth does the same tent use without a floor?")
  (answer 104) (unit "square ft") (from "152 - 48")
  (wrong-if 200 "That adds the floor again. Without a floor, take the floor away: 152 - 48.")
  (hint "The floor is 6 · 8 = 48 square feet."))
```

---

## A triangular pyramid

A triangular pyramid has 4 triangular faces. In this one, all 4 match: each has a base of 4 cm and a height of 3.5 cm.

```check
(number
  (ask "What is its surface area?")
  (answer 28) (unit "square cm") (from "4 * ((1/2) * 4 * 3.5)")
  (wrong-if 7 "7 is one face. There are 4 matching faces.")
  (wrong-if 56 "That counts each triangle as 4 · 3.5 = 14. A triangle is half: 7.")
  (hint "One face: (1/2) · 4 · 3.5 = 7."))
```

---

## Practice

```check
(number
  (ask "A square pyramid has a base 6 cm by 6 cm. Each triangle has a base of 6 cm and a height of 4 cm. What is its surface area?")
  (answer 84) (unit "square cm") (from "6 * 6 + 4 * ((1/2) * 6 * 4)")
  (wrong-if 48 "48 is only the 4 triangles. Add the square base, 36.")
  (wrong-if 132 "That counts each triangle as 6 · 4. A triangle is half: 12.")
  (hint "36 + 4 · 12 = ?"))
```

```check
(number
  (ask "A triangular prism has 2 triangles of 10 square inches each and 3 rectangles of 20, 24 and 30 square inches. What is its surface area?")
  (answer 94) (unit "square in") (from "2 * 10 + 20 + 24 + 30")
  (wrong-if 84 "That counts only 1 triangle. A prism has 2 bases.")
  (hint "10 + 10 + 20 + 24 + 30 = ?"))
```

For any prism or pyramid, find the area of every face in its net and add them.
