# Degrees

```lesson
(objective "Explain an angle's measure as the part of a circle it turns through, with 1 degree as 1/360 of a full turn.")
(standards "4.MD.C.5a")
(minutes 20)
(keywords "degree (of an angle)")
```

You can measure an angle by how much of a circle it turns through.

Draw a circle with its center at the vertex. One ray turns away from the other. The angle is the part of the circle between the rays.

```figure
(define a (slider 'a 30 330 90 "Turn" 30))
(ring 160 120 80 'grey 1)
(wedge 160 120 80 0 a 'cool)
(m4p4-ray 160 120 100 0)
(m4p4-ray 160 120 100 a)
(dot 160 120)
(caption (string-append (fmt (/ a 30) 0) " of 12 equal parts of the circle"))
```

```check
(choice
  (ask "Which angle is bigger?")
  (right "one that turns through 1/4 of a circle" (true "1/4 > 1/8"))
  (wrong "one that turns through 1/8 of a circle" (false "1/8 > 1/4") "1/8 of a circle is less than 1/4. The bigger angle turns through more of the circle.")
  (hint "Which is more of a circle: 1/4 or 1/8?"))
```

---

## A degree

Cut a circle into 360 equal parts. An angle that turns through 1 of those parts is a **degree**. It is a very small angle.

We write 1 degree as 1°.

So a full turn, all the way around the circle, is 360 degrees.

```check
(number
  (ask "How many 1° angles make a full circle?")
  (answer 360) (from "360")
  (wrong-if 100 "A circle is cut into 360 equal parts, not 100.")
  (wrong-if 180 "180 is half of the circle. The full circle has 360.")
  (hint "1 degree is 1/360 of a full turn."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 4, 4.MD.C.5a")
```

---

## Parts of a circle

A quarter of a circle is $360 ÷ 4 = 90$ degrees. That is a right angle.

```check
(number
  (ask "An angle turns through 1/2 of a circle. How many degrees is it?")
  (answer 180) (unit "degrees") (from "360 / 2")
  (wrong-if 90 "90 degrees is a quarter of the circle. Half is 360 ÷ 2.")
  (wrong-if 720 "That doubles 360. Half of the circle is 360 ÷ 2.")
  (hint "Half of 360."))
```

---

## A worked example

```example
(example
  (problem "An angle turns through 1/12 of a circle. How many degrees is it?")
  (step "A full circle is 360 degrees.")
  (step "1/12 of it is 360 ÷ 12.")
  (step (number (ask "360 ÷ 12 = ?") (answer 30) (unit "degrees") (from "360 / 12")
          (wrong-if 3 "12 × 3 = 36, not 360. Try 12 × 30.")))
  (answer "The angle is 30 degrees."))
```

---

## Practice

```check
(number
  (ask "An angle turns through 1/10 of a circle. How many degrees is it?")
  (answer 36) (unit "degrees") (from "360 / 10")
  (wrong-if 3600 "That multiplies. 1/10 of 360 is 360 ÷ 10.")
  (hint "360 ÷ 10 = ?"))
```

```check
(choice
  (ask "An angle measures 1°. How much of a circle does it turn through?")
  (right "1/360 of a circle")
  (wrong "1/100 of a circle" "A circle has 360 degrees, not 100. 1° is 1/360.")
  (wrong "a whole circle" "A whole circle is 360°. 1° is a tiny part.")
  (hint "How many degrees in a circle?"))
```

An angle's measure is how much of a circle it turns through, counted in degrees; a full circle is 360°.

# Lecture

## An angle is a turn

An angle is made of two rays that start at the same point. That point
is the vertex.

Think of one ray turning away from the other, like a door that opens.

The more it turns, the bigger the angle.

```figure
(define a (if (>= (said) 1) (+ 75 (* 50 (sin (* 1.2 (seconds))))) 60))
(m4p4-ray 100 170 160 0)
(m4p4-ray 100 170 130 a)
(dot 100 170)
(arc 100 170 30 0 a 'ink 1)
(if (= (said) 0) (text 100 195 "vertex" 'centre 'small))
(if (>= (said) 2) (caption "more turn: a bigger angle"))
```

---

## Part of a circle

Now draw a circle around the vertex.

The angle is the part of the circle between the two rays.

Here the circle is cut into 12 equal parts. Watch the angle grow, one
part at a time.

```figure
(still
  (ring 160 115 80 'grey 1)
  (for-range 0 12
    (lambda (i)
      (let ((c (cos (deg->rad (* 30 i)))) (s (sin (deg->rad (* 30 i)))))
        (line (+ 160 (* 72 c)) (- 115 (* 72 s)) (+ 160 (* 80 c)) (- 115 (* 80 s)) 'ink 1)))))
(define k (if (>= (said) 2) (+ 1 (floor (modulo (/ (seconds) 1.2) 11))) 3))
(define a (* 30 k))
(if (>= (said) 1) (wedge 160 115 80 0 a 'cool))
(m4p4-ray 160 115 100 0)
(m4p4-ray 160 115 100 a)
(dot 160 115)
(if (>= (said) 2) (caption (string-append (fmt k 0) " of 12 equal parts of the circle")))
```

---

## Bigger and smaller

Here are two angles. The first turns through 1 eighth of a circle.

The second turns through 1 quarter of a circle.

1 quarter is more of a circle than 1 eighth. So the second angle is
bigger.

```figure
(still
  (ring 70 160 50 'grey 1)
  (ring 220 160 50 'grey 1))
(wedge 70 160 50 0 45 'cool)
(m4p4-angle 70 160 70 0 45 #f)
(text 80 225 "1/8 of a circle" 'centre 'small)
(if (>= (said) 1)
  (begin
    (wedge 220 160 50 0 90 'warm)
    (m4p4-angle 220 160 70 0 90 #f)
    (text 230 225 "1/4 of a circle" 'centre 'small)))
(if (>= (said) 2) (text 160 40 "1/4 is more: bigger angle" 'centre 'small 'bold))
```

---

## A degree

To measure angles, we need a small unit. Cut a circle into 360 equal
parts.

An angle that turns through 1 of those parts is 1 degree. It is a very
small angle.

Look closely at the warm slice. That is 1 degree.

```figure
(still
  (ring 160 120 90 'ink 1)
  (for-range 0 360
    (lambda (d)
      (let ((c (cos (deg->rad d))) (s (sin (deg->rad d))))
        (line (+ 160 (* 86 c)) (- 120 (* 86 s)) (+ 160 (* 90 c)) (- 120 (* 90 s)) 'ink 1)))))
(if (>= (said) 0) (text 160 228 "360 equal parts" 'centre 'small))
(if (>= (said) 1)
  (begin
    (m4p4-ray 160 120 100 0)
    (m4p4-ray 160 120 100 1)
    (dot 160 120)))
(if (>= (said) 2)
  (begin
    (wedge 160 120 90 0 1 'warm)
    (arrow 280 80 252 116 'warm 1.5)
    (text 280 70 "1 degree" 'centre 'small 'bold)))
```

---

## A full turn

Now turn a ray all the way around, and count the degrees.

When it comes back to where it started, it has turned 360 degrees.

So a full turn is 360 degrees. We write a small circle after the
number for degrees.

```figure
(define a (min 360 (floor (* 45 (modulo (seconds) 10)))))
(ring 160 115 80 'grey 1)
(if (> a 0) (wedge 160 115 80 0 a 'cool))
(m4p4-ray 160 115 100 0)
(m4p4-ray 160 115 100 a)
(dot 160 115)
(text 160 228 (string-append (fmt a 0) " degrees") 'centre 'body 'bold)
```

---

## A quarter and a half

A quarter of a circle is 360 divided by 4. That is 90 degrees.

A 90 degree angle is a right angle. It is the corner of a square.

Half a circle is 360 divided by 2. That is 180 degrees. The two rays
make a straight line.

```figure
(define a (if (>= (said) 2) 180 90))
(ring 160 140 70 'grey 1)
(wedge 160 140 70 0 a 'cool)
(m4p4-ray 160 140 90 0)
(m4p4-ray 160 140 90 a)
(dot 160 140)
(if (= a 90)
  (begin
    (text 160 30 "1/4 turn: 90 degrees" 'centre 'small 'bold)
    (if (>= (said) 1) (m4p4-right 160 140 0))))
(if (= a 180) (text 160 30 "1/2 turn: 180 degrees" 'centre 'small 'bold))
```

---

## A mistake to watch for

Here are two angles. One has long rays, and one has short rays. Which
is bigger?

Many people say the one with long rays. But they are the same angle!

An angle is how far the ray turns, not how long the rays are. Both of
these turn 60 degrees.

```figure
(still
  (m4p4-angle 30 170 120 0 60 #f)
  (m4p4-angle 200 170 50 0 60 #f))
(if (>= (said) 1) (text 160 40 "the same angle!" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 90 205 "60 degrees" 'centre 'small)
    (text 230 205 "60 degrees" 'centre 'small)))
```

---

## An example, slowly

A clock face is cut into 12 equal parts, one for each hour.

So each part is 1 twelfth of a full turn.

A full turn is 360 degrees. 360 divided by 12 is 30.

So each hour, the hour hand turns 30 degrees.

```figure
(still (clock-dial 160 120 95))
(define h (if (>= (said) 3) (floor (modulo (seconds) 12)) 1))
(if (>= (said) 1) (wedge 160 120 40 (- 90 (* 30 h)) 90 'cool))
(clock-hands 160 120 95 h 0)
(if (>= (said) 2) (text 300 20 "360 / 12 = 30" 'right 'small 'bold))
```

---

## Spins

You hear about degrees in sports. Snowboarders name their spins in
degrees. One full spin in the air is called a 360.

Half a spin, to land facing the other way, is called a 180.

```figure
(define t (modulo (seconds) 4))
(define a (if (>= (said) 1) (* 180 (clamp (/ t 2) 0 1)) (* 360 (clamp (/ t 3) 0 1))))
(define c (cos (deg->rad a)))
(define s (sin (deg->rad a)))
(ring 160 120 70 'grey 1)
(line (- 160 (* 50 c)) (+ 120 (* 50 s)) (+ 160 (* 50 c)) (- 120 (* 50 s)) 'ink 6)
(dot (+ 160 (* 50 c)) (- 120 (* 50 s)) 'warm)
(text 160 222 (if (>= (said) 1) "a 180: half a turn" "a 360: a full turn") 'centre 'body 'bold)
```

---

## In short

An angle is a turn. It is the part of a circle between two rays.

We measure it in degrees. 1 degree is 1 of 360 equal parts of a
circle.

A full turn is 360 degrees, a half turn is 180, and a quarter turn
is 90.

```figure
(still (ring 160 110 70 'grey 1))
(wedge 160 110 70 0 (if (>= (said) 2) 90 60) 'cool)
(m4p4-ray 160 110 85 0)
(m4p4-ray 160 110 85 (if (>= (said) 2) 90 60))
(dot 160 110)
(if (>= (said) 1) (text 160 210 "1 degree = 1/360 of a turn" 'centre 'small))
(if (>= (said) 2) (text 160 230 "full 360, half 180, quarter 90" 'centre 'small 'bold))
```
