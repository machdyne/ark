# Finding a missing length

```lesson
(objective "Find a missing base or height from an area by writing and solving an equation, such as a triangle with area 15 square units and base 6, so 3h = 15 and h = 5.")
(standards "6.G.A.1")
(minutes 25)
```

When you know an area and one length, you can find the other length with an equation.

A parallelogram has an area of 36 square units and a base of 9 units. Put what you know into $A = bh$:

$$ 36 = 9h $$

This is an equation like $px = q$. Divide both sides by 9: $h = 36 ÷ 9 = 4$.

```check
(number
  (ask "A parallelogram has an area of 40 square cm and a base of 8 cm. What is its height?")
  (answer 5) (unit "cm") (from "40 / 8")
  (wrong-if 320 "That multiplies 40 · 8. The area is already the product b · h, so divide: 40 ÷ 8.")
  (wrong-if 32 "That subtracts 40 - 8. Solve 8h = 40 by dividing both sides by 8.")
  (hint "40 = 8h")
  (hint "h = 40 ÷ 8"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.1 and 6.EE.B.7: area of triangles and quadrilaterals; solve equations of the form px = q")
```

---

## A triangle

A triangle has an area of 15 square units and a base of 6 units. Put them into $A = (1/2)bh$:

$$ 15 = (1/2) * 6 * h $$

Half of 6 is 3, so the equation is $3h = 15$. Divide both sides by 3.

```figure
(m6p4-trih 70 190 190 120 90)
(text 130 208 "base 6" 'centre 'small)
(text 126 144 "h = ?" 'small)
(caption "Area 15 square units")
```

```check
(number
  (ask "What is the height h?")
  (answer 5) (unit "units") (from "15 / 3")
  (wrong-if 2.5 "That divides 15 by 6 and forgets the half. Half of 6 is 3, so 3h = 15.")
  (wrong-if 9 "That subtracts 6 from 15. Solve 3h = 15 by dividing: 15 ÷ 3.")
  (hint "(1/2) · 6 = 3, so 3h = 15.")
  (hint "h = 15 ÷ 3"))
```

---

## Check by putting it back

Put $h = 5$ into the formula: $(1/2) * 6 * 5 = 15$. That is the area you were given, so 5 is right.

```check
(choice
  (ask "A triangle has an area of 10 square m and a height of 4 m. Sam says its base is 2.5 m. Check by putting it back. Is Sam right?")
  (right "No: (1/2) · 2.5 · 4 = 5, not 10. The base is 5 m." (true "(1/2) * 5 * 4 = 10") (false "(1/2) * 2.5 * 4 = 10"))
  (wrong "Yes: 2.5 · 4 = 10." "That forgets the half in the triangle formula. (1/2) · 2.5 · 4 is only 5.")
  (hint "Work out (1/2) · 2.5 · 4.")
  (hint "The equation is (1/2) · b · 4 = 10, so 2b = 10."))
```

---

## A worked example

```example
(example
  (problem "A triangle has an area of 21 square inches and a base of 7 inches. Find its height.")
  (step "A = (1/2) · b · h, so 21 = (1/2) · 7 · h.")
  (step "(1/2) · 7 = 3.5, so 3.5h = 21.")
  (step "Divide both sides by 3.5: h = 21 ÷ 3.5 = 6.")
  (step "Check: (1/2) · 7 · 6 = 21.")
  (answer "The height is 6 inches."))
```

Now one for you.

```check
(number
  (ask "A triangle has an area of 24 square ft and a height of 6 ft. What is its base?")
  (answer 8) (unit "ft") (from "24 / 3")
  (wrong-if 4 "That divides 24 by 6 and forgets the half. (1/2) · b · 6 = 3b, so 3b = 24.")
  (wrong-if 18 "That subtracts. Solve 3b = 24 by dividing.")
  (hint "(1/2) · 6 = 3, so 3b = 24."))
```

---

## Practice

```check
(text
  (ask "A parallelogram has an area of 18 square m and a height of 2.5 m. What is its base, in meters? Write a decimal.")
  (accept "7.2") (accept "7.20") (accept "7.2 m")
  (true "18 / 2.5 = 7.2")
  (wrong-if "45" "That multiplies 18 · 2.5. Divide instead: 2.5b = 18.")
  (wrong-if "15.5" "That subtracts. Solve 2.5b = 18 by dividing both sides by 2.5.")
  (hint "18 = b · 2.5")
  (hint "18 ÷ 2.5 = 180 ÷ 25"))
```

```check
(number
  (ask "A rectangle has an area of 22.5 square cm and a length of 5 cm. What is its width?")
  (answer 4.5) (unit "cm") (from "22.5 / 5")
  (wrong-if 17.5 "That subtracts. Solve 5w = 22.5 by dividing.")
  (hint "22.5 ÷ 5 = ?"))
```

```check
(number
  (ask "A triangle has an area of 12 square units and a base of 8 units. What is its height?")
  (answer 3) (unit "units") (from "12 / 4")
  (wrong-if 1.5 "That divides 12 by 8. With the half, the equation is 4h = 12.")
  (hint "(1/2) · 8 = 4, so 4h = 12."))
```

Put the area and the length you know into the formula, then solve the equation by dividing.
