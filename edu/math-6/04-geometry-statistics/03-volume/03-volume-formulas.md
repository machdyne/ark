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
