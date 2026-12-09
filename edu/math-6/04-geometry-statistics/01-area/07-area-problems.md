# Area problems

```lesson
(objective "Solve real-world area problems with triangles and polygons and fraction or decimal lengths, such as the paint for a wall with a triangular top.")
(standards "6.G.A.1")
(minutes 30)
```

You can solve real problems by cutting a shape into rectangles and triangles and finding its area.

The end wall of a shed is a rectangle 12 feet wide and 8 feet tall, with a triangle on top. The triangle has a base of 12 feet and a height of 5 feet.

```figure
(m6p4-shape '(76 202 244 202 244 90 160 20 76 90) #f)
(line 76 90 244 90 'ink 1)
(line 160 20 160 90 'cool 1.5)
(m6p4-right 160 90 0)
(text 160 222 "12 ft" 'centre 'small)
(text 250 150 "8 ft" 'small)
(text 174 66 "5 ft" 'small)
```

```check
(number
  (ask "What is the area of the wall?")
  (answer 126) (unit "square ft") (from "12 * 8 + (1/2) * 12 * 5")
  (wrong-if 156 "That counts the triangle as 12 · 5. A triangle is half: 30.")
  (wrong-if 96 "96 is only the rectangle. Add the triangle on top.")
  (hint "Rectangle: 12 · 8 = 96.")
  (hint "Triangle: (1/2) · 12 · 5 = 30."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.1: apply these techniques in the context of solving real-world and mathematical problems")
```

---

## How much paint

One can of paint covers 42 square feet of wall. That is a unit rate: 42 square feet per can.

```check
(number
  (ask "How many cans of paint does the 126 square foot wall need for one coat?")
  (answer 3) (unit "cans") (from "126 / 42")
  (wrong-if 5292 "That multiplies 126 · 42. Each can covers 42 square feet, so divide the area by 42.")
  (hint "How many 42s are in 126?"))
```

---

## A sail

A sail is a triangle with a base of 2.5 meters and a height of 4 meters.

```check
(number
  (ask "What is the area of the sail?")
  (answer 5) (unit "square m") (from "(1/2) * 2.5 * 4")
  (wrong-if 10 "10 is 2.5 · 4. A triangle is half of that.")
  (wrong-if 3.25 "That is half of 2.5 + 4. Multiply first.")
  (hint "(1/2) · 4 = 2, then 2 · 2.5."))
```

---

## A worked example

```example
(example
  (problem "A lawn is a 20 m by 15 m rectangle with a flower bed in it. The bed is a triangle with base 6 m and height 4 m. One bag of grass seed covers 48 square meters. How many bags does the lawn need?")
  (step "Rectangle: 20 · 15 = 300 square meters.")
  (step "Flower bed: (1/2) · 6 · 4 = 12 square meters.")
  (step "Lawn: 300 - 12 = 288 square meters.")
  (step "Bags: 288 ÷ 48 = 6.")
  (answer "The lawn needs 6 bags of seed."))
```

Now one for you.

```check
(number
  (ask "A floor is 4.5 m by 3 m. Carpet costs 12 dollars per square meter. What does carpet for the whole floor cost, in dollars?")
  (answer 162) (unit "dollars") (from "4.5 * 3 * 12")
  (wrong-if 13.5 "13.5 is the area in square meters. Multiply by 12 dollars per square meter.")
  (wrong-if 90 "That uses 7.5, the sum of the sides. The area is 4.5 · 3 = 13.5.")
  (hint "Area: 4.5 · 3 = 13.5 square meters.")
  (hint "13.5 · 12 = ?"))
```

---

## Practice

```check
(fraction
  (ask "A small pennant is a triangle with a base of 3/4 ft and a height of 1 1/2 ft. What is its area, in square feet?")
  (answer 9 16) (equivalent)
  (true "(1/2) * (3/4) * (3/2) = 9/16")
  (wrong-if (9 8) "9/8 is 3/4 · 1 1/2, the parallelogram. Take half for a triangle.")
  (hint "1 1/2 = 3/2.")
  (hint "(1/2) · (3/4) · (3/2) = ?"))
```

```check
(number
  (ask "A garden is shaped like a rectangle 10 ft by 6 ft with a right triangle added on one side. The triangle's sides at the right angle are 6 ft and 4 ft. Soil costs 2 dollars per square foot. What does soil for the garden cost, in dollars?")
  (answer 144) (unit "dollars") (from "(10 * 6 + (1/2) * 6 * 4) * 2")
  (wrong-if 72 "72 is the area. Each square foot costs 2 dollars, so multiply by 2.")
  (wrong-if 168 "That counts the triangle as 6 · 4. A triangle is half: 12.")
  (hint "Area: 60 + 12 = 72 square feet.")
  (hint "72 · 2 = ?"))
```

```check
(number
  (ask "A wall is 9 ft by 8 ft. It has a window 3 ft by 4 ft. How many square feet of the wall need paint?")
  (answer 60) (unit "square ft") (from "9 * 8 - 3 * 4")
  (wrong-if 84 "That adds the window. You do not paint the window, so subtract it.")
  (hint "72 - 12 = ?"))
```

Find the area of a real shape piece by piece, then use it with a rate to answer the question.
