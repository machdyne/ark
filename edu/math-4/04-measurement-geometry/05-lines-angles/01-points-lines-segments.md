# Points, lines and segments

```lesson
(objective "Draw and name points, lines and line segments, and tell a line from a line segment by its endpoints.")
(standards "4.G.A.1")
(minutes 20)
(keywords "line segment" "endpoint")
```

You can tell a line from a part of a line, and name each one with letters.

In geometry, a **point** is an exact place. You draw it as a dot and name it with a capital letter.

```figure
(dot 80 120)
(label 80 105 "A" 'body 'bold)
(dot 230 90)
(label 230 75 "B" 'body 'bold)
(caption "Point A and point B")
```

```check
(choice
  (ask "How do you name a point?")
  (right "with a capital letter, like A")
  (wrong "with a number, like 3" "Numbers are for counting and measuring. A point is named with a capital letter.")
  (wrong "it has no name" "You give each point a name, a capital letter, so you can talk about it.")
  (hint "Look at the figure."))
```

---

## A line

A **line** is straight and goes on without end in both directions. You draw arrows at both ends to show it never stops.

You name a line with 2 points on it: line AB.

```figure
(arrow 160 120 300 70 'ink 2)
(arrow 160 120 20 170 'ink 2)
(dot 90 145)
(label 90 135 "A" 'body 'bold)
(dot 230 95)
(label 230 85 "B" 'body 'bold)
(caption "Line AB")
```

```check
(choice
  (ask "Why does a line have an arrow at each end?")
  (right "It goes on without end both ways.")
  (wrong "It points the way to walk." "The arrows do not show a way to go. They show the line never stops, in both directions.")
  (wrong "It shows where the line stops." "A line never stops. The arrows show it keeps going.")
  (hint "Can you measure how long a line is?"))
```

---

## A line segment

A **line segment** is part of a line between 2 points. It has a length you can measure.

Each end point of a segment is an **endpoint**. You name a segment by its endpoints: segment CD.

```figure
(line 60 150 260 80 'ink 2)
(dot 60 150)
(label 60 172 "C" 'body 'bold)
(dot 260 80)
(label 260 70 "D" 'body 'bold)
(caption "Segment CD: 2 endpoints")
```

```check
(number
  (ask "How many endpoints does a line segment have?")
  (answer 2) (from "2")
  (wrong-if 0 "That is a line. A line segment stops at both ends: 2 endpoints.")
  (wrong-if 1 "A segment stops at both ends, so it has 2 endpoints.")
  (hint "Count the dots at the ends of segment CD."))
```

---

## Line or segment?

Look at the ends. Arrows at both ends: a line. Dots at both ends: a line segment.

```figure
(define k (choice 'k '("first" "second") "Show"))
(if (= k 0)
    (begin (arrow 160 120 290 120 'ink 2) (arrow 160 120 30 120 'ink 2)
           (dot 100 120) (label 100 108 "E" 'body 'bold) (dot 220 120) (label 220 108 "F" 'body 'bold))
    (begin (line 60 120 260 120 'ink 2)
           (dot 60 120) (label 60 108 "E" 'body 'bold) (dot 260 120) (label 260 108 "F" 'body 'bold)))
```

```check
(choice
  (ask "Choose the first figure. Is it a line or a line segment?")
  (right "a line")
  (wrong "a line segment" "It has arrows at both ends, so it goes on without end. That is a line.")
  (hint "Look at the ends."))
```

---

## A worked example

```example
(example
  (problem "Draw segment PQ.")
  (step "Draw a dot. Name it P.")
  (step "Draw another dot. Name it Q.")
  (step (choice (ask "What do you draw between them?")
          (right "a straight part from P to Q, with no arrows")
          (wrong "a straight part with arrows past P and Q" "Arrows make a line that never ends. A segment stops at its endpoints.")))
  (answer "Segment PQ: a straight part with endpoints P and Q."))
```

---

## Practice

```check
(choice
  (ask "Which can you measure the length of?")
  (right "a line segment")
  (wrong "a line" "A line goes on without end, so it has no length to measure.")
  (hint "Which one stops?"))
```

```check
(choice
  (ask "A side of a triangle starts at one corner and stops at another. What is it?")
  (right "a line segment")
  (wrong "a line" "The side stops at 2 corners. Those are its endpoints, so it is a segment.")
  (wrong "a point" "A point is one exact place. A side is straight and has length.")
  (hint "Does the side go on for ever?"))
```

A line has no endpoints and goes on for ever; a line segment has 2 endpoints.

# Lecture

## Building blocks

Every shape you draw is made of simple parts. Today you meet three of
them.

A point. A line. And a line segment.

You will learn how to draw each one, how to name it, and how to tell
them apart.

```figure
(still (m4p4-shape '(80 180 240 180 160 60) #f))
(if (>= (said) 1)
  (begin
    (dot 80 180) (dot 240 180) (dot 160 60)
    (text 174 60 "a point" 'left 'small)
    (text 206 122 "a segment" 'left 'small)))
(if (>= (said) 2) (caption "shapes are made of points and segments"))
```

---

## A point

A point is an exact place. It has no size at all.

You draw it as a small dot.

You name it with a capital letter. Here is point A, and here is point
B.

```figure
(if (>= (said) 1) (dot 80 120))
(if (>= (said) 1) (dot 230 90))
(if (>= (said) 2)
  (begin
    (label 80 105 "A" 'body 'bold)
    (label 230 75 "B" 'body 'bold)
    (caption "point A and point B")))
(if (= (said) 0) (text 160 120 "an exact place" 'centre 'body))
```

---

## A line

A line is straight. It goes on and on, in both directions, and never
stops.

We can not draw something that never ends. So we draw a part of it,
with an arrow at each end.

The arrows say: it keeps going this way, and this way too.

```figure
(define g (* 130 (clamp (/ (modulo (seconds) 5) 3) 0 1)))
(if (= (said) 0)
  (begin
    (line (- 160 g) 120 (+ 160 g) 120 'ink 2)
    (text 160 180 "on and on, both ways" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (arrow 160 120 300 120 'ink 2)
    (arrow 160 120 20 120 'ink 2)))
(if (>= (said) 2)
  (begin
    (text 280 105 "and on" 'centre 'small)
    (text 40 105 "and on" 'centre 'small)))
```

---

## Naming a line

To name a line, pick 2 points on it. Then use their letters.

This is line A B. You could also call it line B A. It is the same
line.

```figure
(still
  (arrow 160 120 300 70 'ink 2)
  (arrow 160 120 20 170 'ink 2)
  (dot 90 145) (label 90 135 "A" 'body 'bold)
  (dot 230 95) (label 230 85 "B" 'body 'bold))
(if (>= (said) 1) (text 160 220 "line AB = line BA" 'centre 'body 'bold))
```

---

## A line segment

Now cut out a part of a line, between 2 points. That is a line
segment.

It does not go on. It stops at both ends. Each end is called an
endpoint.

Because it stops, you can measure how long it is.

You name it by its endpoints. This is segment C D.

```figure
(still (line 20 120 300 120 'grey 1))
(line 60 120 260 120 'ink 3)
(if (>= (said) 1)
  (begin
    (dot 60 120) (dot 260 120)
    (text 60 145 "endpoint" 'centre 'tiny)
    (text 260 145 "endpoint" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (line 60 175 260 175 'ink 1)
    (line 60 169 60 181 'ink 1) (line 260 169 260 181 'ink 1)
    (text 160 195 "a length" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (label 60 105 "C" 'body 'bold)
    (label 260 105 "D" 'body 'bold)
    (caption "segment CD")))
```

---

## Line or segment?

So how can you tell them apart? Look at the ends.

Arrows at both ends: it is a line. It never stops.

Dots at both ends: it is a line segment. It has 2 endpoints.

```figure
(still (text 160 40 "look at the ends" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 160 100 290 100 'ink 2) (arrow 160 100 30 100 'ink 2)
    (dot 100 100) (label 100 88 "E" 'small 'bold)
    (dot 220 100) (label 220 88 "F" 'small 'bold)
    (text 160 125 "line EF" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 60 180 260 180 'ink 2)
    (dot 60 180) (label 60 168 "E" 'small 'bold)
    (dot 260 180) (label 260 168 "F" 'small 'bold)
    (text 160 205 "segment EF" 'centre 'small)))
```

---

## A mistake to watch for

Some people think the arrows show a way to walk, like a sign.

They do not. They only show that the line goes on for ever, both ways.

So a line has no length you can measure. Only a segment does, because
it stops.

```figure
(still
  (arrow 160 100 290 100 'ink 2)
  (arrow 160 100 30 100 'ink 2))
(if (= (said) 0) (text 160 150 "a way to walk? no" 'centre 'body))
(if (>= (said) 1) (text 160 150 "it goes on for ever" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 90 200 230 200 'ink 2) (dot 90 200) (dot 230 200)
    (text 160 225 "only a segment has a length" 'centre 'small)))
```

---

## An example, slowly

Let's draw segment P Q.

First, draw a dot. Name it P.

Then draw another dot. Name it Q.

Now draw a straight part from P to Q. Stop at the dots. No arrows!

```figure
(if (>= (said) 1) (begin (dot 70 140) (label 70 128 "P" 'body 'bold)))
(if (>= (said) 2) (begin (dot 250 100) (label 250 88 "Q" 'body 'bold)))
(if (>= (said) 3)
  (let ((u (clamp (/ (modulo (seconds) 5) 2) 0 1)))
    (line 70 140 (lerp 70 250 u) (lerp 140 100 u) 'ink 2)
    (if (= u 1) (caption "segment PQ"))))
```

---

## All around you

You see segments all around you. The edge of a book is one. It starts
at one corner and stops at another.

The sides of a triangle are segments too. Each side stops at 2
corners, its endpoints.

```figure
(still
  (frame 30 50 110 150 'ink 2)
  (m4p4-shape '(180 190 300 190 240 70) #f))
(if (>= (said) 0)
  (begin
    (line 30 50 140 50 'warm 4)
    (dot 30 50) (dot 140 50)))
(if (>= (said) 1)
  (begin
    (line 180 190 300 190 'warm 4)
    (dot 180 190) (dot 300 190) (dot 240 70)))
```

---

## In short

A point is an exact place, named with a capital letter.

A line is straight and goes on for ever both ways. It has arrows at
its ends.

A line segment is part of a line. It has 2 endpoints, and a length.

```figure
(still (dot 60 50) (label 60 38 "A" 'small 'bold) (text 160 55 "point" 'left 'small))
(if (>= (said) 1)
  (begin
    (arrow 90 110 150 110 'ink 2) (arrow 90 110 30 110 'ink 2)
    (text 160 115 "line" 'left 'small)))
(if (>= (said) 2)
  (begin
    (line 30 170 150 170 'ink 2) (dot 30 170) (dot 150 170)
    (text 160 175 "line segment" 'left 'small)))
```
