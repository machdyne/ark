# Problems on the plane

```lesson
(objective "Solve real-world problems by graphing points in all four quadrants, such as places on a map around a town square, and find distances along a street.")
(standards "6.NS.C.8")
(minutes 30)
```

A map can put the origin in the middle of a town, so places lie in all four quadrants. Coordinates then tell you where each place is and how far apart places are.

On this map the town square is the origin. Each unit is 1 block. The x-coordinate is blocks east (negative: west). The y-coordinate is blocks north (negative: south).

```figure
(m6p2-plane4 58 14 17 6 #f)
(plot-point 0 0 'ink "square")
(plot-point -3 4 'warm)
(rect (+ (gx -3) 5) (+ (gy 4) 3) 52 14 'paper)
(text (+ (gx -3) 7) (+ (gy 4) 14) "library" 'left 'small)
(plot-point 5 4 'warm "school")
(plot-point -3 -2 'cool "park")
(plot-point 5 -5 'cool "store")
```

```check
(choice
  (ask "Where is the park?")
  (right "3 blocks west and 2 blocks south of the square: (-3, -2)")
  (wrong "3 blocks east and 2 blocks south: (3, -2)" "The park is left of the y-axis, so it is west: its x-coordinate is -3.")
  (wrong "2 blocks west and 3 blocks south: (-2, -3)" "x first: 3 blocks west. Then y: 2 blocks south.")
  (hint "Left is west, down is south."))
```

---

## Along a street

The library (-3, 4) and the school (5, 4) are on the same east-west street: their y-coordinates are both 4.

The library is 3 blocks west of the square's north-south line, and the school is 5 blocks east of it. Opposite sides, so you add: |-3| + |5| = 8.

The walk along the street is 8 blocks.

```check
(number
  (ask "The library is at (-3, 4) and the park at (-3, -2). How many blocks apart are they along their street?")
  (answer 6) (unit "blocks") (from "abs(4) + abs(-2)")
  (wrong-if 2 "That is 4 - 2. The library is north of the square's east-west line and the park south of it: add 4 + 2.")
  (wrong-if 0 "They have the same x-coordinate, so they are on one north-south street. Count from -2 up to 4.")
  (hint "Same x-coordinate: use the y-coordinates, 4 and -2."))
```

---

## A walk with a turn

From the school (5, 4) to the store (5, -5): the same x-coordinate, so a straight walk south: |4| + |-5| = 9 blocks.

A walk from the library to the school and then on to the store is $8 + 9 = 17$ blocks.

```check
(number
  (ask "You walk from the park (-3, -2) east to (5, -2), then south to the store (5, -5). How many blocks do you walk in all?")
  (answer 11) (unit "blocks") (from "(abs(-3) + abs(5)) + (abs(-5) - abs(-2))")
  (wrong-if 15 "The second part is 3 blocks, not 7: both -2 and -5 are south of the square's line. Subtract: 5 - 2.")
  (wrong-if 8 "That is only the walk east. Add the walk south: 5 - 2 = 3 blocks.")
  (hint "East: from -3 to 5. Then south: from -2 to -5.")
  (hint "8 + 3 = ?"))
```

---

## Other kinds of graphs

A plane can show other things too. In a science lab, the x-coordinate could be minutes and the y-coordinate a temperature in °C. A point (2, -4) then says "after 2 minutes, the temperature was -4 °C".

```check
(choice
  (ask "On that graph, what does the point (6, -1) say?")
  (right "After 6 minutes, the temperature was -1 °C")
  (wrong "After -1 minutes, the temperature was 6 °C" "x first: the minutes, 6. The y-coordinate is the temperature: -1 °C.")
  (wrong "After 6 minutes, the temperature was 1 °C" "The y-coordinate -1 is below 0: -1 °C, below zero.")
  (hint "x is minutes, y is temperature."))
```

---

## Worked example

```example
(example
  (problem "A bus stop is at (-6, -5) on the map. How far is it from the park at (-3, -2)? Walk along streets: first east, then north.")
  (step "East from (-6, -5) to (-3, -5): the x-coordinates -6 and -3 are both west of the square, so 6 - 3 = 3 blocks.")
  (step "North from (-3, -5) to (-3, -2): the y-coordinates -5 and -2 are both south of the square, so 5 - 2 = 3 blocks.")
  (step "In all: 3 + 3 = 6 blocks.")
  (answer "6 blocks"))
```

```check
(number
  (ask "Now you: a cafe is at (-6, 4). How many blocks is it from the library at (-3, 4)?")
  (answer 3) (unit "blocks") (from "abs(-6) - abs(-3)")
  (wrong-if 9 "Both are west of the square's north-south line, on the same side. Subtract: 6 - 3.")
  (hint "Same y-coordinate. Use -6 and -3."))
```

---

## Practice

```check
(choice
  (ask "A pool is 4 blocks east and 6 blocks south of the square. Which ordered pair is it?")
  (right "(4, -6)")
  (wrong "(-4, 6)" "East is positive x, and south is negative y: (4, -6).")
  (wrong "(-6, 4)" "x first: 4 east. Then y: 6 south, which is -6.")
  (hint "East: + x. South: - y."))
```

```check
(number
  (ask "How many blocks is it from the pool (4, -6) straight north to the corner (4, 4)?")
  (answer 10) (unit "blocks") (from "abs(-6) + abs(4)")
  (wrong-if 2 "-6 and 4 are on opposite sides of the square's east-west line. Add: 6 + 4.")
  (hint "Use the y-coordinates: -6 and 4."))
```

---

```check
(choice
  (ask "A friend at (-2, 3) and you at (2, -3) are reflections of each other across")
  (right "both axes")
  (wrong "the x-axis" "Across the x-axis only the y-coordinate changes sign. Here both do.")
  (wrong "the y-axis" "Across the y-axis only the x-coordinate changes sign. Here both do.")
  (hint "Which signs change?"))
```

```check
(number
  (ask "The square (0, 0) and the school (5, 4) are not on one street. Walk east first, then north. How many blocks?")
  (answer 9) (unit "blocks") (from "abs(5) + abs(4)")
  (wrong-if 5 "That is only the walk east. Then 4 blocks north.")
  (hint "5 east, then 4 north."))
```

On a map or a graph with four quadrants, the signs of the coordinates give directions, and absolute values give distances along a street.
