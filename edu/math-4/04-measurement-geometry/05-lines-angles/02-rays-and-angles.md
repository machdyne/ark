# Rays and angles

```lesson
(objective "Draw a ray, and draw and name an angle as two rays with a common endpoint, its vertex.")
(standards "4.G.A.1")
(minutes 20)
(keywords "ray (in geometry)" "angle" "vertex (of an angle)")
```

You can draw a ray, and then put 2 rays together.

A **ray** is part of a line with 1 endpoint. It goes on without end in 1 direction. You draw it with a dot at one end and an arrow at the other.

```figure
(dot 50 130)
(arrow 50 130 290 80 'ink 2)
(label 50 155 "A" 'body 'bold)
(dot 170 105)
(label 170 95 "B" 'body 'bold)
(caption "Ray AB: it starts at A and goes through B")
```

You name a ray with its endpoint first: ray AB.

```check
(number
  (ask "How many endpoints does a ray have?")
  (answer 1) (from "1")
  (wrong-if 2 "2 endpoints make a line segment. A ray stops at one end and goes on at the other.")
  (wrong-if 0 "No endpoints is a line. A ray starts at 1 endpoint.")
  (hint "Look at the ends: a dot and an arrow."))
```

---

## An angle

An **angle** is 2 rays with the same endpoint.

That shared endpoint is the **vertex** of the angle. The rays are the sides of the angle.

```figure
(m4p4-angle 80 170 200 0 50 #f)
(label 70 190 "B" 'body 'bold)
(dot 250 170)
(label 250 190 "C" 'body 'bold)
(dot 170 62.8)
(label 156 60 "A" 'body 'bold)
(caption "Angle ABC: vertex B")
```

```check
(choice
  (ask "Where is the vertex of an angle?")
  (right "where the 2 rays start")
  (wrong "at the end of an arrow" "The arrows go on without end. The vertex is the shared endpoint, where the rays start.")
  (wrong "in the middle of a ray" "The vertex is the endpoint the 2 rays share.")
  (hint "The rays have the same endpoint."))
```

---

## Naming an angle

Name an angle with 3 letters: a point on one ray, the vertex, a point on the other ray. The vertex is always in the middle.

Angle ABC and angle CBA are the same angle. You can also call it angle B.

```check
(choice
  (ask "An angle has vertex T, with point S on one ray and point U on the other. Which is a right name?")
  (right "angle STU")
  (wrong "angle TSU" "The vertex goes in the middle. T is the vertex: angle STU.")
  (wrong "angle SUT" "The vertex goes in the middle. T is the vertex: angle STU.")
  (hint "Which letter is the vertex?"))
```

---

## Open wider

Move the slider. The rays turn apart. The angle grows as the rays open wider, not as they get longer.

```figure
(define a (slider 'a 10 170 50 "Open" 10))
(m4p4-angle 160 180 120 0 a #f)
```

```check
(choice
  (ask "Two angles have rays of different lengths. Does a longer ray make a bigger angle?")
  (right "No: the size is how wide the rays open.")
  (wrong "Yes: longer rays make a bigger angle." "Rays go on without end, so their drawn length does not matter. Only how far apart they turn matters.")
  (hint "Rays never end."))
```

---

## A worked example

```example
(example
  (problem "Draw angle XYZ.")
  (step "Y is in the middle, so Y is the vertex. Draw a dot for Y.")
  (step "Draw a ray from Y through a point X.")
  (step (choice (ask "Then?")
          (right "Draw a ray from Y through a point Z.")
          (wrong "Draw a ray from X through Z." "Both rays start at the vertex, Y.")))
  (answer "Angle XYZ: 2 rays from Y, through X and Z."))
```

---

## Practice

```check
(number
  (ask "How many rays make an angle?")
  (answer 2) (from "2")
  (wrong-if 1 "1 ray is only one side. An angle has 2 rays from the vertex.")
  (hint "An angle has 2 sides."))
```

```check
(choice
  (ask "A corner of a square is a right angle. What is the vertex?")
  (right "the corner point")
  (wrong "the middle of the square" "The vertex is where the 2 sides meet: the corner.")
  (wrong "a side of the square" "A side is like a ray of the angle. The vertex is where 2 sides meet.")
  (hint "Where do the sides meet?"))
```

An angle is 2 rays from one endpoint, its vertex.

# Lecture

## Half a line

Last time you met lines and line segments. Today you meet something in
between.

Start at a point, and go straight in one direction. Never stop.

That is a ray. It has 1 endpoint, and it goes on without end the other
way.

A flashlight beam is a bit like a ray. It starts at the flashlight and
goes on and on.

```figure
(still
  (arrow 160 50 280 50 'ink 2) (arrow 160 50 40 50 'ink 2)
  (text 160 72 "line: no endpoints" 'centre 'small)
  (line 80 100 240 100 'ink 2) (dot 80 100) (dot 240 100)
  (text 160 122 "segment: 2 endpoints" 'centre 'small))
(define g (* 220 (clamp (/ (modulo (seconds) 5) 3) 0 1)))
(if (>= (said) 1)
  (begin
    (dot 60 165)
    (if (>= (said) 2) (arrow 60 165 280 165 'warm 2) (line 60 165 (+ 60 g) 165 'warm 2))))
(if (>= (said) 2) (text 160 190 "ray: 1 endpoint" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 213 "like a flashlight beam" 'centre 'small))
```

---

## Naming a ray

You name a ray with 2 points on it. The endpoint always comes first.

This ray starts at A and goes through B. So it is ray A B.

Ray B A is a different ray. It starts at B and goes the other way.

```figure
(still
  (dot 50 110) (arrow 50 110 290 60 'ink 2)
  (label 50 132 "A" 'body 'bold)
  (dot 170 85) (label 170 75 "B" 'body 'bold))
(if (>= (said) 1) (text 250 100 "ray AB" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (dot 230 185) (label 230 172 "B" 'body 'bold)
    (dot 110 185) (label 110 172 "A" 'body 'bold)
    (arrow 230 185 30 185 'cool 2)
    (text 160 212 "ray BA: it starts at B" 'centre 'small 'bold)))
```

---

## Two rays make an angle

Now draw 2 rays from the same endpoint.

The shape they make is called an angle.

The shared endpoint is the vertex of the angle. The 2 rays are its
sides.

```figure
(still (m4p4-ray 80 170 170 0))
(if (>= (said) 0) (m4p4-ray 80 170 170 50))
(dot 80 170)
(if (>= (said) 1) (arc 80 170 22 0 50 'ink 1))
(if (>= (said) 1) (text 230 80 "an angle" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 80 198 "vertex" 'centre 'small 'bold)
    (text 200 190 "side" 'centre 'small)
    (text 112 100 "side" 'right 'small)))
```

---

## Naming an angle

To name an angle, use 3 letters. A point on one side, then the vertex,
then a point on the other side.

Here, the vertex is B. So this is angle A B C.

Angle C B A is the same angle. The vertex just has to be in the middle.

When only one angle is at a vertex, you can call it angle B for short.

```figure
(still
  (m4p4-angle 80 170 170 0 50 #f)
  (label 70 190 "B" 'body 'bold)
  (dot 230 170) (label 230 190 "C" 'body 'bold)
  (dot 157 78) (label 143 76 "A" 'body 'bold))
(if (>= (said) 1) (text 240 60 "angle ABC" 'centre 'body 'bold))
(if (>= (said) 2) (text 240 85 "= angle CBA" 'centre 'body))
(if (>= (said) 3) (text 240 110 "= angle B" 'centre 'body))
```

---

## Wider, not longer

What makes an angle bigger? Watch the rays turn apart.

The angle grows as the rays open wider.

Longer rays do not change it. Rays go on without end anyway. Only the
opening counts.

```figure
(define a (+ 20 (* 70 (- 1 (cos (* 0.8 (seconds)))))))
(if (< (said) 2)
  (m4p4-angle 160 180 110 0 a #f)
  (begin
    (m4p4-angle 50 170 70 0 40 #f)
    (m4p4-angle 170 170 120 0 40 #f)
    (text 160 205 "the same angle" 'centre 'body 'bold)))
(if (= (said) 1) (text 160 215 "wider opening, bigger angle" 'centre 'small))
```

---

## Slips to watch for

Here is a slip. The vertex of this angle is T. Some people write angle
T S U, with the vertex first.

But the vertex must go in the middle. This is angle S T U.

Another slip is 2 rays that do not meet. With no shared endpoint, there
is no angle.

```figure
(still
  (m4p4-angle 60 150 110 0 60 #f)
  (label 50 170 "T" 'body 'bold)
  (dot 140 150) (label 140 170 "S" 'body 'bold)
  (dot 100 81) (label 86 80 "U" 'body 'bold))
(text 240 60 "angle TSU" 'centre 'body)
(line 195 56 285 56 'bad 2)
(if (>= (said) 1) (text 240 92 "angle STU" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (dot 200 205) (arrow 200 205 290 205 'ink 2)
    (dot 220 190) (arrow 220 190 280 140 'ink 2)
    (text 110 205 "no shared endpoint" 'centre 'small)))
```

---

## An example, slowly

Let's draw angle P Q R, slowly.

Q is in the middle, so Q is the vertex. Draw a dot for Q first.

Draw a ray from Q through a point P.

Then draw a ray from Q through a point R. Both rays start at Q.

Now you have angle P Q R. You could also call it angle R Q P, or angle
Q.

```figure
(if (>= (said) 1) (begin (dot 100 170) (label 88 190 "Q" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (m4p4-ray 100 170 140 70)
    (dot 134 76) (label 122 74 "P" 'body 'bold)))
(if (>= (said) 3)
  (begin
    (m4p4-ray 100 170 170 10)
    (dot 218 149) (label 218 170 "R" 'body 'bold)))
(if (>= (said) 4) (text 230 60 "angle PQR" 'centre 'body 'bold))
(if (= (said) 0) (text 160 110 "angle PQR" 'centre 'big 'bold))
```

---

## Angles around you

Angles are everywhere. Open a book a little, and its covers make an
angle.

The spine is the vertex. The covers are the sides.

The hands of a clock make an angle too. The vertex is the middle of the
clock, where the hands meet.

```figure
(still
  (line 40 180 140 180 'ink 4)
  (line 40 180 115 115 'ink 4)
  (clock-dial 230 110 60))
(if (>= (said) 1)
  (begin
    (dot 40 180 'warm)
    (text 40 205 "vertex" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (clock-hands 230 110 60 2 0)
    (circle 230 110 4 'warm)))
```

---

## In short

A ray has 1 endpoint, and goes on without end the other way. Name it
with its endpoint first.

An angle is 2 rays with the same endpoint.

That endpoint is the vertex. In the angle's name, the vertex goes in
the middle.

```figure
(still (dot 40 50) (arrow 40 50 160 50 'ink 2) (text 180 55 "ray" 'left 'small))
(if (>= (said) 1) (m4p4-angle 60 170 120 0 45 #f))
(if (>= (said) 1) (text 200 130 "angle" 'left 'small))
(if (>= (said) 2) (text 60 198 "vertex" 'centre 'small 'bold))
```
