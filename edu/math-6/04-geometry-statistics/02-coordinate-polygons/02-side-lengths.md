# Side lengths from coordinates

```lesson
(objective "Find the length of a side joining two vertices with the same x-coordinate or the same y-coordinate from their coordinates, such as (-3, 2) to (4, 2) is 3 + 4 = 7 units.")
(standards "6.G.A.3")
(minutes 25)
```

You can find the length of a level or upright side from the coordinates of its ends.

A (-3, 2) and B (4, 2) have the same y-coordinate, so side AB is level. Its length depends only on the x-coordinates.

- A is 3 units left of the y-axis: the absolute value of -3 is 3.
- B is 4 units right of it.

They are on opposite sides of the y-axis, so add: $3 + 4 = 7$ units.

```figure
(m6p4-plane4 20 20 20 5 1)
(line (gx -3) (gy 2) (gx 4) (gy 2) 'ink 2.5)
(plot-point -3 2 'ink "A")
(plot-point 4 2 'ink "B")
(text (gx -1.5) (- (gy 2) 8) "3" 'centre 'small)
(text (gx 2) (- (gy 2) 8) "4" 'centre 'small)
```

```check
(number
  (ask "How long is the side from (-2, 3) to (5, 3)?")
  (answer 7) (unit "units") (from "2 + 5")
  (wrong-if 3 "That works out 5 - 2. The points are on opposite sides of the y-axis, so the distances add: 2 + 5.")
  (wrong-if 0 "The y-coordinates match, but the x-coordinates do not. The length is how far apart the x-coordinates are.")
  (hint "(-2, 3) is 2 units left of the y-axis; (5, 3) is 5 units right.")
  (hint "2 + 5 = ?"))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.G.A.3: use coordinates to find the length of a side joining points with the same first coordinate or the same second coordinate")
```

---

## On the same side

When both ends are on the same side of the axis, subtract the distances.

(1, -2) and (6, -2) are both right of the y-axis: $6 - 1 = 5$ units.

(-5, 4) and (-2, 4) are both left of it, 5 and 2 units away: $5 - 2 = 3$ units.

```check
(number
  (ask "How long is the side from (-7, 1) to (-3, 1)?")
  (answer 4) (unit "units") (from "7 - 3")
  (wrong-if 10 "That adds 7 + 3. Both points are left of the y-axis, on the same side, so subtract: 7 - 3.")
  (hint "Both x-coordinates are negative: same side.")
  (hint "7 - 3 = ?"))
```

---

## Upright sides

When two points have the same x-coordinate, the side goes straight up and down. Use the y-coordinates.

C (4, 2) and D (4, -1): C is 2 units above the x-axis, D is 1 below. Opposite sides: $2 + 1 = 3$ units.

```figure
(m6p4-plane4 20 20 20 5 1)
(line (gx 4) (gy 2) (gx 4) (gy -1) 'ink 2.5)
(plot-point 4 2 'ink "C")
(plot-point 4 -1 'ink "D")
```

```check
(number
  (ask "How long is the side from (-1, 4) to (-1, -3)?")
  (answer 7) (unit "units") (from "4 + 3")
  (wrong-if 1 "That subtracts 4 - 3. One point is above the x-axis and one is below, so add.")
  (wrong-if 0 "The x-coordinates match, so the side is upright. Its length comes from the y-coordinates.")
  (hint "4 units up and 3 units down from the x-axis."))
```

---

## A worked example

```example
(example
  (problem "Find the length of the side from (3, -6) to (3, -2).")
  (step "The x-coordinates match, so the side is upright. Use the y-coordinates.")
  (step "Both are below the x-axis: 6 units and 2 units down. Same side, so subtract.")
  (step "6 - 2 = 4")
  (answer "The side is 4 units long."))
```

Now one for you.

```check
(number
  (ask "How long is the side from (2, -5) to (2, -1)?")
  (answer 4) (unit "units") (from "5 - 1")
  (wrong-if 6 "That adds 5 + 1. Both points are below the x-axis, so subtract.")
  (hint "Same side of the x-axis: subtract."))
```

---

## Practice

```check
(number
  (ask "How long is the side from (-4, -2) to (6, -2)?")
  (answer 10) (unit "units") (from "4 + 6")
  (wrong-if 2 "That subtracts. -4 and 6 are on opposite sides of the y-axis, so add.")
  (hint "4 left and 6 right of the y-axis."))
```

```check
(choice
  (ask "Which two points are joined by a side 5 units long?")
  (right "(-2, 1) and (3, 1)" (true "2 + 3 = 5"))
  (wrong "(2, 1) and (3, 1)" (false "3 - 2 = 5") "These are on the same side: 3 - 2 = 1 unit.")
  (wrong "(-2, 1) and (-3, 1)" (false "3 - 2 = 5") "Both are left of the y-axis: 3 - 2 = 1 unit.")
  (wrong "(-2, 1) and (3, 4)" "These have no coordinate in common, so the side between them slants. This lesson finds only level or upright sides.")
  (hint "Look for matching y-coordinates, then the distance between the x-coordinates."))
```

```check
(number
  (ask "On a map, a road goes from (0, -3) to (0, 5). Each unit is 1 mile. How long is the road?")
  (answer 8) (unit "miles") (from "3 + 5")
  (wrong-if 2 "That subtracts. One end is below the x-axis and one above, so add.")
  (hint "3 down and 5 up."))
```

For a level or upright side, add the distances from the axis when the ends are on opposite sides, and subtract them when they are on the same side.

# Lecture

## Across the axis

Last time, you drew a rectangle with A at negative 3, 2 and B at
4, 2. Now you find how long side AB is, from its coordinates alone.

Why add? The two points have the same y-coordinate, so the side is
level. Only the x-coordinates matter.

A is 3 units left of the y-axis: that is the absolute value of
negative 3. B is 4 units right of it.

The side crosses the axis, so its two parts add up: 3 plus 4 is 7
units.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(line (gx -3) (gy 2) (gx 4) (gy 2) 'ink 2.5)
(plot-point -3 2 'ink "A")
(plot-point 4 2 'ink "B")
(if (>= (said) 2)
  (begin
    (line (gx -3) (+ (gy 2) 8) (gx 0) (+ (gy 2) 8) 'warm 3)
    (line (gx 0) (+ (gy 2) 14) (gx 4) (+ (gy 2) 14) 'cool 3)
    (text 265 60 "|-3| = 3" 'centre 'small)
    (text 265 80 "|4| = 4" 'centre 'small)))
(if (>= (said) 3) (text 265 120 "3 + 4 = 7" 'centre 'small 'bold))
```

---

## On the same side

Now take the points 1, negative 2 and 5, negative 2. Again the
y-coordinates match, so the side is level.

This time, both points are right of the y-axis. One is 1 unit away,
and the other is 5.

The side does not cross the axis. It is the 5 units, minus the 1 unit
it does not cover. 5 minus 1 is 4 units.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(line (gx 1) (gy -2) (gx 5) (gy -2) 'ink 2.5)
(plot-point 1 -2 'ink "")
(plot-point 5 -2 'ink "")
(if (>= (said) 1)
  (begin
    (line (gx 0) (+ (gy -2) 8) (gx 1) (+ (gy -2) 8) 'warm 3)
    (line (gx 0) (+ (gy -2) 14) (gx 5) (+ (gy -2) 14) 'cool 3)
    (text 265 60 "1 away" 'centre 'small)
    (text 265 80 "5 away" 'centre 'small)))
(if (>= (said) 2) (text 265 120 "5 - 1 = 4" 'centre 'small 'bold))
```

---

## Both on the left

It works the same on the left. Take negative 5, 4 and negative 2, 4.

They are 5 units and 2 units left of the y-axis. Both are on the same
side, so subtract: 5 minus 2 is 3 units.

Adding them would give 7, which is far too long. Count the squares:
there are 3.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(line (gx -5) (gy 4) (gx -2) (gy 4) 'ink 2.5)
(plot-point -5 4 'ink "")
(plot-point -2 4 'ink "")
(if (>= (said) 1) (text 265 80 "5 - 2 = 3" 'centre 'small 'bold))
(if (>= (said) 2) (text 265 110 "not 5 + 2" 'centre 'small))
```

---

## Upright sides

Some sides go straight up and down. Then the x-coordinates match, and
you use the y-coordinates.

Take C, at 4, 2, and D, at 4, negative 1. C is 2 units above the
x-axis. D is 1 unit below it.

They are on opposite sides of the x-axis, so add: 2 plus 1 is 3 units.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(line (gx 4) (gy 2) (gx 4) (gy -1) 'ink 2.5)
(plot-point 4 2 'ink "C")
(plot-point 4 -1 'ink "D")
(if (>= (said) 1)
  (begin
    (line (- (gx 4) 8) (gy 0) (- (gx 4) 8) (gy 2) 'warm 3)
    (line (- (gx 4) 14) (gy 0) (- (gx 4) 14) (gy -1) 'cool 3)
    (text 265 60 "2 up" 'centre 'small)
    (text 265 80 "1 down" 'centre 'small)))
(if (>= (said) 2) (text 265 120 "2 + 1 = 3" 'centre 'small 'bold))
```

---

## Which coordinates?

So first look at which coordinate matches. If the y-coordinates match,
the side is level: use the x-coordinates.

If the x-coordinates match, the side is upright: use the
y-coordinates.

The matching coordinates do not give the length. The length is how far
apart the other two are.

And if no coordinate matches, the side slants. This lesson does not
measure those.

```figure
(still (text 160 50 "same y: level, use the x's" 'centre 'body))
(if (>= (said) 1) (text 160 90 "same x: upright, use the y's" 'centre 'body))
(if (>= (said) 2) (text 160 140 "the matching ones: not the length" 'centre 'small))
(if (>= (said) 3) (text 160 185 "none match: it slants" 'centre 'body 'bold))
```

---

## An example, slowly

Find the length of the side from 3, negative 5 to 3, negative 1.

The x-coordinates match, so the side is upright. Use the
y-coordinates.

Both points are below the x-axis: 5 units down and 1 unit down. They
are on the same side, so subtract.

5 minus 1 is 4. The side is 4 units long. Count the squares to check:
there are 4.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(plot-point 3 -5 'ink "")
(plot-point 3 -1 'ink "")
(if (>= (said) 1) (line (gx 3) (gy -5) (gx 3) (gy -1) 'ink 2.5))
(if (>= (said) 2)
  (begin
    (text 265 70 "5 down" 'centre 'small)
    (text 265 88 "1 down" 'centre 'small)))
(if (>= (said) 3) (text 265 120 "5 - 1 = 4" 'centre 'small 'bold))
```

---

## On a map

Coordinates are used on maps. Say a straight road runs from 0,
negative 3 to 0, 5. Each unit is 1 mile.

The x-coordinates match, so the road runs up and down. One end is 3
below the x-axis, and the other is 5 above.

The ends are on opposite sides, so add: 3 plus 5 is 8 miles.

```figure
(still (m6p4-plane4 20 20 20 5 1))
(graph 20 20 200 200 -5 5 -5 5)
(line (gx 0) (gy -3) (gx 0) (gy 5) 'warm 4)
(plot-point 0 -3 'ink "")
(plot-point 0 5 'ink "")
(text 265 50 "1 unit = 1 mile" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 265 90 "3 down" 'centre 'small)
    (text 265 108 "5 up" 'centre 'small)))
(if (>= (said) 2) (text 265 140 "8 miles" 'centre 'body 'bold))
```

---

## In short

For a level side, use the x-coordinates. For an upright side, use the
y-coordinates.

Find how far each end is from the axis. That is the absolute value of
its coordinate.

If the ends are on opposite sides of the axis, add. If they are on the
same side, subtract.

```figure
(still (text 160 50 "level: x's    upright: y's" 'centre 'body))
(if (>= (said) 1) (text 160 95 "distance from the axis: |-3| = 3" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 145 "opposite sides: add" 'centre 'body 'bold)
    (text 160 175 "same side: subtract" 'centre 'body 'bold)))
```
