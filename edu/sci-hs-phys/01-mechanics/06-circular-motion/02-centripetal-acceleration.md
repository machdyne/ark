# Centripetal acceleration

```lesson
(objective "Explain why the velocity changes in a circle, and compute the acceleration toward the center, a = v^2/r.")
(standards "HS-PS2-1" "HSA-CED.A.4")
(minutes 25)
(keywords "centripetal acceleration")
```

You can explain why an object going around a circle at a steady speed is still accelerating, and find how much.

In uniform circular motion the speed stays the same, but the direction of motion keeps turning. Velocity is a vector, so a change of direction is a change of velocity, and any change of velocity is an acceleration.

The velocity always points along the circle, at right angles to the radius.

```check
(choice
  (ask "A car drives around a circular track at a steady 20 m/s. Is it accelerating?")
  (right "Yes: its direction, and so its velocity, keeps changing")
  (wrong "No: its speed is steady"
    "Acceleration is any change in velocity, and velocity includes direction. Turning is accelerating.")
  (hint "Is the velocity, with its direction, the same from moment to moment?"))
```

---

## Which way is the acceleration?

Take the velocity at two nearby points on the circle and put them tail to tail. The change between them, $Delta v$, points toward the center of the circle. So the acceleration points toward the center.

```figure
(define d (slider 'd 10 60 40 "Angle apart (°)" 10))
(ring 110 120 70 'ink 1)
(circle 110 120 3 'ink)
(mc-vec 110 50 50 180 'ink "v1")
(define a (deg->rad (+ 90 d)))
(define px (+ 110 (* 70 (cos a))))
(define py (- 120 (* 70 (sin a))))
(mc-vec px py 50 (+ 180 d) 'ink "v2")
(mc-vec 270 60 50 180 'ink)
(mc-vec 270 60 50 (+ 180 d) 'ink)
(arrow 220 60 (- 270 (* 50 (cos (deg->rad d)))) (+ 60 (* 50 (sin (deg->rad d)))) 'cool 1.5)
(text 200 36 "tails together" 'small)
(text 196 150 "the change points" 'small)
(text 196 166 "toward the center" 'small)
(caption "Dashed: the change in velocity")
```

That inward acceleration is called **centripetal acceleration**, from Latin words for "seeking the center".

```check
(choice
  (ask "An object moves counter-clockwise around a circle at a steady speed. At the top of the circle, which way is its acceleration?")
  (right "Straight down, toward the center")
  (wrong "To the left, along its motion"
    "Along the motion is the velocity's direction. At a steady speed there is no acceleration along the path, only toward the center.")
  (wrong "Straight up, away from the center"
    "The change in velocity points inward, so the acceleration points toward the center, not away from it.")
  (hint "Centripetal means toward the center."))
```

---

## How large?

The centripetal acceleration of an object moving at speed $v$ on a circle of radius $r$ is

$$ a_c = v^2 / r $$

Faster means much more acceleration, because of the square; a tighter circle means more too. Watch the arrows: $v$ along the circle, $a$ toward the center.

```figure
(define T (slider 'T 2 6 4 "Period T (s)" 0.5))
(define v (/ (* 2 pi 2) T))
(define ac (/ (* v v) 2))
(still
  (ring 110 120 80 'ink 1)
  (circle 110 120 3 'ink)
  (text 210 40 (string-append "v = " (fmt v 2) " m/s") 'small)
  (text 210 62 (string-append "a = " (fmt ac 2) " m/s²") 'small 'bold)
  (caption "Real time; radius 2 m; arrows to scale"))
(mc-round 110 120 80 (* 360 (/ (mc-mod (seconds) T) T)) (* 12 v) (* 4 ac) 'warm)
```

```check
(number
  (ask "A runner goes around a curve of radius 25 m at 5 m/s. What is her centripetal acceleration?")
  (answer 1) (unit "m/s²") (from "5^2 / 25")
  (wrong-if 0.2 "That is v / r. The speed is squared: a_c = v^2 / r.")
  (wrong-if 125 "That multiplies by r. a_c = v^2 / r.")
  (hint "a_c = v^2 / r."))
```

---

## A worked example

```example
(example
  (problem "A car takes a curve of radius 50 m at 20 m/s (about 45 mph). Find its centripetal acceleration.")
  (step "a_c = v^2 / r = 20^2 / 50.")
  (step "= 400 / 50 = 8 m/s².")
  (step "Compare with g: 8 / 9.8 is about 0.8 g.")
  (answer "8 m/s² toward the center of the curve"))
```

Now you finish one.

```check
(number
  (ask "The same car takes the same curve at 10 m/s. What is its centripetal acceleration now?")
  (answer 2) (unit "m/s²") (from "10^2 / 50")
  (wrong-if 4 "Half the speed is not half the acceleration. The speed is squared: (1/2)² = 1/4 of 8 m/s².")
  (hint "a_c = 100 / 50."))
```

---

## Practice

```check
(choice
  (ask "An object's speed on the same circle doubles. What happens to its centripetal acceleration?")
  (right "It becomes 4 times as large")
  (wrong "It doubles"
    "a_c = v^2 / r: the speed is squared. Double the speed, 4 times the acceleration.")
  (wrong "It stays the same"
    "A faster object turns its velocity more quickly, so its acceleration grows.")
  (hint "v is squared."))
```

```check
(number
  (ask "A point on a spinning wheel has speed 6 m/s on a circle of radius 0.4 m. What is its centripetal acceleration?")
  (answer 90) (unit "m/s²") (from "6^2 / 0.4")
  (wrong-if 15 "That is v / r. Square the speed first: 36 / 0.4.")
  (hint "36 / 0.4."))
```

```check
(number
  (ask "A stone on a string of radius 1.5 m goes around once every 2 s. What is its centripetal acceleration? Round to the nearest tenth.")
  (answer 14.8) (within 0.06) (unit "m/s²") (from "(2 * pi * 1.5 / 2)^2 / 1.5")
  (wrong-if 4.7 "That is its speed, 2 pi r / T. Now use a_c = v^2 / r.")
  (hint "First v = 2 pi x 1.5 / 2 = 4.71 m/s.")
  (hint "a_c = 4.71² / 1.5."))
```

---

So in uniform circular motion the velocity keeps turning, which is an acceleration toward the center, the centripetal acceleration $a_c = v^2 / r$.

# Lecture

## A steady speed, still accelerating

A car drives round a circular track at a steady 20 meters per second.
Its speedometer needle never moves.

Is it accelerating? Yes. Acceleration is any change in velocity, and
the direction of this velocity keeps turning.

So accelerating does not only mean speeding up. Slowing down counts,
and so does turning.

```figure
(still
  (ring 110 120 70 'ink 1.5)
  (circle 110 120 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 6) 6)))
(mc-round 110 120 70 ang (if (>= (said) 1) 40 0) 0 'warm)
(text 300 50 "speed: 20 m/s" 'right 'small 'bold)
(if (>= (said) 1) (text 300 70 "direction: turning" 'right 'small))
(if (>= (said) 2)
  (begin
    (text 300 150 "speeding up," 'right 'small)
    (text 300 168 "slowing down," 'right 'small)
    (text 300 186 "or turning" 'right 'small 'bold)))
```

---

## Which way?

Which way is this acceleration? Take the velocity at two nearby
points, and put the two arrows tail to tail.

The arrow from the first tip to the second tip is the change in
velocity, delta v.

It points into the circle. Bring the two points closer together, and
it points straight at the center.

```figure
(define d (if (>= (said) 2) (+ 10 (* 15 (+ 1 (cos (/ (* 2 pi (seconds)) 6))))) 40))
(define r (deg->rad d))
(define a (deg->rad (+ 90 d)))
(define px (+ 130 (* 70 (cos a))))
(define py (- 120 (* 70 (sin a))))
(still
  (ring 130 120 70 'ink 1)
  (circle 130 120 3 'ink))
(mc-vec 130 50 50 180 'ink "v1")
(mc-vec px py 50 (+ 180 d) 'ink "v2")
(if (>= (said) 1)
  (begin
    (text 250 40 "tails together" 'centre 'small)
    (mc-vec 270 80 50 180 'ink)
    (mc-vec 270 80 50 (+ 180 d) 'ink)
    (arrow 220 80 (- 270 (* 50 (cos r))) (+ 80 (* 50 (sin r))) 'warm 2)
    (text 250 170 "delta v" 'centre 'small 'bold)))
(if (>= (said) 2) (text 250 200 "points inward" 'centre 'small))
```

---

## Seeking the center

So the acceleration points toward the center. It is called centripetal
acceleration, from Latin words for seeking the center.

All the way round, the velocity points along the circle, and the
acceleration points inward, at a right angle to it.

Because it is always sideways to the motion, it turns the object
without speeding it up or slowing it down.

```figure
(still
  (ring 120 120 70 'ink 1.5)
  (circle 120 120 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 6) 6)))
(mc-round 120 120 70 ang (if (>= (said) 1) 40 0) 30 'warm)
(text 300 50 "a: toward the center" 'right 'small 'bold)
(if (>= (said) 1) (text 300 70 "v: along the circle" 'right 'small))
(if (>= (said) 2) (text 300 200 "sideways: turns it" 'right 'small))
```

---

## How big?

How big is it? For an object at speed v on a circle of radius r:
$a_c = v^2 / r$.

```say
(say "How big is it? For an object at speed v on a circle of radius r: a c equals v squared over r.")
```

Check the units. Meters per second, squared, is meters squared per
second squared. Divide by meters, and you are left with meters per
second squared: an acceleration.

So more speed means more acceleration, and a tighter circle means more
too.

```figure
(math 160 60 "a_c = v^2 / r" 28)
(if (>= (said) 1)
  (begin
    (text 160 120 "(m/s)^2 / m = m^2/s^2 / m" 'centre 'small)
    (text 160 140 "= m/s^2" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 184 "faster: more" 'centre 'body)
    (text 160 206 "tighter circle: more" 'centre 'body)))
```

---

## Why the square?

Why is the speed squared? Double the speed, and two things happen.

The velocity arrow is twice as long. So turning it by the same angle
is twice the change.

And the object goes round twice as fast, so it turns that arrow twice
as quickly. Two times two: four times the acceleration.

```figure
(still
  (ring 80 110 50 'ink 1)
  (ring 240 110 50 'ink 1)
  (text 80 190 "speed v" 'centre 'small)
  (text 240 190 "speed 2v" 'centre 'small))
(define t (seconds))
(mc-round 80 110 50 (* 360 (/ (mc-mod t 4) 4)) (if (>= (said) 1) 20 0) (if (>= (said) 2) 8 0) 'warm)
(mc-round 240 110 50 (* 360 (/ (mc-mod t 2) 2)) (if (>= (said) 1) 40 0) (if (>= (said) 2) 32 0) 'warm)
(if (>= (said) 2)
  (begin
    (text 80 210 "a" 'centre 'small 'bold)
    (text 240 210 "4 a" 'centre 'small 'bold)))
```

---

## An example, slowly

A cyclist rounds a curve of radius 16 meters at 8 meters per second.
What is the cyclist's centripetal acceleration?

Square the speed first: 8 squared is 64.

Divide by the radius: 64 over 16 is 4 meters per second squared,
toward the center of the curve.

A common slip is v over r, which gives only 0.5. Square the speed.
Compared with g, 4 is about 0.4 g.

```figure
(define f (mc-mod (seconds) 4))
(define ang (+ 270 (* 22.5 f)))
(still (arc 170 60 110 270 360 'grey 1.5))
(mc-round 170 60 110 ang 0 30 'warm)
(text 24 36 "v = 8 m/s, r = 16 m" 'body)
(if (>= (said) 1) (text 24 64 "8^2 = 64" 'body))
(if (>= (said) 2) (text 24 92 "64 / 16 = 4 m/s^2" 'body 'bold))
(if (>= (said) 3) (text 24 120 "not 8 / 16 = 0.5" 'small))
```

---

## Slow down for curves

This is why roads post lower speeds on sharp curves. Take a curve of
radius 25 meters.

At 10 meters per second, a car needs 100 over 25: 4 meters per second
squared.

At 20 meters per second, it needs 400 over 25: 16. That is more than
g, far more than tires on a road can give. The car cannot turn that
tightly, and runs wide, off the outside of the curve.

```figure
(define f (/ (mc-mod (seconds) 4) 4))
(still
  (arc 60 200 110 0 90 'ink 2)
  (text 300 40 "r = 25 m" 'right 'small))
(if (>= (said) 1)
  (begin
    (circle (+ 60 (* 110 (sin (* f 1.5708)))) (- 200 (* 110 (cos (* f 1.5708)))) 5 'cool)
    (text 300 170 "10 m/s: 4 m/s^2" 'right 'small)))
(if (>= (said) 2)
  (begin
    (circle (+ 60 (* 200 f)) 90 5 'warm)
    (text 300 190 "20 m/s: 16 m/s^2" 'right 'small 'bold)
    (text 300 210 "more than g" 'right 'small)))
```

---

## You are accelerating now

Even you are accelerating right now. At the equator, the Earth's turn
carries you at about 465 meters per second, on a circle of radius
6,378 kilometers.

465 squared, over 6,378,000 meters, is about 0.034 meters per second
squared.

That is about 300 times smaller than g. Far too small to notice.

```figure
(still
  (circle 80 120 55 'sky)
  (ring 80 120 55 'ink 1.5)
  (circle 80 120 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 8) 8)))
(mc-round 80 120 55 ang 0 20 'warm)
(text 148 60 "v = about 465 m/s" 'small)
(text 148 80 "r = 6,378 km" 'small)
(if (>= (said) 1) (text 148 120 "a = 465^2 / 6,378,000" 'small))
(if (>= (said) 1) (text 148 140 "= 0.034 m/s^2" 'small 'bold))
(if (>= (said) 2) (text 148 180 "about g / 300" 'small))
```

```sources
(source "NASA, Earth Fact Sheet")
```

---

## In short

Going round a circle at a steady speed is still accelerating, because
the velocity turns.

The acceleration points toward the center: centripetal acceleration.
Its size is v squared over r.

Double the speed, and it grows four times. Now you practice.

```figure
(still
  (ring 80 120 50 'ink 1.5)
  (circle 80 120 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 5) 5)))
(mc-round 80 120 50 ang 30 20 'warm)
(text 160 50 "steady speed," 'small)
(text 160 68 "v keeps turning" 'small)
(if (>= (said) 1) (math 220 120 "a_c = v^2 / r" 22))
(if (>= (said) 2) (text 160 190 "2 v: 4 a" 'small 'bold))
```
