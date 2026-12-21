# Perimeter of a polygon

```lesson
(objective "Find the perimeter of a polygon by adding its side lengths.")
(standards "3.MD.D.8")
(minutes 20)
(keywords "polygon")
```

You can find the perimeter of any shape with straight sides.

A **polygon** is a flat, closed shape made of straight sides. Triangles and rectangles are polygons. A circle is not: its edge is curved.

```figure
(ms-shape '(30 110 70 40 110 110) #f)
(ms-shape '(140 50 200 50 220 90 170 120 130 90) #f)
(ring 270 80 35 'ink 2)
(path '(40 210 80 150 120 210 160 150) 'ink 2)
(label 70 130 "A" 'body 'bold)
(label 175 140 "B" 'body 'bold)
(label 270 140 "C" 'body 'bold)
(label 180 190 "D" 'body 'bold)
```

```check
(choice
  (ask "Shape D has only straight sides. Why is it not a polygon?")
  (right "It is not closed")
  (wrong "It has too many sides"
    "A polygon can have many sides. D is not a polygon because its ends do not join up.")
  (wrong "Its sides are tilted"
    "A polygon's sides can tilt any way. D is not a polygon because it is open.")
  (hint "Follow D's sides. Do they come back to the start?"))
```

---

## Add every side

To find the perimeter of a polygon, add the lengths of all its sides.

This triangle has sides of 4 cm, 5 cm and 3 cm.

```figure
(ms-poly '(80 170 80 50 170 170) '("4 cm" "5 cm" "3 cm") #f)
```

```check
(number
  (ask "What is the perimeter of the triangle, in cm?")
  (answer 12) (unit "cm") (from "4 + 5 + 3")
  (wrong-if 60 "4 x 5 x 3 multiplies. Perimeter adds the sides: 4 + 5 + 3.")
  (wrong-if 9 "That leaves out a side. Add all 3 sides: 4 + 5 + 3.")
  (hint "Add the 3 sides."))
```

---

## More sides

A polygon can have many sides. Go around it and add each side once.

This shape looks like a house. It has 5 sides.

```figure
(ms-poly '(60 200 60 140 140 80 220 140 220 200) '("3 m" "5 m" "5 m" "3 m" "8 m") #f)
```

```check
(number
  (ask "What is the perimeter of the house shape, in meters?")
  (answer 24) (unit "m") (from "3 + 5 + 5 + 3 + 8")
  (wrong-if 16 "That adds only the numbers you see once each: 3 + 5 + 8. But there are 2 sides of 3 and 2 sides of 5.")
  (wrong-if 21 "One side is missing. Count the sides: there are 5 of them.")
  (hint "There are 5 sides. Add all 5.")
  (hint "3 + 5 + 5 + 3 + 8"))
```

---

## A worked example

```figure
(ms-poly '(60 40 120 40 120 100 220 100 220 160 60 160) '("3" "3" "5" "3" "8" "6") #f)
(caption "The L shape, sides in units")
```

```example
(example
  (problem "Find the perimeter of the L shape.")
  (step "Start at the top left. Go around: 3, 3, 5, 3, 8, 6.")
  (step "Add them: 3 + 3 + 5 + 3 + 8 + 6.")
  (step (number (ask "What is the sum?") (answer 28) (from "3 + 3 + 5 + 3 + 8 + 6")
          (wrong-if 33 "33 is the area of the L. The perimeter adds the 6 sides.")))
  (answer "The perimeter is 28 units."))
```

---

## Now you finish one

```figure
(ms-poly '(70 160 130 50 230 50 170 160) '("5 in" "4 in" "5 in" "4 in") #f)
```

A shape has 4 sides: 5 in, 4 in, 5 in and 4 in.

```check
(number
  (ask "What is its perimeter, in inches?")
  (answer 18) (unit "in") (from "5 + 4 + 5 + 4")
  (wrong-if 9 "5 + 4 is only 2 sides. Add all 4 sides.")
  (wrong-if 20 "5 x 4 multiplies. Perimeter adds all 4 sides: 5 + 4 + 5 + 4.")
  (hint "Add all 4 sides."))
```

---

## Practice

```check
(number
  (ask "A polygon has 6 sides. Each side is 3 feet. What is its perimeter, in feet?")
  (answer 18) (unit "ft") (from "6 * 3")
  (wrong-if 9 "6 + 3 adds the count and the length. There are 6 sides of 3 feet: 3 + 3 + 3 + 3 + 3 + 3.")
  (wrong-if 3 "3 feet is 1 side. There are 6 sides.")
  (hint "Add 3 six times, or multiply 6 x 3."))
```

```check
(number
  (ask "A triangle has sides of 7 m, 6 m and 9 m. What is its perimeter, in meters?")
  (answer 22) (unit "m") (from "7 + 6 + 9")
  (wrong-if 13 "That leaves out a side. Add all 3 sides: 7 + 6 + 9.")
  (hint "7 + 6 + 9 = ?"))
```

---

```check
(choice
  (ask "Which is NOT a polygon?")
  (right "A circle")
  (wrong "A triangle"
    "A triangle has 3 straight sides that close up. It is a polygon.")
  (wrong "A square"
    "A square has 4 straight sides that close up. It is a polygon.")
  (hint "A polygon has only straight sides."))
```

Now you can find the perimeter of a polygon: add the lengths of all its sides.

# Lecture

## Not just rectangles

You found the perimeter of rectangles. You went around and added 4 sides.

But many shapes have 3 sides, or 5, or 6.

The idea stays the same. Go all the way around, and add every side.

```figure
(still (ms-shape '(40 120 40 60 110 60 110 120) #f))
(if (>= (said) 1)
  (begin
    (ms-shape '(140 120 175 55 210 120) #f)
    (ms-shape '(230 120 230 80 255 55 280 80 280 120) #f)))
(if (>= (said) 2) (text 160 180 "around, adding every side" 'centre 'body 'bold))
```

---

## What a polygon is

A polygon is a flat, closed shape made of straight sides.

Triangles and rectangles are polygons. So is this 5-sided shape.

A circle is not a polygon. Its edge is curved.

And a shape whose ends do not meet is not a polygon either. It is not closed.

```figure
(still (text 160 30 "polygon?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (ms-shape '(30 110 70 40 110 110) #f)
    (ms-shape '(140 50 200 50 220 90 170 120 130 90) #f)
    (label 70 130 "yes" 'small)
    (label 175 140 "yes" 'small)))
(if (>= (said) 2)
  (begin
    (ring 265 80 32 'ink 2)
    (label 265 136 "no: curved" 'small)))
(if (>= (said) 3)
  (begin
    (path '(40 205 80 155 120 205 160 155) 'ink 2)
    (text 175 190 "no: not closed" 'left 'small)))
```

---

## Add every side

To find the perimeter of a polygon, add the lengths of all its sides.

This triangle has 3 sides. Start at a corner and go around: 6 cm, 10 cm, 8 cm.

Add them: 6 + 10 + 8 = 24. The perimeter is 24 cm.

```figure
(define pts '(80 170 80 50 240 170))
(if (>= (said) 1)
  (ms-poly pts '("6 cm" "10 cm" "8 cm") #f)
  (ms-shape pts #f))
(if (>= (said) 2) (text 230 70 "24 cm" 'centre 'body 'bold))
```

---

## More sides

A polygon can have many sides. This shape looks like a house. It has 5 sides.

Go around it, and add each side once: 4, 6, 6, 4 and 10.

So 4 + 6 + 6 + 4 + 10 = 30. The perimeter is 30 meters.

```figure
(define pts '(60 194 60 130 140 77 220 130 220 194))
(if (>= (said) 1)
  (ms-poly pts '("4 m" "6 m" "6 m" "4 m" "10 m") #f)
  (ms-shape pts #f))
(if (>= (said) 2) (text 160 36 "4 + 6 + 6 + 4 + 10 = 30 m" 'centre 'small 'bold))
```

---

## A slip to watch for

Here is a slip people make. They add each number they see just once: 4 + 6 + 10 = 20.

But the house has 2 sides of 4 and 2 sides of 6. Those got left out.

So count the sides first. The house has 5 sides, so you add 5 numbers.

```figure
(still
  (ms-poly '(60 194 60 130 140 77 220 130 220 194) '("4 m" "6 m" "6 m" "4 m" "10 m") #f)
  (text 160 36 "not 4 + 6 + 10" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 76 166 "1" 'centre 'body 'bold)
    (text 108 122 "2" 'centre 'body 'bold)
    (text 172 122 "3" 'centre 'body 'bold)
    (text 204 166 "4" 'centre 'body 'bold)
    (text 140 184 "5" 'centre 'body 'bold)))
(if (>= (said) 2) (text 266 120 "5 sides" 'centre 'small 'bold))
```

---

## An example, slowly

Find the perimeter of this L shape. Its sides are in meters.

Start at the top left corner. Go around: 3, 2, 5, 3, 8 and 5.

That is 6 sides, so you need 6 numbers.

Add them: 3 + 2 + 5 + 3 + 8 + 5 = 26. The perimeter is 26 meters.

```figure
(still (ms-poly '(60 60 120 60 120 100 220 100 220 160 60 160) '("3 m" "2 m" "5 m" "3 m" "8 m" "5 m") #f))
(if (>= (said) 1) (circle 60 60 5 'warm))
(if (>= (said) 2) (text 160 36 "6 sides: 6 numbers" 'centre 'small))
(if (>= (said) 3) (text 160 206 "3 + 2 + 5 + 3 + 8 + 5 = 26 m" 'centre 'small 'bold))
```

---

## Equal sides

Some polygons have sides that are all the same length.

This one has 5 sides, each 4 cm. You can add: 4 + 4 + 4 + 4 + 4 = 20.

Or you can multiply: 5 times 4 is 20. The perimeter is 20 cm.

```figure
(still (ms-poly '(160 45 217 86 195 153 125 153 103 86) '("4 cm" "4 cm" "4 cm" "4 cm" "4 cm") #f))
(if (>= (said) 1) (text 160 196 "4 + 4 + 4 + 4 + 4 = 20" 'centre 'small))
(if (>= (said) 2) (text 160 214 "5 x 4 = 20 cm" 'centre 'body 'bold))
```

---

## Around the edge

You use perimeter whenever something goes around an edge.

Think of a fence around a field, or a frame around a picture.

If a field has 5 straight sides, add all 5. That tells you how much fence you need.

```figure
(still (poly '(50 80 170 44 270 100 232 176 74 170) 'plant))
(if (>= (said) 1) (path '(50 80 170 44 270 100 232 176 74 170 50 80) 'ink 4))
(if (>= (said) 2) (text 160 210 "fence: the perimeter" 'centre 'body 'bold))
```

---

## In short

A polygon is a flat, closed shape with straight sides.

Its perimeter is the distance all the way around.

To find it, count the sides. Then add the length of every side, once each.

```figure
(still (ms-poly '(80 170 80 50 240 170) '("6 cm" "10 cm" "8 cm") #f))
(if (>= (said) 1) (text 230 70 "around" 'centre 'body))
(if (>= (said) 2) (text 160 210 "6 + 10 + 8 = 24 cm" 'centre 'body 'bold))
```
