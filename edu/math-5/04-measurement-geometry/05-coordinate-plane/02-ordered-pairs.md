# Ordered pairs

```lesson
(objective "Plot a point from an ordered pair such as (3, 5): from the origin, 3 along the x-axis, then 5 in the direction of the y-axis.")
(standards "5.G.A.1")
(minutes 25)
(keywords "ordered pair" "x-axis" "y-axis")
```

You can find a point on the coordinate plane from two numbers.

The axis that goes across is the **x-axis**. Its numbers grow to the right.

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "")
```

```check
(choice
  (ask "Which way does the x-axis go?")
  (right "across, from the origin to the right")
  (wrong "straight up" "The axis that goes up is the other one. The x-axis goes across.")
  (hint "Look at the label x."))
```

---

## The y-axis

The axis that goes straight up is the **y-axis**. Its numbers grow upward.

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
```

```check
(choice
  (ask "On the y-axis, where is 7?")
  (right "7 units up from the origin")
  (wrong "7 units right of the origin" "That is 7 on the x-axis. The y-axis goes up.")
  (hint "The y-axis goes up."))
```

---

## Two numbers, in order

An **ordered pair** is two numbers in parentheses, like (3, 5). The order matters.

- The first number says how far to go along the x-axis.
- The second says how far to go in the direction of the y-axis.

To plot (3, 5): start at the origin, go 3 to the right, then 5 up.

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(arrow (gx 0) (gy 0) (gx 3) (gy 0) 'warm 2.5)
(arrow (gx 3) (gy 0) (gx 3) (gy 5) 'warm 2.5)
(plot-point 3 5 'ink "(3, 5)")
```

```check
(choice
  (ask "To plot (6, 2), what do you do first from the origin?")
  (right "Go 6 to the right.")
  (wrong "Go 6 up." "The first number is along the x-axis, which goes across. Go 6 right, then 2 up.")
  (wrong "Go 2 to the right." "2 is the second number: it says how far up. The first number, 6, is across.")
  (hint "The first number goes with the x-axis."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 5, 5.G.A.1: the first number indicates how far to travel from the origin in the direction of one axis, and the second number in the direction of the second axis")
```

---

## Find the point

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(plot-point 2 6 'ink "A")
(plot-point 6 2 'ink "B")
(plot-point 4 4 'ink "C")
(plot-point 7 8 'ink "D")
```

```check
(choice
  (ask "Which point is at (6, 2)?")
  (right "B")
  (wrong "A" "A is 2 across and 6 up: that is (2, 6). For (6, 2), go 6 across first.")
  (wrong "C" "C is 4 across and 4 up.")
  (wrong "D" "D is 7 across and 8 up.")
  (hint "Go 6 to the right, then 2 up."))
```

---

## A worked example

```example
(example
  (problem "Plot (0, 4).")
  (step "Start at the origin.")
  (step "The first number is 0: do not move across.")
  (step (choice (ask "Then go 4 up. Where is the point?") (right "on the y-axis, at 4")
          (wrong "on the x-axis, at 4" "You moved 0 across and 4 up, so you are on the y-axis.")))
  (answer "(0, 4) is on the y-axis, 4 up from the origin."))
```

---

## Practice

```figure
(m5p4-plane 60 20 20 10 10 1 "x" "y")
(plot-point 2 6 'ink "A")
(plot-point 6 2 'ink "B")
(plot-point 4 4 'ink "C")
(plot-point 7 8 'ink "D")
```

```check
(choice
  (ask "Which point is at (2, 6)?")
  (right "A")
  (wrong "B" "B is (6, 2): 6 across, 2 up. For (2, 6), go 2 across, then 6 up.")
  (wrong "D" "D is 7 across and 8 up.")
  (hint "2 to the right, then 6 up."))
```

```check
(choice
  (ask "Where is the point (5, 0)?")
  (right "on the x-axis, 5 right of the origin")
  (wrong "on the y-axis, 5 up" "The second number, 0, means you do not go up. The point is on the x-axis.")
  (wrong "at the origin" "The origin is (0, 0). (5, 0) is 5 to the right of it.")
  (hint "5 across, 0 up."))
```

To plot an ordered pair, go along the x-axis by the first number, then up by the second.

# Lecture

## Which number first?

To find this point, start at the origin. Go across three, then up five.

Two numbers found one point. But which number comes first?

Everyone uses the same order. Then everyone finds the same point.

```figure
(still
  (m5p4-plane 50 50 14 10 10 1 "" "")
  (text 250 100 "across 3" 'centre 'small)
  (text 250 120 "up 5" 'centre 'small))
(graph 50 50 140 140 0 10 0 10)
(line (gx 0) (gy 0) (gx 3) (gy 0) 'warm 3)
(line (gx 3) (gy 0) (gx 3) (gy 5) 'warm 3)
(circle (gx 3) (gy 5) 4 'warm)
(ring (gx 3) (gy 5) 4 'ink 1)
(if (>= (said) 1) (text 160 34 "which number first?" 'centre 'body 'bold))
(if (>= (said) 2) (text 250 160 "one order" 'centre 'small 'bold))
```

---

## The x-axis

First, the axes get names. The axis that goes across is the x-axis.

Its numbers grow to the right: one, two, three, and on.

One way to remember it: x is a cross, so x goes across.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" ""))
(graph 50 50 140 140 0 10 0 10)
(line (gx 0) (gy 0) (gx 10) (gy 0) 'warm 3)
(text 250 110 "the x-axis" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 250 140 "numbers grow" 'centre 'small)
    (text 250 156 "to the right" 'centre 'small)))
(if (>= (said) 2) (text 160 34 "x: across" 'centre 'body 'bold))
```

---

## The y-axis

The axis that goes straight up is the y-axis.

Its numbers grow upward, from the origin to the top.

So the x-axis goes across, and the y-axis goes up.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(line (gx 0) (gy 0) (gx 0) (gy 10) 'warm 3)
(text 250 110 "the y-axis" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 250 140 "numbers grow" 'centre 'small)
    (text 250 156 "upward" 'centre 'small)))
(if (>= (said) 2) (text 160 34 "x: across    y: up" 'centre 'body 'bold))
```

---

## An ordered pair

Now the two numbers. We write them in parentheses, with a comma
between them: (3, 5).

The first number says how far to go along the x-axis.

The second number says how far to go in the direction of the y-axis.

Two numbers in this order are called an ordered pair. The order
matters.

```figure
(still
  (text 100 90 "(" 36 'centre)
  (text 125 90 "3" 36 'centre)
  (text 160 90 "," 36 'centre)
  (text 195 90 "5" 36 'centre)
  (text 220 90 ")" 36 'centre))
(if (>= (said) 1)
  (begin
    (arrow 125 130 125 102 'ink 1.5)
    (text 125 145 "across: x" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 195 130 195 102 'ink 1.5)
    (text 195 145 "up: y" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 200 "an ordered pair" 'centre 'body 'bold))
```

---

## Plot (3, 5)

To plot (3, 5), start at the origin.

The first number is three. Go three to the right, along the x-axis.

The second number is five. From there, go five up.

Mark the point. That is (3, 5).

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(define px (if (>= (said) 2) 3 (if (= (said) 1) (min 3 (* 1.5 (modulo (seconds) 4))) 0)))
(define py (if (>= (said) 3) 5 (if (= (said) 2) (min 5 (* 2.5 (modulo (seconds) 4))) 0)))
(if (= (said) 0) (circle (gx 0) (gy 0) 5 'warm))
(if (> px 0.2) (arrow (gx 0) (gy 0) (gx px) (gy 0) 'warm 2.5))
(if (> py 0.2) (arrow (gx 3) (gy 0) (gx 3) (gy py) 'warm 2.5))
(text 250 90 (if (= (said) 0) "start: origin" "(3, 5)") 'centre 'small 'bold)
(if (>= (said) 1) (text 250 120 "right 3" 'centre 'small))
(if (>= (said) 2) (text 250 140 "then up 5" 'centre 'small))
(if (>= (said) 3) (plot-point 3 5 'ink "(3, 5)"))
```

---

## The order matters

Swap the numbers, and you get a different point.

(2, 6) is two across, then six up.

(6, 2) is six across, then two up. It is far from (2, 6).

A common slip is to go up first. Always go across first, with the first
number.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(if (>= (said) 1)
  (begin
    (path (list (gx 0) (gy 0) (gx 2) (gy 0) (gx 2) (gy 6)) 'warm 2)
    (plot-point 2 6 'ink "(2, 6)")))
(if (>= (said) 2)
  (begin
    (path (list (gx 0) (gy 0) (gx 6) (gy 0) (gx 6) (gy 2)) 'cool 2)
    (plot-point 6 2 'ink "(6, 2)")))
(if (>= (said) 3)
  (begin
    (text 250 110 "across" 'centre 'body 'bold)
    (text 250 130 "first" 'centre 'body 'bold)))
```

---

## Zeros

What if a number is zero? Plot (0, 4).

Zero across means you do not move across. Go four up. The point is on
the y-axis.

And (5, 0) is five across and zero up. It is on the x-axis.

The pair (0, 0) is the origin itself.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(if (>= (said) 1)
  (begin
    (plot-point 0 4 'warm "(0, 4)")
    (text 250 100 "(0, 4): on y" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point 5 0 'warm "(5, 0)")
    (text 250 125 "(5, 0): on x" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (circle (gx 0) (gy 0) 5 'ink)
    (text 250 150 "(0, 0):" 'centre 'small 'bold)
    (text 250 166 "the origin" 'centre 'small 'bold)))
```

---

## Three points

Now plot three points: (1, 2), (2, 4) and (3, 6).

For each one, go across by the first number. Then go up by the second.

Look: the three points lie on a straight line. Later, you will see why
some pairs of numbers make lines like this.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(text 250 90 "(1, 2)" 'centre 'small)
(text 250 110 "(2, 4)" 'centre 'small)
(text 250 130 "(3, 6)" 'centre 'small)
(if (>= (said) 1)
  (begin
    (plot-point 1 2 'warm)
    (plot-point 2 4 'warm)
    (plot-point 3 6 'warm)))
(if (>= (said) 2)
  (begin
    (line (gx 0) (gy 0) (gx 4) (gy 8) 'grey 1)
    (text 250 160 "a straight line" 'centre 'small 'bold)))
```

---

## One example, slowly

Plot (8, 3). Start at the origin.

The first number is eight. Go eight to the right.

The second number is three. Go three up.

Mark the point. Check: it is eight across from the y-axis, and three
up from the x-axis.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(text 250 90 "(8, 3)" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (arrow (gx 0) (gy 0) (gx 8) (gy 0) 'warm 2.5)
    (text 250 120 "right 8" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow (gx 8) (gy 0) (gx 8) (gy 3) 'warm 2.5)
    (text 250 140 "up 3" 'centre 'small)))
(if (>= (said) 3) (plot-point 8 3 'ink "(8, 3)"))
```

---

## In short

The x-axis goes across. The y-axis goes up.

An ordered pair like (3, 5) shows the way. Go across by the first
number, then up by the second.

The order matters. Next, you will plot some yourself.

```figure
(still (m5p4-plane 50 50 14 10 10 1 "x" "y"))
(graph 50 50 140 140 0 10 0 10)
(text 250 100 "x: across" 'centre 'small)
(text 250 120 "y: up" 'centre 'small)
(if (>= (said) 1)
  (begin
    (path (list (gx 0) (gy 0) (gx 3) (gy 0) (gx 3) (gy 5)) 'warm 2.5)
    (plot-point 3 5 'ink "(3, 5)")))
(if (>= (said) 2) (text 250 150 "order matters" 'centre 'small 'bold))
```
