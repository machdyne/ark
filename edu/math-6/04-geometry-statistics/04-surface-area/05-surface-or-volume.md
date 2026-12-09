# Surface area or volume?

```lesson
(objective "Decide whether a real-world problem needs surface area or volume, such as wrapping a box or filling it, and solve it with the right units.")
(standards "6.G.A.4" "6.G.A.2")
(minutes 25)
```

Some problems ask how much covers a solid, and some ask how much fills it: you need to tell which.

- Cover, wrap or paint the outside: surface area, in square units.
- Fill, pack or hold inside: volume, in cubic units.

```figure
(m6p4-boxo 50 170 10 4 6 12)
(text 110 190 "10 in" 'centre 'small)
(text 42 136 "6 in" 'right 'small)
(text 198 168 "4 in" 'small)
(caption "A drawing of a gift box 10 in by 4 in by 6 in")
```

```check
(choice
  (ask "You wrap this gift box in paper. Which measure tells how much paper covers it?")
  (right "Surface area, in square inches")
  (wrong "Volume, in cubic inches" "Volume is the space inside. Paper covers the outside faces, so you need their total area.")
  (wrong "Perimeter, in inches" "Perimeter is the distance around one flat shape. Paper covers all 6 faces.")
  (hint "Paper lies on the faces."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.2 and 6.G.A.4: volume and surface area in the context of solving real-world and mathematical problems")
```

---

## Wrap it

The box's faces are $10 * 4 = 40$, $10 * 6 = 60$ and $4 * 6 = 24$ square inches, each twice.

```check
(number
  (ask "How many square inches of paper cover the box exactly?")
  (answer 248) (unit "square in") (from "2 * (10 * 4 + 10 * 6 + 4 * 6)")
  (wrong-if 240 "240 is the volume, 10 · 4 · 6, in cubic inches. Wrapping needs the surface area.")
  (wrong-if 124 "That is 3 faces. Each face has a matching face opposite it: double it.")
  (hint "2 · (40 + 60 + 24) = ?"))
```

---

## Fill it

The box is filled with 1-inch cubes of fudge. That is the space inside: the volume.

```check
(number
  (ask "How many 1-inch cubes of fudge fill the box?")
  (answer 240) (unit "cubes") (from "10 * 4 * 6")
  (wrong-if 248 "248 is the surface area, in square inches. Filling needs the volume: 10 · 4 · 6.")
  (hint "Volume: 10 · 4 · 6."))
```

---

## A worked example

```example
(example
  (problem "A wooden cube has edges 2 ft long. You paint all of its outside. One can of paint covers 12 square feet. How many cans do you need?")
  (step "Painting covers the outside: surface area.")
  (step "S = 6 · 2^2 = 6 · 4 = 24 square feet.")
  (step "Cans: 24 ÷ 12 = 2.")
  (answer "2 cans of paint."))
```

Now one for you.

```check
(number
  (ask "A sandbox is 5 ft by 4 ft. You fill it with sand 1/2 ft deep. How many cubic feet of sand do you need?")
  (answer 10) (unit "cubic ft") (from "5 * 4 * (1/2)")
  (wrong-if 20 "20 is the area of the floor. The sand is only 1/2 ft deep: 20 · (1/2).")
  (hint "Filling: volume, 5 · 4 · (1/2)."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which jobs need surface area? Choose all that are right.")
  (right "Covering a box with cloth")
  (right "Painting the walls, floor and ceiling of a room")
  (wrong "Filling a fish tank with water" "Water fills the space inside the tank. That is volume.")
  (wrong "Packing a carton with books" "Books fill the inside of the carton. That is volume.")
  (hint "Does the job cover the outside, or fill the inside?"))
```

```check
(number
  (ask "A shipping box is 3 ft by 2 ft by 2 ft. How many square feet of cardboard does it take, with no overlaps?")
  (answer 32) (unit "square ft") (from "2 * (3 * 2 + 3 * 2 + 2 * 2)")
  (wrong-if 12 "12 is the volume, in cubic feet. Cardboard covers the faces.")
  (wrong-if 16 "That is 3 faces. Double it for the matching faces.")
  (hint "Faces: 6, 6 and 4 square feet, each twice."))
```

```check
(number
  (ask "The same box is packed with cubes 1/2 ft on each edge. How many fit?")
  (answer 96) (unit "cubes") (from "6 * 4 * 4")
  (wrong-if 12 "12 is the volume in cubic feet. Each cubic foot holds 8 cubes of edge 1/2 ft.")
  (wrong-if 32 "32 is the surface area. Packing fills the inside: count halves, 6 · 4 · 4.")
  (hint "Halves along the edges: 6, 4 and 4."))
```

Covering a solid needs its surface area in square units; filling it needs its volume in cubic units.
