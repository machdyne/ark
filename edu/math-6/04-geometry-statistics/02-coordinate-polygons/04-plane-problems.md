# Problems in the plane

```lesson
(objective "Solve real-world problems with polygons in the coordinate plane, such as the fence around a garden drawn on a map grid, and find a missing vertex of a rectangle.")
(standards "6.G.A.3")
(minutes 25)
```

A map grid is a coordinate plane, so you can find real lengths and areas from coordinates.

A park map puts the fountain at the origin. Each unit is 1 yard. A garden is a rectangle with corners (-4, 3), (2, 3), (2, -1) and (-4, -1).

```figure
(m6p4-plane4 20 20 20 5 1)
(rect (gx -4) (gy 3) (* 6 20) (* 4 20) 'plant)
(path (list (gx -4) (gy 3) (gx 2) (gy 3) (gx 2) (gy -1) (gx -4) (gy -1) (gx -4) (gy 3)) 'ink 2.5)
(text 232 60 "garden" 'small)
(text 232 80 "1 unit =" 'small)
(text 232 98 "1 yd" 'small)
```

```check
(number
  (ask "How many yards of fence go all the way around the garden?")
  (answer 20) (unit "yards") (from "6 + 4 + 6 + 4")
  (wrong-if 24 "24 is the area in square yards. A fence goes around: that is the perimeter.")
  (wrong-if 8 "That subtracts: 4 - 2 = 2 and 3 - 1 = 2. The garden crosses both axes, so add: 4 + 2 = 6 and 3 + 1 = 4.")
  (hint "Length: 4 + 2 = 6. Width: 3 + 1 = 4.")
  (hint "Add all 4 sides."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.3: apply these techniques in the context of solving real-world and mathematical problems")
```

---

## Fence or grass?

A fence goes around the edge: that is a perimeter. Grass seed covers the inside: that is an area.

```check
(number
  (ask "How many square yards of the garden need seed?")
  (answer 24) (unit "square yards") (from "6 * 4")
  (wrong-if 20 "20 is the fence, the distance around. Seed covers the inside: 6 · 4.")
  (hint "Length 6 times width 4."))
```

---

## A missing vertex

A rectangle's sides here are level or upright. So each vertex shares its x-coordinate with one neighbor and its y-coordinate with the other.

Three corners of a rectangle are (-3, 4), (5, 4) and (5, -2).

```figure
(m6p4-plane4 20 20 20 5 1)
(plot-point -3 4 'ink)
(plot-point 5 4 'ink)
(plot-point 5 -2 'ink)
(path (list (gx -3) (gy 4) (gx 5) (gy 4) (gx 5) (gy -2)) 'ink 2)
(text 236 60 "3 corners" 'small)
```

```check
(choice
  (ask "Where is the fourth corner?")
  (right "(-3, -2)")
  (wrong "(-2, -3)" "That swaps the numbers. The corner is straight below (-3, 4), so its x is -3, and level with (5, -2), so its y is -2.")
  (wrong "(3, -4)" "That changes the signs. Take x from (-3, 4) and y from (5, -2).")
  (wrong "(-3, 4)" "That is a corner you already have. The fourth corner is below it.")
  (hint "It is straight below (-3, 4) and level with (5, -2)."))
```

---

## A worked example

```example
(example
  (problem "On a town map, each unit is 10 feet. A parking lot has corners (-2.5, 1), (3.5, 1), (3.5, -3) and (-2.5, -3). How long is the top side, from (-2.5, 1) to (3.5, 1), in feet?")
  (step "The x-coordinates are -2.5 and 3.5: opposite sides of the y-axis.")
  (step "2.5 + 3.5 = 6 units.")
  (step "Each unit is 10 feet: 6 · 10 = 60 feet.")
  (answer "That side is 60 feet long."))
```

Now one for you.

```check
(number
  (ask "On the same map, how long is the side from (3.5, 1) to (3.5, -3), in feet?")
  (answer 40) (unit "feet") (from "(1 + 3) * 10")
  (wrong-if 4 "4 is the length in map units. Each unit is 10 feet.")
  (wrong-if 20 "That uses 3 - 1 = 2 units. The ends are on opposite sides of the x-axis, so add: 1 + 3 = 4 units.")
  (hint "1 + 3 = 4 units.")
  (hint "4 · 10 = ?"))
```

---

## Practice

```check
(number
  (ask "A playground on a grid has corners (-6, 2), (-1, 2), (-1, -4) and (-6, -4). Each unit is 1 meter. What is its area?")
  (answer 30) (unit "square m") (from "(6 - 1) * (2 + 4)")
  (wrong-if 42 "The x-coordinates -6 and -1 are on the same side of the y-axis, so subtract: 6 - 1 = 5, not 7.")
  (wrong-if 22 "22 is the perimeter. The area is 5 · 6.")
  (hint "Length: 6 - 1 = 5. Width: 2 + 4 = 6."))
```

```check
(number
  (ask "Three corners of a rectangle are (1, -1), (1, 3) and (-4, 3). What is the y-coordinate of the fourth corner?")
  (answer -1) (from "-1")
  (wrong-if 3 "3 is the y of the top corners. The fourth corner is level with (1, -1).")
  (wrong-if 1 "The fourth corner is level with (1, -1), so its y-coordinate is -1, below the x-axis.")
  (hint "The fourth corner is (-4, ?)."))
```

```check
(number
  (ask "A pool on a grid has corners (-3, -1), (4, -1), (4, -5) and (-3, -5). Each unit is 2 feet. How many feet of rope go around the edge?")
  (answer 44) (unit "feet") (from "(7 + 4 + 7 + 4) * 2")
  (wrong-if 22 "22 is the perimeter in grid units. Each unit is 2 feet.")
  (hint "Length 3 + 4 = 7 units, width 5 - 1 = 4 units.")
  (hint "Perimeter: 22 units. Each unit is 2 feet."))
```

On a map grid, find each side from the coordinates, then use the map's units for the perimeter or the area.
