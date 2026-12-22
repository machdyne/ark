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

# Lecture

## Covering a box

You want to cover a box in paper, with no paper wasted. How much paper
covers it exactly?

You need the area of every face, added up. That total is called the
surface area of the solid.

Surface area is an area, so it is measured in square units, such as
square inches.

```figure
(still
  (text 160 40 "how much paper?" 'centre 'body 'bold)
  (m6p4-boxo 70 170 4 3 2 30))
(if (>= (said) 1) (text 160 195 "surface area: all the faces" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "in square units" 'centre 'small))
```

---

## The net shows every face

Earlier, you saw a net of a box 4 by 3 by 2. The net shows every
face, flat.

Find the area of each face. The 4 by 3 faces are 12 square units. The
4 by 2 faces are 8. The 3 by 2 faces are 6.

Add all 6 faces: 12 plus 12, plus 8 plus 8, plus 6 plus 6. That is 52.
The surface area is 52 square units.

```figure
(still
  (m6p4-face 88 30 64 32 #f)
  (m6p4-face 88 62 64 48 #f)
  (m6p4-face 88 110 64 32 #f)
  (m6p4-face 88 142 64 48 #f)
  (m6p4-face 40 110 48 32 #f)
  (m6p4-face 152 110 48 32 #f))
(if (>= (said) 1)
  (begin
    (text 120 51 "8" 'centre 'small 'bold)
    (text 120 91 "12" 'centre 'small 'bold)
    (text 120 131 "8" 'centre 'small 'bold)
    (text 120 171 "12" 'centre 'small 'bold)
    (text 64 131 "6" 'centre 'small 'bold)
    (text 176 131 "6" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 260 80 "total:" 'centre 'small)
    (text 260 100 "52 square" 'centre 'small 'bold)
    (text 260 116 "units" 'centre 'small 'bold)))
```

---

## In pairs

There is a shortcut. Opposite faces of a box match, so the faces come
in 3 pairs.

Find one face from each pair: 12, 8 and 6. They add up to 26.

Then double it. 2 times 26 is 52, the same as before.

A common slip is to stop at 26. That covers only half of the box.

```figure
(still (text 160 40 "3 pairs of matching faces" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 90 "12 + 8 + 6 = 26"))
(if (>= (said) 2) (math 160 135 "2 * 26 = 52" 24))
(if (>= (said) 3) (text 160 195 "26: only half the box" 'centre 'body))
```

---

## Area, not volume

Do not mix up surface area and volume. The volume of this box is 4
times 3 times 2, which is 24 cubic units.

Volume fills the inside, with cubes. Surface area covers the outside,
with squares.

So 24 cubic units and 52 square units measure different things. Paint
needs surface area. Sand needs volume.

```figure
(still
  (m6p4-boxo 40 170 4 3 2 24)
  (text 238 70 "volume: 24" 'centre 'small 'bold)
  (text 238 86 "cubic units" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 238 120 "inside: cubes" 'centre 'small)
    (text 238 138 "outside: squares" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "paint: surface area   sand: volume" 'centre 'small 'bold))
```

---

## A cube

A cube is easier. All 6 of its faces are matching squares.

If each edge is s, one face has an area of s squared. So, with S for
the surface area, S equals 6 times s squared.

Try s equal to 4. One face is 4 squared, which is 16. Six faces are 6
times 16, which is 96 square units.

Square first, then multiply by 6. Taking 6 times 4 and then squaring
gives 576, which is far too big.

```figure
(still
  (m6p4-face 50 60 30 30 #f)
  (m6p4-face 20 90 30 30 #f)
  (m6p4-face 50 90 30 30 #f)
  (m6p4-face 80 90 30 30 #f)
  (m6p4-face 110 90 30 30 #f)
  (m6p4-face 50 120 30 30 #f)
  (text 80 180 "6 squares" 'centre 'small))
(if (>= (said) 1) (math 230 60 "S = 6s^2" 24))
(if (>= (said) 2)
  (begin
    (for-range 0 4 (lambda (i) (text (+ 35 (* 30 i)) 110 "16" 'centre 'small)))
    (text 65 80 "16" 'centre 'small)
    (text 65 140 "16" 'centre 'small)
    (math 230 110 "6 * 4^2 = 96")))
(if (>= (said) 3)
  (begin
    (math 230 165 "(6 * 4)^2 = 576" 18)
    (text 230 200 "too big" 'centre 'small)))
```

---

## An example, slowly

Here is one to do slowly: a box 6 inches by 4 inches by 2.5 inches.

The top and the bottom are 6 by 4. Each is 24 square inches.

The front and the back are 6 by 2.5. Each is 15. The two ends are 4
by 2.5. Each is 10.

One of each is 24 plus 15 plus 10, which is 49. Double it: 98 square
inches.

```figure
(still
  (m6p4-boxo 80 180 6 4 2.5 22)
  (text 146 198 "6 in" 'centre 'small)
  (text 72 155 "2.5 in" 'right 'small)
  (text 236 192 "4 in" 'left 'small))
(if (>= (said) 1) (text 160 30 "top, bottom: 24" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 48 "front, back: 15" 'centre 'small)
    (text 160 66 "2 ends: 10" 'centre 'small)))
(if (>= (said) 3) (text 160 214 "2 · 49 = 98 square inches" 'centre 'small 'bold))
```

---

## Wrapping a gift

Back to wrapping. A gift box is 10 inches long, 8 inches wide and 2
inches tall.

The faces are 10 by 8, which is 80; 10 by 2, which is 20; and 8 by 2,
which is 16.

That is 116 for one of each. Double it: 232 square inches of paper, if
nothing overlaps.

```figure
(still
  (m6p4-boxo 70 170 10 8 2 14)
  (text 140 188 "10 in" 'centre 'small)
  (text 62 160 "2 in" 'right 'small)
  (text 247 160 "8 in" 'left 'small))
(if (>= (said) 1) (text 160 40 "faces: 80, 20, 16" 'centre 'body))
(if (>= (said) 2) (text 160 70 "2 · 116 = 232 square inches" 'centre 'small 'bold))
```

---

## In short

Surface area is the total area of all the faces of a solid. It is
measured in square units.

For a box, find the 3 different faces, add them, and double.

For a cube, S equals 6 times s squared.

```figure
(still (text 160 50 "the area of all the faces" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 110 "2 * (12 + 8 + 6) = 52"))
(if (>= (said) 2) (math 160 170 "S = 6s^2" 24))
```
