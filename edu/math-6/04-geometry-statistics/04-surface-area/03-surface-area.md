# Surface area

```lesson
(objective "Find the surface area of a rectangular prism by adding the areas of the faces in its net, and of a cube as 6s^2.")
(standards "6.G.A.4" "6.EE.A.2c")
(minutes 25)
(keywords "surface area")
```

You can find how much material covers a box by adding the areas of the faces in its net.

The **surface area** of a solid is the total area of all its faces. It is measured in square units.

Here is the net of a rectangular prism 4 by 3 by 2 again, with the area of each face.

```figure
(m6p4-face 88 30 64 32 "8")
(m6p4-face 88 62 64 48 "12")
(m6p4-face 88 110 64 32 "8")
(m6p4-face 88 142 64 48 "12")
(m6p4-face 40 110 48 32 "6")
(m6p4-face 152 110 48 32 "6")
(text 214 60 "4 by 3: 12" 'small)
(text 214 80 "4 by 2: 8" 'small)
(text 214 100 "3 by 2: 6" 'small)
(caption "Each face's area, in square units")
```

```check
(number
  (ask "What is the surface area of the prism?")
  (answer 52) (unit "square units") (from "12 + 12 + 8 + 8 + 6 + 6")
  (wrong-if 26 "26 is only 3 faces, 12 + 8 + 6. Each face has a matching face opposite it: double it.")
  (wrong-if 24 "24 is the volume, 4 · 3 · 2, in cubic units. Surface area adds the faces.")
  (hint "Add all 6 faces.")
  (hint "12 + 12 + 8 + 8 + 6 + 6 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.4: use the nets to find the surface area of these figures")
```

---

## In pairs

Opposite faces match, so you can find 3 faces and double:

$$ 2 * (12 + 8 + 6) = 2 * 26 = 52 $$

```check
(number
  (ask "A box is 5 cm by 2 cm by 1 cm. What is its surface area?")
  (answer 34) (unit "square cm") (from "2 * (5 * 2 + 5 * 1 + 2 * 1)")
  (wrong-if 17 "17 is 3 faces, 10 + 5 + 2. Each has a matching face: double it.")
  (wrong-if 10 "10 is the volume in cubic cm. Surface area adds the areas of the 6 faces.")
  (hint "Faces: 5 · 2 = 10, 5 · 1 = 5, 2 · 1 = 2.")
  (hint "2 · (10 + 5 + 2) = ?"))
```

---

## A cube

A cube with edges s has 6 matching square faces. Each has an area of $s^2$. So, with S for the surface area:

$$ S = 6 s^2 $$

```check
(number
  (ask "A cube has edges 5 inches long. What is its surface area?")
  (answer 150) (unit "square in") (from "6 * 5^2")
  (wrong-if 125 "125 is the volume, 5 · 5 · 5. Surface area is 6 faces of 5 · 5.")
  (wrong-if 900 "That is (6 · 5)^2. Square the edge first, then multiply by 6: 6 · 25.")
  (wrong-if 30 "That is 6 · 5. Each face is a square with area 5^2 = 25.")
  (hint "One face: 5^2 = 25.")
  (hint "6 · 25 = ?"))
```

---

## A worked example

```example
(example
  (problem "Find the surface area of a box 6 in by 4 in by 2.5 in.")
  (step "Top and bottom: 6 · 4 = 24 each.")
  (step "Front and back: 6 · 2.5 = 15 each.")
  (step "Two ends: 4 · 2.5 = 10 each.")
  (step "Surface area: 2 · (24 + 15 + 10) = 2 · 49 = 98.")
  (answer "98 square inches."))
```

Now one for you.

```check
(number
  (ask "A box is 8 cm by 5 cm by 3 cm. What is its surface area?")
  (answer 158) (unit "square cm") (from "2 * (8 * 5 + 8 * 3 + 5 * 3)")
  (wrong-if 79 "79 is half: 40 + 24 + 15. Double it for the 3 matching faces.")
  (wrong-if 120 "120 is the volume, 8 · 5 · 3, in cubic cm.")
  (hint "Faces: 40, 24 and 15, each twice."))
```

---

## Practice

```check
(number
  (ask "A cube has edges 3 m long. What is its surface area?")
  (answer 54) (unit "square m") (from "6 * 3^2")
  (wrong-if 27 "27 is the volume, 3^3. Surface area is 6 · 3^2.")
  (hint "6 · 9 = ?"))
```

```check
(number
  (ask "A cube has edges 1/2 ft long. What is its surface area, in square feet?")
  (answer 1.5) (unit "square ft") (from "6 * (1/2)^2")
  (wrong-if 3 "That uses 6 · (1/2). Each face is (1/2) · (1/2) = 1/4 square foot.")
  (wrong-if 0.125 "1/8 is the volume in cubic feet. Surface area is 6 faces of 1/4.")
  (hint "One face: (1/2)^2 = 1/4.")
  (hint "6 · (1/4) = ?"))
```

```check
(choice
  (ask "Why is surface area in square units, not cubic units?")
  (right "It adds areas of flat faces.")
  (wrong "Because a box has 6 faces." "The number of faces does not set the unit. Each face is a flat area, measured in square units.")
  (wrong "It is in cubic units, like volume." "Volume fills the inside. Surface area covers the outside, so it is an area.")
  (hint "What do you measure on each face?"))
```

Surface area is the total area of the faces: add the faces of the net, or use $6s^2$ for a cube.
