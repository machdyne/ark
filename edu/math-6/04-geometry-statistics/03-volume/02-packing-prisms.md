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

# Lecture

## A bigger box

Last time, you saw that 8 cubes with edges of one half unit fill a
unit cube. So each one is one eighth of a cubic unit.

Now use them to fill a bigger box. This rectangular prism is 2 and a
half units long, 1 unit wide, and 1 and a half units tall.

This is a drawing of a solid. The edges that go back are drawn shorter
and slanted.

```figure
(still (text 160 45 "a small cube: 1/8 cubic unit" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (m6p4-boxo 60 190 2.5 1 1.5 52)
    (text 125 210 "2 1/2" 'centre 'small)
    (text 52 155 "1 1/2" 'right 'small)
    (text 222 188 "1" 'small)))
(if (>= (said) 2) (text 160 75 "a drawing of a solid" 'centre 'small))
```

---

## Halves along each edge

Fill it with the small cubes. How many fit along each edge?

2 and a half units hold 5 halves. So 5 cubes fit across.

1 unit holds 2 halves, so 2 cubes fit from front to back. And 1 and a
half units hold 3 halves, so 3 cubes fit up.

```figure
(still (m6p4-box 60 190 5 2 3 26))
(if (>= (said) 1) (text 125 210 "5 across" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 52 155 "3 up" 'right 'small 'bold)
    (text 218 180 "2 back" 'left 'small 'bold)))
```

---

## Count by layers

Count them layer by layer. The bottom layer is 5 across and 2 back.
That is 10 cubes.

There are 3 layers like that. 3 times 10 is 30. So 30 small cubes fill
the prism.

```figure
(m6p4-box 60 190 5 2 (if (>= (said) 1) 3 1) 26)
(text 255 60 "1 layer: 10" 'centre 'small)
(if (>= (said) 1) (text 255 85 "3 layers: 30" 'centre 'small 'bold))
```

---

## From cubes to cubic units

But 30 is a count of small cubes, not the volume in cubic units. Each
small cube is only one eighth of a cubic unit.

So the volume is 30 eighths. Every 8 small cubes make 1 cubic unit. 24
of them make 3 cubic units, and 6 are left over.

6 eighths is 3 quarters. So the volume is 3 and 3 quarters cubic
units.

```figure
(still (math 160 50 "30 * (1/8) = 30/8"))
(if (>= (said) 1)
  (begin
    (text 160 100 "24 cubes: 3 cubic units" 'centre 'body)
    (text 160 125 "6 left: 6/8" 'centre 'body)))
(if (>= (said) 2) (math 160 175 "30/8 = 3 3/4" 24))
```

---

## Multiply the edges

Now multiply the three edge lengths instead.

2 and a half is 5 halves, and 1 and a half is 3 halves. So the product
is 5 halves, times 1, times 3 halves.

That is 15 quarters, which is 3 and 3 quarters. It is the same volume
as counting gave.

```figure
(still (math 160 50 "2 1/2 * 1 * 1 1/2"))
(if (>= (said) 1) (math 160 100 "(5/2) * 1 * (3/2)"))
(if (>= (said) 2)
  (begin
    (math 160 150 "= 15/4 = 3 3/4" 24)
    (text 160 195 "the same as counting" 'centre 'small 'bold)))
```

---

## Why they agree

Why do the two ways agree? Write the 1 unit as 2 halves.

Then the tops of the fractions are 5, 2 and 3. Their product, 30,
counts the small cubes.

The bottoms are 2, 2 and 2. Their product, 8, is how many small cubes
fill a unit cube. So the product is 30 eighths, just as you counted.

```figure
(still (math 160 55 "(5/2) * (2/2) * (3/2)"))
(if (>= (said) 1) (text 160 110 "tops: 5, 2, 3 make 30 cubes" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 140 "bottoms: 2, 2, 2 make 8" 'centre 'small)
    (math 160 185 "30/8" 24)))
```

---

## Three slips

Three slips are common. One is to count only one layer, 10, or only
the front, 15.

Another is to give 30 as the volume. 30 is the number of small cubes.
Divide by 8 to get cubic units.

The last is to add the edges. 2 and a half plus 1 plus 1 and a half is
5, but volume multiplies the edges.

```figure
(text 160 60 "10 or 15: not every cube" 'centre 'body)
(if (>= (said) 1) (text 160 110 "30: cubes, not cubic units" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 160 "5: added, not multiplied" 'centre 'body)
    (text 160 205 "volume: 3 3/4 cubic units" 'centre 'small 'bold)))
```

---

## An example, slowly

Find the volume of a prism 2 by 1 and a half by 1 units, by packing
it.

Count halves along each edge: 4 across, 3 back and 2 up.

That makes 4 times 3 times 2, or 24 small cubes. 24 eighths is 3
cubic units.

Check by multiplying the edges: 2 times 1 and a half is 3, and 3 times
1 is 3. The two ways agree.

```figure
(still
  (m6p4-box 40 190 4 3 2 26)
  (text 92 208 "2" 'centre 'small)
  (text 32 168 "1" 'right 'small)
  (text 184 182 "1 1/2" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 245 70 "4 across" 'centre 'small)
    (text 245 88 "3 back" 'centre 'small)
    (text 245 106 "2 up" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 245 140 "24 cubes" 'centre 'small 'bold)
    (text 245 160 "24/8 = 3" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 212 "check: 2 times 1 1/2 times 1 = 3" 'centre 'small))
```

---

## A toy chest

Packing like this works for real boxes too. Say a toy chest is 2 and a
half feet long, 1 foot wide and 1 and a half feet tall.

It is the same shape as the first prism. So it holds 3 and 3 quarters
cubic feet.

That is 30 cubes with edges of half a foot, which is 6 inches.

```figure
(still
  (m6p4-boxo 60 190 2.5 1 1.5 52)
  (text 125 210 "2 1/2 ft" 'centre 'small)
  (text 38 150 "1 1/2" 'centre 'small)
  (text 38 164 "ft" 'centre 'small)
  (text 222 188 "1 ft" 'small))
(if (>= (said) 1) (text 160 50 "3 3/4 cubic feet" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 75 "30 cubes, edges 6 in" 'centre 'small))
```

---

## In short

To find the volume of a prism with fraction edges, pack it with cubes
of edge one half. Count them: across, back and up.

Each small cube is one eighth of a cubic unit, so divide the count
by 8.

Multiplying the edge lengths gives the same volume.

```figure
(still (m6p4-box 60 190 5 2 3 26))
(text 255 70 "30 cubes" 'centre 'body)
(if (>= (said) 1) (math 255 110 "30/8"))
(if (>= (said) 2) (text 255 150 "= 3 3/4" 'centre 'body 'bold))
```
