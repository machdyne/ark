# Volume problems

```lesson
(objective "Solve real-world volume problems with fraction edges, including finding a missing edge by dividing, such as the height of a box with volume 6 cubic feet and base 2 1/2 square feet.")
(standards "6.G.A.2")
(minutes 25)
```

You can use volume formulas to answer real questions, and divide to find a missing edge.

A fish tank is 2 feet long, $1 1/2$ feet wide and $1 1/4$ feet tall.

```figure
(m6p4-boxo 80 190 2 1.5 1.25 70)
(text 150 210 "2 ft" 'centre 'small)
(text 72 150 "1 1/4 ft" 'right 'small)
(text 250 190 "1 1/2 ft" 'small)
(caption "A drawing of the tank, 70 units to 1 foot")
```

```check
(number
  (ask "What is the volume of the tank?")
  (answer 3.75) (unit "cubic ft") (from "2 * (3/2) * (5/4)")
  (wrong-if 4.75 "That adds the edges. Volume multiplies them.")
  (wrong-if 3 "That is 2 · 1 1/2 alone, the base. Multiply by the height 1 1/4 too.")
  (hint "2 · 1 1/2 = 3.")
  (hint "3 · 1 1/4 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.2: apply V = l w h and V = b h in the context of solving real-world and mathematical problems")
```

---

## A missing edge

A box has a volume of 6 cubic feet. Its base has an area of $2 1/2$ square feet. How tall is it?

Put what you know into $V = bh$:

$$ 6 = 2 1/2 * h $$

This is an equation $px = q$. Divide both sides by $2 1/2$:

$$ h = 6 ÷ (5/2) = 6 * (2/5) = 12/5 = 2 2/5 $$

```check
(choice
  (ask "Check h = 2 2/5 = 2.4 by putting it back. What is 2 1/2 · 2.4?")
  (right "6, the volume, so h = 2.4 ft is right" (true "2.5 * 2.4 = 6"))
  (wrong "15" (false "2.5 * 2.4 = 15") "15 is 6 · 2 1/2. Here you multiply the base area by the height: 2.5 · 2.4.")
  (wrong "4.9" (false "2.5 * 2.4 = 4.9") "That adds. Multiply the base area by the height.")
  (hint "2.5 · 2 = 5 and 2.5 · 0.4 = 1."))
```

---

## Another missing edge

```check
(number
  (ask "A box has a volume of 15 cubic inches. It is 4 inches long and 2 1/2 inches wide. How tall is it?")
  (answer 1.5) (unit "in") (from "15 / (4 * (5/2))")
  (wrong-if 150 "That multiplies. The volume is already the product, so divide by the base area, 10.")
  (wrong-if 8.5 "That subtracts the edges. Find the base area, 4 · 2 1/2 = 10, then solve 10h = 15.")
  (hint "Base: 4 · 2 1/2 = 10 square inches.")
  (hint "10h = 15, so h = 15 ÷ 10."))
```

---

## A worked example

```example
(example
  (problem "A sandbox is 4 ft by 3 ft. Sand fills it 1/2 ft deep. Sand comes in bags of 1/2 cubic foot. How many bags are needed?")
  (step "Volume of sand: 4 · 3 · (1/2) = 6 cubic feet.")
  (step "Bags: 6 ÷ (1/2) = 12.")
  (answer "12 bags of sand."))
```

Now one for you.

```check
(number
  (ask "A planter is 3 ft by 1 ft and is filled with soil 2/3 ft deep. Soil comes in bags of 1/2 cubic foot. How many bags are needed?")
  (answer 4) (unit "bags") (from "(3 * 1 * (2/3)) / (1/2)")
  (wrong-if 1 "That multiplies 2 · (1/2). Find how many 1/2s fit in 2: divide, 2 ÷ (1/2).")
  (wrong-if 2 "2 is the volume in cubic feet. Each bag holds only 1/2 cubic foot.")
  (hint "Volume: 3 · 1 · (2/3) = 2 cubic feet.")
  (hint "2 ÷ (1/2) = ?"))
```

---

## Practice

```check
(number
  (ask "How many cubes with edges 1/2 inch fit in a box 3 in by 2 in by 1 1/2 in?")
  (answer 72) (unit "cubes") (from "6 * 4 * 3")
  (wrong-if 9 "9 is the volume in cubic inches. Each cubic inch holds 8 of the small cubes.")
  (hint "Halves along each edge: 6, 4 and 3."))
```

```check
(number
  (ask "A drawer is 2 ft long, 1 1/2 ft wide and 1/2 ft deep. What is its volume?")
  (answer 1.5) (unit "cubic ft") (from "2 * (3/2) * (1/2)")
  (wrong-if 4 "That adds the edges. Multiply them.")
  (hint "2 · 1 1/2 = 3, then 3 · (1/2)."))
```

```check
(number
  (ask "A tank holds 12 cubic feet. Its base is 3 ft by 2 1/2 ft. How deep is it?")
  (answer 1.6) (unit "ft") (from "12 / (3 * (5/2))")
  (wrong-if 90 "That multiplies. Divide the volume by the base area.")
  (wrong-if 6.5 "That subtracts. Base area: 3 · 2 1/2 = 7 1/2. Solve 7 1/2 · h = 12.")
  (hint "Base area: 3 · 2 1/2 = 7 1/2.")
  (hint "12 ÷ 7 1/2 = 12 · (2/15)"))
```

Multiply the edges to find a volume; divide the volume by the base area to find a missing height.
