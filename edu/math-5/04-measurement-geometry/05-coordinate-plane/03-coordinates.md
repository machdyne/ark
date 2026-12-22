# Reading coordinates

```lesson
(objective "Read the coordinates of a point, name its x-coordinate and y-coordinate, and tell (2, 5) from (5, 2).")
(standards "5.G.A.1")
(minutes 20)
(keywords "coordinate (of a point)" "x-coordinate" "y-coordinate")
```

You can read the two numbers that name a point.

The two numbers of a point's ordered pair are its **coordinates**. Each one is a coordinate. Point P below has coordinates (4, 7).

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(line (gx 4) (gy 0) (gx 4) (gy 7) 'cool 1.5)
(line (gx 0) (gy 7) (gx 4) (gy 7) 'cool 1.5)
(plot-point 4 7 'ink "P")
```

```check
(number
  (ask "Point P is at (4, 7). What is its first coordinate?")
  (answer 4) (from "4")
  (wrong-if 7 "7 is the second coordinate, how far up. The first is how far across: 4.")
  (hint "The first number of (4, 7)."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.G.A.1: a given point is located by an ordered pair of numbers, called its coordinates")
```

---

## The x-coordinate

The first coordinate is the **x-coordinate**. It tells how far across the point is: read it straight down on the x-axis.

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(line (gx 6) (gy 0) (gx 6) (gy 3) 'cool 1.5)
(plot-point 6 3 'ink "Q")
```

```check
(number
  (ask "What is the x-coordinate of Q?")
  (answer 6) (from "6")
  (wrong-if 3 "3 is how far up Q is. The x-coordinate is how far across: 6.")
  (hint "Follow the thin line down to the x-axis."))
```

---

## The y-coordinate

The second coordinate is the **y-coordinate**. It tells how far up the point is: read it straight across on the y-axis.

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(line (gx 0) (gy 3) (gx 6) (gy 3) 'cool 1.5)
(plot-point 6 3 'ink "Q")
```

```check
(number
  (ask "What is the y-coordinate of Q?")
  (answer 3) (from "3")
  (wrong-if 6 "6 is how far across. The y-coordinate is how far up: 3.")
  (hint "How many units up is Q?"))
```

---

## (2, 5) is not (5, 2)

The order matters. (2, 5) and (5, 2) are different points.

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(plot-point 2 5 'ink "(2, 5)")
(plot-point 5 2 'ink "(5, 2)")
```

```check
(choice
  (ask "Which point is farther up: (2, 5) or (5, 2)?")
  (right "(2, 5)" (true "5 > 2"))
  (wrong "(5, 2)" "(5, 2) is farther right, but only 2 up. (2, 5) has y-coordinate 5, so it is higher.")
  (wrong "They are the same point" "They use the same numbers, but in a different order. They are 2 different points.")
  (hint "Compare the y-coordinates."))
```

---

## A worked example

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(plot-point 8 5 'ink "R")
(plot-point 3 9 'ink "S")
```

```example
(example
  (problem "Read the coordinates of R.")
  (step "Go straight down from R to the x-axis: 8. The x-coordinate is 8.")
  (step "Go straight across from R to the y-axis: 5.")
  (step (choice (ask "So R is at which ordered pair?") (right "(8, 5)")
          (wrong "(5, 8)" "The x-coordinate comes first: across 8, then up 5.")))
  (answer "R = (8, 5)."))
```

---

## Practice

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(plot-point 8 5 'ink "R")
(plot-point 3 9 'ink "S")
```

```check
(number
  (ask "What is the x-coordinate of S?")
  (answer 3) (from "3")
  (wrong-if 9 "9 is how far up S is. The x-coordinate is how far across.")
  (hint "Go straight down from S."))
```

```check
(number
  (ask "What is the y-coordinate of S?")
  (answer 9) (from "9")
  (wrong-if 3 "3 is the x-coordinate. The y-coordinate is how far up: 9.")
  (hint "Go straight across from S to the y-axis."))
```

---

```check
(text
  (ask "Write the ordered pair for a point 0 across and 6 up.")
  (accept "(0, 6)") (accept "(0,6)") (accept "0, 6") (accept "0,6")
  (wrong-if "(6, 0)" "(6, 0) is 6 across and 0 up, on the x-axis. The x-coordinate comes first: 0.")
  (hint "x-coordinate first, then y-coordinate."))
```

A point's coordinates are its x-coordinate, how far across, then its y-coordinate, how far up.

# Lecture

## The other way round

Last time, you had an ordered pair, and you found its point. Now it is
the other way round.

Here is a point, called K. What ordered pair names it? You need to read
two numbers from the grid.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(plot-point 6 9 'ink "K")
(text 250 100 "pair to point" 'centre 'small)
(if (>= (said) 1) (text 250 130 "point to pair?" 'centre 'small 'bold))
```

---

## Coordinates

The two numbers that name a point are its coordinates. Each one is a
coordinate.

K is six across and nine up. So its coordinates are six and nine, and
its ordered pair is (6, 9).

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(line (gx 6) (gy 0) (gx 6) (gy 9) 'cool 1.5)
(line (gx 0) (gy 9) (gx 6) (gy 9) 'cool 1.5)
(plot-point 6 9 'ink "K")
(text 250 100 "coordinates" 'centre 'body)
(if (>= (said) 1) (text 250 130 "(6, 9)" 'centre 'big 'bold))
```

---

## The x-coordinate

The first coordinate is the x-coordinate. It tells how far across the
point is.

To read it, go straight down from the point to the x-axis. You land on
six.

So the x-coordinate of K is six.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(define y (cond ((= (said) 0) 9) ((= (said) 1) (- 9 (clamp (* 4.5 (modulo (seconds) 3)) 0 9))) (else 0)))
(if (< y 9) (line (gx 6) (gy 9) (gx 6) (gy y) 'warm 2.5))
(plot-point 6 9 'ink "K")
(text 250 100 "x-coordinate" 'centre 'small 'bold)
(text 250 116 "how far across" 'centre 'small)
(if (>= (said) 2) (text 250 150 "6" 'centre 'big 'bold))
```

---

## The y-coordinate

The second coordinate is the y-coordinate. It tells how far up the
point is.

To read it, go straight across from the point to the y-axis. You land
on nine.

So the y-coordinate of K is nine. Across first, then up: (6, 9).

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(define x (cond ((= (said) 0) 6) ((= (said) 1) (- 6 (clamp (* 3 (modulo (seconds) 3)) 0 6))) (else 0)))
(if (< x 6) (line (gx 6) (gy 9) (gx x) (gy 9) 'warm 2.5))
(plot-point 6 9 'ink "K")
(text 250 100 "y-coordinate" 'centre 'small 'bold)
(text 250 116 "how far up" 'centre 'small)
(if (>= (said) 2)
  (begin
    (text 250 150 "9" 'centre 'big 'bold)
    (text 250 180 "(6, 9)" 'centre 'body 'bold)))
```

---

## Read in order

A common slip is to read the numbers in the wrong order.

If you read up first, you write (9, 6). But that is a different point:
nine across and six up.

Always read across first. The x-coordinate comes first, just as x comes
before y.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(plot-point 6 9 'ink "K")
(if (>= (said) 1)
  (begin
    (plot-point 9 6 'grey "(9, 6)")
    (text 250 72 "(9, 6): not K" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 250 135 "x first," 'centre 'body 'bold)
    (text 250 155 "then y" 'centre 'body 'bold)))
```

---

## Points in a line

Here is something useful. These three points all have the x-coordinate
three.

They sit on one line that goes straight up. Every point on that line is
three across.

These three points all have the y-coordinate six. They sit on one line
that goes straight across.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(if (>= (said) 1) (line (gx 3) (gy 0) (gx 3) (gy 10) 'cool 2))
(plot-point 3 1 'ink)
(plot-point 3 4 'ink)
(plot-point 3 8 'ink)
(text 250 100 "across 3" 'centre 'small 'bold)
(if (>= (said) 2)
  (begin
    (line (gx 0) (gy 6) (gx 10) (gy 6) 'warm 2)
    (plot-point 1 6 'ink)
    (plot-point 4 6 'ink)
    (plot-point 8 6 'ink)
    (text 250 140 "up 6" 'centre 'small 'bold)))
```

---

## Start at zero

Points sit where the grid lines cross, not inside the squares.

To read a coordinate, count the lines from the origin. The origin is
zero, not one.

This point is two across and four up, so it is (2, 4). If you count
the axis as one, you get (3, 5), and that is wrong.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(plot-point 2 4 'warm)
(if (>= (said) 1)
  (begin
    (circle (gx 0) (gy 0) 5 'ink)
    (text 250 100 "the origin: 0" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 250 130 "(2, 4)" 'centre 'body 'bold)
    (text 250 160 "(3, 5)" 'centre 'body)
    (line 222 155 278 155 'bad 2)))
```

---

## One example, slowly

Read the coordinates of point M.

Go straight down from M to the x-axis. You land on seven. That is the
x-coordinate.

Go straight across from M to the y-axis. You land on four. That is the
y-coordinate.

So M is at (7, 4). Check: from the origin, go seven across and four up.
You land right on M.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(plot-point 7 4 'ink "M")
(if (>= (said) 1)
  (begin
    (line (gx 7) (gy 4) (gx 7) (gy 0) 'warm 2)
    (text 250 90 "x-coordinate" 'centre 'small)
    (text 250 106 "7" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line (gx 7) (gy 4) (gx 0) (gy 4) 'cool 2)
    (text 250 128 "y-coordinate" 'centre 'small)
    (text 250 144 "4" 'centre 'small 'bold)))
(if (>= (said) 3) (text 250 172 "M = (7, 4)" 'centre 'body 'bold))
```

---

## On a map

Grids like this are used on maps. A park map might put the pond at
(2, 7) and the gate at (8, 1).

Read the coordinates, and anyone can find the same spot.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(plot-point 2 7 'cool "pond")
(plot-point 8 1 'warm "gate")
(text 250 100 "pond: (2, 7)" 'centre 'small)
(text 250 120 "gate: (8, 1)" 'centre 'small)
(if (>= (said) 1) (text 250 155 "the same spot" 'centre 'small 'bold))
```

---

## In short

A point's ordered pair gives its coordinates.

The x-coordinate comes first: go straight down to read it. The
y-coordinate comes second: go straight across.

Across first, then up. Next, you will read some yourself.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(plot-point 6 9 'ink "K")
(if (>= (said) 1)
  (begin
    (line (gx 6) (gy 9) (gx 6) (gy 0) 'warm 2)
    (line (gx 6) (gy 9) (gx 0) (gy 9) 'cool 2)
    (text 250 100 "x: down" 'centre 'small)
    (text 250 120 "y: across" 'centre 'small)))
(if (>= (said) 2) (text 250 155 "(6, 9)" 'centre 'body 'bold))
```
