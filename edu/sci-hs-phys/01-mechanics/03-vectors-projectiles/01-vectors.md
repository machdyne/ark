# Vectors and scalars

```lesson
(objective "Tell vectors from scalars, and draw a vector as an arrow with a magnitude and a direction.")
(standards "HSN-VM.A.1")
(minutes 20)
(keywords "vector" "scalar" "magnitude (of a vector)")
```

You can tell which quantities need a direction, and draw them as arrows to scale.

Some quantities are just a size. A mass of 3 kg, a time of 20 s, a distance of 50 m and a speed of 8 m/s each need only a number and a unit. Such a quantity is a **scalar**.

Others need a direction too. A displacement of 50 m north is not the same as 50 m east. A quantity with a size and a direction is a **vector**. Displacement, velocity and acceleration are vectors.

```check
(choice
  (several)
  (ask "Which of these are vectors? Choose all that are.")
  (right "A velocity of 12 m/s west")
  (right "A displacement of 3 km up the river")
  (wrong "A time of 4 minutes"
    "Time has no direction: 4 minutes is just a size. It is a scalar.")
  (wrong "A speed of 60 mph"
    "Speed is only how fast, with no direction. It is a scalar; velocity is the vector.")
  (wrong "A mass of 70 kg"
    "Mass is how much matter there is, with no direction. It is a scalar.")
  (hint "Does the quantity point somewhere?"))
```

---

## Drawing a vector

A vector is drawn as an arrow. Its length, to a chosen scale, is the vector's **magnitude**: its size, never negative. Its direction is where the arrow points, often given as an angle counter-clockwise from east (the + x direction).

```figure
(define m (slider 'm 1 6 4 "Magnitude (m)" 0.5))
(define d (slider 'd 0 180 30 "Angle (°)" 15))
(grid 20 20 14 10 20 'grey)
(circle 160 180 3 'ink)
(mc-vec 160 180 (* 20 m) d 'ink)
(if (> d 0) (angle-mark 160 180 22 0 d))
(line 160 180 300 180 'ink 1)
(text 290 172 "E" 'small)
(rect 26 24 110 16 'paper)
(text 30 36 (string-append (fmt m 1) " m at " (fmt d 0) "°") 'small 'bold)
(caption "1 grid square = 1 m")
```

```check
(number
  (ask "Set the magnitude to 3 m and the angle to 90°. How many grid squares long is the arrow?")
  (answer 3) (from "3 / 1")
  (wrong-if 90 "90 is the angle, which sets the direction. The length gives the magnitude: 3 m at 1 square per meter.")
  (hint "Each grid square is 1 m."))
```

---

## Same magnitude, different vectors

Two vectors are equal only when they have the same magnitude and the same direction. An arrow can be moved anywhere on the page and still be the same vector, if its length and direction stay the same.

On a line, a + or - sign was enough for the direction. In a plane, you need an angle or a compass direction.

```check
(choice
  (ask "Car A drives at 20 m/s north. Car B drives at 20 m/s east. Which is true?")
  (right "They have the same speed but different velocities")
  (wrong "They have the same velocity"
    "Velocity is a vector, so its direction counts. North and east are different directions, so the velocities differ.")
  (wrong "They have different speeds"
    "Speed is the magnitude only: 20 m/s for both. Only the directions differ.")
  (hint "Which of speed and velocity includes the direction?"))
```

---

## Magnitude from an arrow

To read a vector from a drawing, measure the arrow's length and multiply by the scale.

```figure
(grid 20 20 14 10 20 'grey)
(mc-vec 60 180 160 0 'ink "A")
(mc-vec 60 140 100 90 'ink "B")
(caption "1 grid square = 5 m/s")
```

Arrow A is 8 squares long, so it stands for 8 x 5 = 40 m/s east.

```check
(number
  (ask "Arrow B is 5 squares long and points north. What velocity does it stand for, in m/s? Give the magnitude.")
  (answer 25) (unit "m/s") (from "5 * 5")
  (wrong-if 5 "5 is the number of squares. Each square stands for 5 m/s, so multiply.")
  (hint "Squares times the scale."))
```

---

## A worked example

```example
(example
  (problem "Draw a displacement of 300 m at 60°, with a scale of 1 square = 50 m.")
  (step "Length: 300 m / 50 m per square = 6 squares.")
  (step "Direction: start along east, turn 60° counter-clockwise.")
  (step "Draw an arrow 6 squares long in that direction, with its head at the far end.")
  (answer "An arrow 6 squares long, 60° above east"))
```

Now you finish one.

```check
(number
  (ask "With a scale of 1 cm = 20 km, how long an arrow shows a displacement of 140 km?")
  (answer 7) (unit "cm") (from "140 / 20")
  (wrong-if 2800 "That multiplies. Each centimeter stands for 20 km, so divide 140 by 20.")
  (hint "How many 20 km pieces make 140 km?"))
```

---

## Practice

```check
(choice
  (ask "A wind blows at 15 m/s from the west. Is that a scalar or a vector?")
  (right "A vector: it has a magnitude, 15 m/s, and a direction")
  (wrong "A scalar: it is a speed"
    "\"From the west\" gives a direction, so this is a velocity, a vector.")
  (hint "Is a direction given?"))
```

```check
(choice
  (ask "Can the magnitude of a velocity be negative?")
  (right "No: a magnitude is a size, never negative")
  (wrong "Yes, when the object moves in the - direction"
    "The minus sign gives the direction. The magnitude, the speed, is the size alone: -5 m/s has magnitude 5 m/s.")
  (hint "A magnitude is an arrow's length."))
```

```check
(number
  (ask "An arrow 4.5 squares long stands for an acceleration. The scale is 1 square = 2 m/s². What is the magnitude?")
  (answer 9) (unit "m/s²") (from "4.5 * 2")
  (wrong-if 2.25 "That divides. Each square stands for 2 m/s², so multiply the number of squares by 2.")
  (hint "Squares times the scale."))
```

---

So a scalar is a size alone, while a vector has a magnitude and a direction and is drawn as an arrow whose length, to scale, is its magnitude.

# Lecture

## Which way?

Step out of a door and walk fifty meters. Where are you now?

You could be anywhere on this circle. Fifty meters alone does not say.

Fifty meters north and fifty meters east are two different places. To
know where you are, you need the direction as well as the size.

```figure
(still
  (circle 160 130 4 'ink)
  (text 160 150 "door" 'centre 'small))
(define t (seconds))
(text 160 24 (if (>= (said) 2) "50 m north is not 50 m east" "walk 50 m: where are you?") 'centre 'body 'bold)
(if (= (said) 0) (mc-vec 160 130 (* 80 (clamp (/ t 3) 0 1)) 30 'ink))
(if (= (said) 1)
  (begin
    (ring 160 130 80 'grey 1)
    (circle (+ 160 (* 80 (cos (deg->rad (* 40 t))))) (- 130 (* 80 (sin (deg->rad (* 40 t))))) 5 'warm)))
(if (>= (said) 2)
  (begin
    (ring 160 130 80 'grey 1)
    (mc-vec 160 130 80 90 'ink "N")
    (mc-vec 160 130 80 0 'ink "E")))
```

---

## A size alone

Some quantities are a size and nothing more. A mass of three kilograms.
A time of twenty seconds.

A distance of fifty meters. A speed of eight meters per second.

Each needs only a number and a unit. Asking which way would make no
sense. A quantity like this is a scalar.

```figure
(text 60 50 "3 kg" 'big 'bold)
(text 170 50 "a mass" 'body)
(text 60 80 "20 s" 'big 'bold)
(text 170 80 "a time" 'body)
(if (>= (said) 1)
  (begin
    (text 60 110 "50 m" 'big 'bold)
    (text 170 110 "a distance" 'body)
    (text 60 140 "8 m/s" 'big 'bold)
    (text 170 140 "a speed" 'body)))
(if (>= (said) 2)
  (begin
    (text 160 190 "a number and a unit: a scalar" 'centre 'body 'bold)
    (text 160 214 "which way? the question has no answer" 'centre 'small)))
```

---

## A size and a direction

Other quantities need a direction too. A quantity with a size and a
direction is a vector.

Displacement is a vector. So are velocity and acceleration.

Here are two cars, each moving at twenty meters per second. One drives
north. The other drives east.

Their speeds are the same. Their velocities are not. Speed is the size
alone. Velocity is the size and the direction.

```figure
(define p (mc-mod (seconds) 4))
(if (< (said) 2)
  (begin
    (text 160 80 "vector = size + direction" 'centre 'body 'bold)
    (if (>= (said) 1) (text 160 110 "displacement, velocity, acceleration" 'centre 'small))))
(if (>= (said) 2)
  (begin
    (rect 62 (- 214 (* 36 p)) 16 24 'grey)
    (frame 62 (- 214 (* 36 p)) 16 24 'ink 1.5)
    (mc-vec 70 (- 214 (* 36 p)) 34 90 'ink "20 m/s N")
    (rect (+ 110 (* 36 p)) 192 24 16 'grey)
    (frame (+ 110 (* 36 p)) 192 24 16 'ink 1.5)
    (mc-vec (+ 134 (* 36 p)) 200 34 0 'ink)
    (text (+ 140 (* 36 p)) 228 "20 m/s E" 'small)))
(if (>= (said) 3) (text 200 40 "same speed, different velocity" 'centre 'small 'bold))
```

---

## Drawing a vector

A vector is drawn as an arrow. Its length, to a chosen scale, is the
vector's magnitude: its size.

Here one grid square is one meter. So an arrow four squares long stands
for four meters.

The direction is where the arrow points. We often give it as an angle,
turned counter-clockwise from east.

Watch the angle sweep from zero up to a hundred and eighty degrees. The
length stays four meters. Only the direction changes.

```figure
(still
  (grid 20 20 14 10 20 'grey)
  (line 160 180 300 180 'ink 1)
  (text 290 172 "E" 'small))
(define d (if (>= (said) 3) (- 90 (* 90 (cos (/ (* 2 pi (seconds)) 8)))) 30))
(circle 160 180 3 'ink)
(mc-vec 160 180 80 d 'ink)
(if (and (>= (said) 2) (> d 1)) (angle-mark 160 180 22 0 d))
(rect 26 24 120 16 'paper)
(text 30 36 (if (>= (said) 2) (string-append "4 m at " (fmt d 0) "°") "4 m") 'small 'bold)
(if (>= (said) 1) (caption "1 grid square = 1 m"))
```

---

## When two vectors are equal

Two vectors are equal only when they have the same magnitude and the
same direction.

So you can slide an arrow anywhere on the page. As long as its length
and its direction stay the same, it is the same vector.

Turn it, though, and it becomes a different vector, even with the same
length.

On a line, a plus or a minus sign was enough for the direction. On a
flat page, you need an angle, or a compass direction.

```figure
(still (grid 20 20 14 10 20 'grey))
(define s (if (>= (said) 1) (* 0.5 (- 1 (cos (/ (* 2 pi (seconds)) 6)))) 0))
(mc-vec (+ 50 (* 120 s)) (- 190 (* 40 s)) 60 45 'ink "A")
(mc-vec 200 80 60 45 'ink "A")
(if (>= (said) 2)
  (begin
    (mc-vec 280 200 60 135 'ink "B")
    (rect 26 24 200 16 'paper)
    (text 30 36 "B: same length, a new vector" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (rect 26 206 200 16 'paper)
    (text 30 218 "line: + or -   page: an angle" 'small)))
```

---

## One, slowly

Let's draw one slowly. A displacement of three hundred meters, at sixty
degrees. One square stands for fifty meters.

First, the length. Three hundred divided by fifty is six. The arrow is
six squares long.

Next, the direction. Start pointing east, then turn sixty degrees
counter-clockwise.

Draw the arrow six squares long that way, with its head at the far end.
The head matters. Without it, you cannot tell which way the vector
points.

Reading an arrow works the other way round. Count its length in
squares, and multiply by the scale.

```figure
(still (grid 20 20 14 10 20 'grey))
(define t (seconds))
(define g (clamp (/ (mc-mod t 4) 2) 0 1))
(rect 150 24 146 70 'paper)
(text 156 38 "300 m at 60°" 'small 'bold)
(text 156 54 "1 square = 50 m" 'small)
(circle 60 200 3 'ink)
(if (>= (said) 1) (text 156 70 "300 / 50 = 6 squares" 'small))
(if (>= (said) 2) (line 60 200 180 200 'ink 1))
(if (= (said) 2)
  (begin
    (mc-vec 60 200 120 (* 60 g) 'grey)
    (if (> g 0.05) (angle-mark 60 200 26 0 (* 60 g)))))
(if (>= (said) 3)
  (begin
    (angle-mark 60 200 26 0 60 "60°")
    (mc-vec 60 200 (* 120 (if (= (said) 3) g 1)) 60 'ink)))
(if (>= (said) 4) (text 156 88 "read: squares x scale" 'small 'bold))
```

---

## A magnitude is never negative

Now a common mistake. On a line, a velocity of minus five meters per
second means five meters per second to the left.

Its magnitude is five meters per second, not minus five. The minus sign
was the direction.

A magnitude is the length of an arrow, and no length is negative.

```figure
(still
  (line 20 150 300 150 'ink 1)
  (text 300 170 "+" 'right 'body 'bold)
  (text 20 170 "-" 'body 'bold))
(define bx (- 290 (* 40 (mc-mod (seconds) 5))))
(circle bx 140 8 'cool)
(ring bx 140 8 'ink 1)
(mc-vec (- bx 10) 140 50 180 'ink)
(text 160 50 "v = -5 m/s" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 80 "magnitude: 5 m/s" 'centre 'body)
    (text 160 100 "direction: to the left, -" 'centre 'body)))
(if (>= (said) 2) (text 160 210 "a length is never negative" 'centre 'body 'bold))
```

---

## Arrows in the world

You meet vectors wherever the direction matters. A weather map can draw
the wind as arrows: longer for a stronger wind, pointing where the air
is going.

A pilot needs the plane's velocity and the wind's velocity, each with
its direction. A speed alone would not get her where she is going.

Next, you will add vectors like these. For now, see each one as an
arrow: how long, and which way.

```figure
(define t (seconds))
(for-range 0 4
  (lambda (i)
    (for-range 0 2
      (lambda (j)
        (mc-vec (+ 40 (* 70 i)) (+ 40 (* 50 j))
                (+ 26 (* 8 (sin (+ t i j))))
                (+ 20 (* 15 (sin (* 0.5 (+ t i))))) 'ink)))))
(if (>= (said) 1)
  (begin
    (rect 130 176 40 12 'grey)
    (frame 130 176 40 12 'ink 1.5)
    (mc-vec 150 182 70 0 'ink "plane")
    (mc-vec 150 182 40 270 'ink "wind")))
```

---

## In short

A scalar is a size alone, a number and a unit.

A vector has a magnitude and a direction. It is drawn as an arrow whose
length, to scale, is its magnitude.

Now practice telling them apart, and drawing them to scale.

```figure
(text 160 50 "scalar: 50 m" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 90 "vector: 50 m at 30°" 'centre 'big 'bold)
    (circle 120 190 3 'ink)
    (mc-vec 120 190 100 30 'ink)
    (angle-mark 120 190 26 0 30)
    (line 120 190 240 190 'ink 1)))
```
