# Volume formulas with fractions

```lesson
(objective "Use V = lwh and V = bh to find the volume of a rectangular prism with fraction or decimal edges, such as 2 1/2 by 1 by 1 1/2 is 3 3/4 cubic units.")
(standards "6.G.A.2")
(minutes 25)
```

The volume formulas you know for whole-number edges work for fraction and decimal edges too.

$$ V = l w h $$

Here l is the length, w the width and h the height. Packing with small cubes gave the same answer as multiplying the edges, so the formula holds for fractions.

For the prism $2 1/2$ by 1 by $1 1/2$:

$$ V = (5/2) * 1 * (3/2) = 15/4 = 3 3/4 $$

```check
(number
  (ask "A prism is 1 1/2 by 2 by 2 1/2 units. What is its volume, in cubic units?")
  (answer 7.5) (unit "cubic units") (from "(3/2) * 2 * (5/2)")
  (wrong-if 6 "That adds the edges. Volume multiplies them: (3/2) · 2 · (5/2).")
  (wrong-if 60 "60 is the number of 1/2-unit cubes. Divide by 8, or multiply the edges.")
  (hint "(3/2) · 2 = 3.")
  (hint "3 · 2 1/2 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.2: apply the formulas V = l w h and V = b h to find volumes of right rectangular prisms with fractional edge lengths")
```

---

## Base times height

The base is a rectangle, l by w. Its area is b. Then:

$$ V = b h $$

A prism with a base of $6 1/4$ square inches and a height of 2 inches has $V = 6 1/4 * 2 = 12 1/2$ cubic inches.

```check
(number
  (ask "A prism's base has an area of 4 1/2 square cm. Its height is 3 cm. What is its volume?")
  (answer 13.5) (unit "cubic cm") (from "(9/2) * 3")
  (wrong-if 7.5 "That adds. V = bh multiplies the base area by the height.")
  (wrong-if 12 "That leaves out the 1/2. 4 1/2 · 3 = 12 + 1 1/2.")
  (hint "4 1/2 · 3 = ?"))
```

---

## Decimals

Decimal edges work the same way.

```check
(number
  (ask "A box is 4.5 cm by 2 cm by 1.2 cm. What is its volume?")
  (answer 10.8) (unit "cubic cm") (from "4.5 * 2 * 1.2")
  (wrong-if 7.7 "That adds the edges. Multiply: 4.5 · 2 · 1.2.")
  (wrong-if 108 "Check the decimal point: 9 · 1.2 = 10.8.")
  (hint "4.5 · 2 = 9.")
  (hint "9 · 1.2 = ?"))
```

---

## Cubes

A cube has 3 equal edges, s. So $V = s * s * s = s^3$.

```check
(fraction
  (ask "A cube has edges 1/2 unit long. Use V = s^3. What is its volume, in cubic units?")
  (answer 1 8) (equivalent)
  (true "(1/2)^3 = 1/8")
  (wrong-if (3 2) "That is 3 · (1/2). s^3 multiplies s by itself 3 times.")
  (wrong-if (1 6) "1/6 adds the denominators, 2 + 2 + 2. Multiply them: 2 · 2 · 2 = 8.")
  (hint "(1/2) · (1/2) · (1/2) = ?"))
```

---

## A worked example

```example
(example
  (problem "A cube has edges 1 1/2 inches long. Find its volume.")
  (step "V = s^3, and 1 1/2 = 3/2.")
  (step "(3/2)^3 = (3 · 3 · 3) / (2 · 2 · 2) = 27/8.")
  (step "27/8 = 3 3/8.")
  (answer "3 3/8 cubic inches."))
```

Now one for you.

```check
(number
  (ask "A cube has edges 2.5 cm long. What is its volume?")
  (answer 15.625) (unit "cubic cm") (from "2.5^3")
  (wrong-if 7.5 "That is 3 · 2.5. The volume is 2.5 · 2.5 · 2.5.")
  (wrong-if 6.25 "6.25 is 2.5 · 2.5, one face. Multiply by 2.5 once more.")
  (hint "2.5 · 2.5 = 6.25.")
  (hint "6.25 · 2.5 = ?"))
```

---

## Practice

```check
(number
  (ask "A prism is 3/4 ft by 2 ft by 4 ft. What is its volume?")
  (answer 6) (unit "cubic ft") (from "(3/4) * 2 * 4")
  (wrong-if 6.75 "That adds the edges. Multiply them.")
  (hint "2 · 4 = 8, then (3/4) · 8."))
```

```check
(number
  (ask "A prism's base is 2 1/2 m by 2 m. Its height is 1 1/2 m. Use V = bh. What is its volume?")
  (answer 7.5) (unit "cubic m") (from "((5/2) * 2) * (3/2)")
  (wrong-if 5 "5 is b, the area of the base. Multiply it by the height.")
  (hint "b = 2 1/2 · 2 = 5.")
  (hint "5 · 1 1/2 = ?"))
```

```check
(choice
  (ask "Which of these always gives the volume of a rectangular prism?")
  (right "Length times width times height, for whole, fraction or decimal edges")
  (wrong "Length times width times height, but only for whole-number edges" "Packing with 1/2-unit cubes showed the formula works for fractions too.")
  (wrong "Length plus width plus height" "Volume counts cubes in layers, so it multiplies the 3 edges.")
  (hint "Think of the prism packed with small cubes."))
```

Use $V = lwh$ or $V = bh$ for any rectangular prism, and $V = s^3$ for a cube, with whole, fraction or decimal edges.

# Lecture

## No more counting

Last time, you packed a prism with 30 small cubes. The count gave 3
and 3 quarters cubic units, and so did multiplying the edges.

That always happens. So you can skip the counting and just multiply: V
equals l times w times h.

Here l is the length, w is the width, and h is the height. The formula
works for whole numbers, fractions and decimals.

```figure
(if (= (said) 0)
  (begin
    (m6p4-box 60 190 5 2 3 26)
    (text 255 70 "30 cubes" 'centre 'small)
    (text 255 90 "3 3/4" 'centre 'small 'bold))
  (begin
    (m6p4-boxo 60 190 2.5 1 1.5 52)
    (text 125 208 "l" 'centre 'body 'bold)
    (text 52 155 "h" 'right 'body 'bold)
    (text 222 188 "w" 'body 'bold)
    (math 160 55 "V = lwh" 26)))
(if (>= (said) 2)
  (begin
    (text 260 120 "whole," 'centre 'small)
    (text 260 136 "fraction," 'centre 'small)
    (text 260 152 "decimal" 'centre 'small)))
```

---

## Base times height

There is another way to see it. The bottom face of the prism is its
base. Its area is called b: the length times the width.

Think of the prism as layers, each as big as the base. The height
tells how many layers fit. So V equals b times h.

Say a base has an area of 6 and a quarter square inches, and the
height is 2 inches. Then V is 6 and a quarter times 2, which is 12 and
a half cubic inches.

```figure
(still (text 160 35 "base: b = l · w" 'centre 'body 'bold))
(define hh (if (>= (said) 1) (min 2 (+ 0.1 (* 0.6 (seconds)))) 0.1))
(m6p4-boxo 50 200 2.5 2.5 hh 40)
(if (>= (said) 1) (math 160 70 "V = bh" 24))
(if (>= (said) 2)
  (begin
    (text 265 120 "b = 6 1/4" 'centre 'small)
    (text 265 140 "h = 2" 'centre 'small)
    (text 265 165 "V = 12 1/2" 'centre 'small 'bold)))
```

---

## Fraction edges

Now a new prism: 1 and a half units long, one half unit wide and 4
units tall.

Write the mixed number as a fraction: 1 and a half is 3 halves. Then V
is 3 halves, times one half, times 4.

You can multiply in any order. One half times 4 is 2. Then 2 times 3
halves is 3.

So the volume is 3 cubic units. Counting small cubes gives 3 times 1
times 8, which is 24 cubes, and 24 eighths is 3 too.

```figure
(still
  (m6p4-boxo 80 190 1.5 0.5 4 36)
  (text 107 206 "1 1/2" 'centre 'small)
  (text 72 118 "4" 'right 'small)
  (text 146 180 "1/2" 'left 'small))
(if (>= (said) 1) (text 245 70 "3/2 · 1/2 · 4" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 245 95 "1/2 · 4 = 2" 'centre 'small)
    (text 245 115 "2 · 3/2 = 3" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 245 150 "3 cubic units" 'centre 'small 'bold)
    (text 245 170 "24/8 = 3" 'centre 'small)))
```

---

## Decimal edges

Decimal edges work the same way. A small box is 2.5 centimeters by 4
centimeters by 1.5 centimeters.

Pick an easy order. 2.5 times 4 is 10. Then 10 times 1.5 is 15. The
volume is 15 cubic centimeters.

Adding the edges gives 8, which is not a volume. Volume always
multiplies.

```figure
(still
  (m6p4-boxo 90 180 2.5 4 1.5 30)
  (text 127 198 "2.5 cm" 'centre 'small)
  (text 82 160 "1.5 cm" 'right 'small)
  (text 202 172 "4 cm" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 250 45 "2.5 · 4 = 10" 'centre 'small)
    (text 250 63 "10 · 1.5 = 15" 'centre 'small)
    (text 250 83 "15 cubic cm" 'centre 'small 'bold)))
(if (>= (said) 2) (text 255 125 "not 8" 'centre 'small))
```

---

## Cubes

A cube has 3 equal edges. Call each one s. Then V equals s times s
times s, which is s cubed.

Try s equal to one half. One half cubed is one eighth. That is the
small cube you packed with: 8 of them fill a unit cube.

Do not multiply by 3. One half times 3 is 1 and a half, which is far
too big. Cubed is one half, times one half, times one half.

```figure
(still (math 160 55 "V = s^3" 26))
(if (>= (said) 1)
  (begin
    (math 220 105 "(1/2)^3 = 1/8")
    (m6p4-box 40 200 2 2 2 28)
    (text 230 150 "8 of them fill" 'centre 'small)
    (text 230 166 "a unit cube" 'centre 'small)))
(if (>= (said) 2) (text 230 200 "not 3 · 1/2" 'centre 'small 'bold))
```

---

## An example, slowly

A cube has edges 1 and a half inches long. Find its volume.

Write 1 and a half as 3 halves. Then V is 3 halves, cubed.

Multiply the tops: 3 times 3 times 3 is 27. Multiply the bottoms: 2
times 2 times 2 is 8. That is 27 eighths.

24 eighths make 3, so 27 eighths is 3 and 3 eighths. The volume is 3
and 3 eighths cubic inches.

```figure
(still (math 160 50 "s = 1 1/2 = 3/2"))
(if (>= (said) 1) (math 160 95 "V = (3/2)^3"))
(if (>= (said) 2)
  (begin
    (text 160 135 "3 · 3 · 3 = 27" 'centre 'body)
    (text 160 157 "2 · 2 · 2 = 8" 'centre 'body)))
(if (>= (said) 3) (math 160 195 "27/8 = 3 3/8"))
```

---

## Filling a sandbox

Volume formulas come up when you fill things. A sandbox is 4 feet long
and 3 feet wide. The sand should be one half foot deep.

The base is 4 times 3, which is 12 square feet. The height of the sand
is one half foot.

So V equals b times h: 12 times one half, which is 6 cubic feet of
sand.

```figure
(still
  (text 160 40 "a sandbox" 'centre 'body 'bold)
  (m6p4-boxo 80 170 4 3 0.5 35)
  (text 150 188 "4 ft" 'centre 'small)
  (text 252 160 "3 ft" 'left 'small)
  (text 72 165 "1/2 ft" 'right 'small))
(if (>= (said) 1) (text 160 72 "b = 4 · 3 = 12 square feet" 'centre 'small))
(if (>= (said) 2) (text 160 212 "V = 12 · 1/2 = 6 cubic feet" 'centre 'small 'bold))
```

---

## In short

For any rectangular prism, V equals l times w times h, with whole,
fraction or decimal edges.

Or use V equals b times h, where b is the area of the base.

For a cube, V equals s cubed. Multiply the edges; never add them.

```figure
(still (math 160 55 "V = lwh" 24))
(if (>= (said) 1) (math 160 105 "V = bh" 24))
(if (>= (said) 2)
  (begin
    (math 160 155 "V = s^3" 24)
    (text 160 205 "multiply, never add" 'centre 'body 'bold)))
```
