# Axes and the origin

```lesson
(objective "Describe the coordinate plane as two perpendicular number lines, the axes, that cross at their 0s, the origin.")
(standards "5.G.A.1")
(minutes 20)
(keywords "coordinate plane" "axis (of a graph)" "origin (of a graph)")
```

You can make a map for numbers from two number lines.

Take a number line that goes across. Draw a second number line that goes straight up, perpendicular to the first.

```figure
(number-line 60 260 200 0 10 1 1)
(line 60 200 60 20 'ink 1.5)
(for-range 1 10 (lambda (j) (line 56 (- 200 (* j 20)) 64 (- 200 (* j 20)) 'ink 1) (text 50 (- 204 (* j 20)) j 'right 'tiny)))
(caption "Two number lines, perpendicular")
```

Each number line is called an **axis**. The two together are the axes.

```check
(choice
  (ask "How do the two axes meet?")
  (right "They are perpendicular: they meet at a right angle.")
  (wrong "They are parallel." "Parallel lines never meet. The axes cross, one across and one straight up.")
  (wrong "They meet at an acute angle." "One axis goes across and the other straight up: that is a right angle.")
  (hint "One goes across, one goes straight up."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.G.A.1: a pair of perpendicular number lines, called axes, to define a coordinate system")
```

---

## The origin

The axes cross at the 0 of each number line. That point is the **origin**.

```figure
(m5p4-plane 60 20 20 10 10 1 "" "")
(circle (gx 0) (gy 0) 5 'warm)
(ring (gx 0) (gy 0) 5 'ink 1)
(arrow 128 160 (+ (gx 0) 5) (- (gy 0) 5) 'ink 1.5)
(rect 128 146 80 18 'paper)
(text 132 160 "the origin" 'small)
```

```check
(choice
  (ask "Which number is at the origin on each axis?")
  (right "0 on both")
  (wrong "1 on both" "The first mark after the origin is 1. The axes cross at their 0s.")
  (wrong "10 on both" "10 is at the far end of each axis. They cross at 0.")
  (hint "Where does each number line start?"))
```

---

## The coordinate plane

With grid lines through every number, the axes make a **coordinate plane**: a flat grid where every point can be found from the numbers on the axes.

The grid lines are evenly spaced, like the marks on a number line.

```figure
(m5p4-plane 60 20 20 10 10 1 "" "")
```

```check
(choice
  (ask "On this coordinate plane, how far apart are the grid lines?")
  (right "1 unit, the same everywhere")
  (wrong "Closer near the origin" "The lines are evenly spaced, like a number line. Each step is 1 unit.")
  (wrong "2 units" "The numbers go 1, 2, 3...: each line is 1 more than the last.")
  (hint "Read the numbers along an axis."))
```

---

## Practice

```check
(choice
  (ask "What is the origin?")
  (right "the point where the axes cross, at 0 on each")
  (wrong "the top of the up axis" "The origin is where the two number lines cross, at their 0s.")
  (wrong "any point on the grid" "Only one point is the origin: where the axes cross.")
  (hint "Where do the two number lines meet?"))
```

```check
(number
  (ask "How many axes does a coordinate plane have?")
  (answer 2) (unit "axes") (from "2")
  (wrong-if 4 "A square of the grid has 4 sides, but there are only 2 axes: one across and one up.")
  (hint "One across, one up."))
```

A coordinate plane is made of two perpendicular axes that cross at the origin, 0 on each.

# Lecture

## Where is the star?

Here is a treasure map. How can you tell a friend just where the star
is?

Saying "near the middle" is not exact. You need numbers.

On a number line, one number tells you where a point is. On a flat map,
you will need two.

```figure
(still
  (frame 40 30 240 160 'ink 2)
  (path '(60 150 100 120 140 140 180 100) 'grey 1.5)
  (poly '(210 62 215 76 230 76 218 85 223 100 210 91 197 100 202 85 190 76 205 76) 'warm))
(if (>= (said) 1) (text 160 214 "\"near the middle\"? not exact" 'centre 'small))
(if (>= (said) 2) (text 160 234 "a line: 1 number. a map: 2" 'centre 'small 'bold))
```

---

## One number line

Start with a number line that goes across.

One number tells you where a point is on it. Here is three.

But a point up above the line has no place on it. One number line is
not enough.

```figure
(number-line 60 260 200 0 10 1 1)
(if (>= (said) 1) (nl-mark 3 'warm "3"))
(if (>= (said) 2)
  (begin
    (circle (nl-x 3) 110 5 'warm)
    (ring (nl-x 3) 110 5 'ink 1)
    (text (+ (nl-x 3) 12) 114 "?" 'big 'bold)))
```

---

## A second number line

Draw a second number line that goes straight up.

It starts at the same zero. The two lines meet at a right angle. We say
they are perpendicular.

Each number line is called an axis. The two together are called the
axes.

```figure
(number-line 60 260 200 0 10 1 1)
(define top (- 200 (* 180 (clamp (/ (seconds) 2) 0 1))))
(line 60 200 60 top 'ink 1.5)
(for-range 1 10
  (lambda (j)
    (let ((y (- 200 (* j 18))))
      (if (>= y top)
        (begin
          (line 56 y 64 y 'ink 1)
          (text 50 (+ y 4) j 'right 'tiny))))))
(if (>= (said) 1) (m5p4-right 60 200 0))
(if (>= (said) 2)
  (begin
    (text 200 190 "an axis" 'centre 'small 'bold)
    (text 72 60 "an axis" 'small 'bold)))
```

---

## The origin

The axes cross at one point. It is zero on both number lines.

This point is called the origin. Origin means where something starts.

Every number on the axes is counted from the origin.

```figure
(m5p4-plane 60 20 20 10 10 1 "" "")
(circle (gx 0) (gy 0) 5 'warm)
(ring (gx 0) (gy 0) 5 'ink 1)
(if (>= (said) 1)
  (begin
    (arrow 128 160 (+ (gx 0) 5) (- (gy 0) 5) 'ink 1.5)
    (rect 128 146 80 18 'paper)
    (text 132 160 "the origin" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow (gx 0) 212 (gx 4) 212 'warm 2)
    (arrow 68 (gy 0) 68 (gy 4) 'warm 2)
    (rect 144 182 112 18 'paper)
    (text 200 196 "count from here" 'centre 'small)))
```

---

## A grid

Now draw a line through every number, across and up.

The lines make a grid. Together with the axes, it is called a
coordinate plane.

The grid lines are evenly spaced, like the marks on a number line. Each
step is one unit.

```figure
(define k (if (>= (said) 1) 20 (min 20 (floor (* 3 (seconds))))))
(if (>= (said) 1)
  (m5p4-plane 60 20 20 10 10 1 "" "")
  (begin
    (number-line 60 260 220 0 10 1 1)
    (line 60 220 60 20 'ink 1.5)
    (for-range 0 k
      (lambda (i)
        (if (< i 10)
          (line (+ 80 (* 20 i)) 20 (+ 80 (* 20 i)) 220 'grey 1)
          (line 60 (- 200 (* 20 (- i 10))) 260 (- 200 (* 20 (- i 10))) 'grey 1))))))
(if (>= (said) 2)
  (begin
    (rect (gx 3) (gy 4) 20 20 'warm)
    (text 240 100 "1 unit" 'centre 'small 'bold)
    (arrow 222 102 (gx 4) (gy 3.5) 'ink 1)))
```

---

## Two mistakes

Two mistakes are common.

The axes cross at zero, not at one. One is the first mark after the
origin.

And the grid lines do not crowd near the origin. Every step is the same:
one unit.

```figure
(still (m5p4-plane 60 20 20 10 10 1 "" ""))
(graph 60 20 200 200 0 10 0 10)
(if (>= (said) 1)
  (begin
    (circle (gx 0) (gy 0) 5 'warm)
    (rect 146 138 126 18 'paper)
    (text 150 152 "cross at 0, not 1" 'small 'bold)))
(if (>= (said) 2)
  (for-range 0 10
    (lambda (i) (rect (+ (gx i) 3) (+ (gy 2) 3) 14 14 'warm))))
```

---

## Two numbers, one point

Now you can find any point on the grid with two numbers.

Start at the origin. Go across three. Then go up five.

Here is the point. Two numbers find one point.

```figure
(still (m5p4-plane 60 20 20 10 10 1 "" ""))
(graph 60 20 200 200 0 10 0 10)
(define u (modulo (seconds) 5))
(define px (if (>= (said) 2) 3 (if (>= (said) 1) (min 3 (* 2 u)) 0)))
(define py (if (>= (said) 2) 5 (if (>= (said) 1) (clamp (* 2.5 (- u 1.5)) 0 5) 0)))
(if (>= (said) 1)
  (begin
    (line (gx 0) (gy 0) (gx px) (gy 0) 'warm 3)
    (if (> py 0) (line (gx 3) (gy 0) (gx 3) (gy py) 'warm 3))))
(circle (gx px) (gy py) 5 'warm)
(ring (gx px) (gy py) 5 'ink 1)
(if (>= (said) 1)
  (begin
    (rect 120 36 136 18 'paper)
    (text 124 50 "across 3, then up 5" 'small 'bold)))
```

---

## Maps with grids

You have seen grids like this before. Many maps have one. You find a
town by a letter across and a number down.

A coordinate plane does the same job. But it uses a number on each
axis, counted from the origin.

```figure
(still
  (grid 60 40 5 4 40)
  (for-range 0 5
    (lambda (i) (text (+ 80 (* 40 i)) 32 (list-ref '("A" "B" "C" "D" "E") i) 'centre 'small)))
  (for-range 0 4
    (lambda (j) (text 50 (+ 64 (* 40 j)) (+ j 1) 'right 'small))))
(circle 160 100 6 'warm)
(ring 160 100 6 'ink 1)
(text 160 216 "the town: C, 2" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 234 "a plane: a number on each axis" 'centre 'tiny))
```

---

## In short

A coordinate plane is made of two number lines, the axes. One goes
across, and one goes straight up.

They are perpendicular, and they cross at zero on each. That point is
the origin.

Grid lines through every number make a flat map for numbers. Next, you
will try some questions.

```figure
(still (m5p4-plane 60 20 20 10 10 1 "" ""))
(if (>= (said) 1)
  (begin
    (circle 60 220 5 'warm)
    (m5p4-right 60 220 0)
    (rect 146 136 140 18 'paper)
    (text 150 150 "the origin: 0 and 0" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (rect 146 96 130 18 'paper)
    (text 150 110 "every step: 1 unit" 'small)))
```
