# Turns and degrees

```lesson
(objective "Explain that an angle that turns through n one-degree angles measures n degrees, and know a quarter turn is 90°, a half turn (a straight angle) 180° and a full turn 360°.")
(standards "4.MD.C.5a" "4.MD.C.5b")
(minutes 20)
(keywords "straight angle")
```

You can count the 1° angles an angle turns through to find its measure.

An angle that turns through 50 one-degree angles measures 50 degrees.

```figure
(define a (slider 'a 10 180 50 "Degrees" 10))
(arc 160 160 100 0 180 'grey 1)
(wedge 160 160 100 0 a 'cool)
(m4p4-ray 160 160 120 0)
(m4p4-ray 160 160 120 a)
(dot 160 160)
(text 160 210 (string-append (fmt a 0) " one-degree angles") 'centre 'body 'bold)
```

```check
(number
  (ask "An angle turns through 75 one-degree angles. What is its measure?")
  (answer 75) (unit "degrees") (from "75")
  (wrong-if 1 "Each part is 1 degree. 75 of them make 75 degrees.")
  (hint "Count the one-degree angles."))
```

---

## A quarter turn

A quarter turn is 1/4 of a circle: $360 ÷ 4 = 90$ degrees. A right angle is 90°.

```check
(number
  (ask "How many degrees is 2 quarter turns?")
  (answer 180) (unit "degrees") (from "2 * 90")
  (wrong-if 90 "That is 1 quarter turn. Two of them are 90 + 90.")
  (hint "90 + 90 = ?"))
```

---

## A straight angle

A half turn is 180°. Its 2 rays point in opposite directions and make a straight line. An angle of 180° is a **straight angle**.

```figure
(m4p4-ray 160 140 130 0)
(m4p4-ray 160 140 130 180)
(dot 160 140)
(arc 160 140 22 0 180 'ink 1)
(label 160 108 "180°" 'body 'bold)
(caption "A straight angle: a half turn")
```

```check
(choice
  (ask "What kind of angle are 2 rays from one vertex that make a straight line?")
  (right "a straight angle, 180°")
  (wrong "a right angle, 90°" "A right angle is a square corner. A straight line is 2 right angles: 180°.")
  (wrong "no angle, 0°" "The rays point opposite ways: that is a half turn, 180°.")
  (hint "It is a half turn."))
```

---

## A full turn

A full turn goes all the way around: 360°. It is 4 quarter turns: $4 * 90 = 360$.

```check
(number
  (ask "A skater spins all the way around once. How many degrees does she turn?")
  (answer 360) (unit "degrees") (from "4 * 90")
  (wrong-if 180 "180° is half a turn. All the way around is 360°.")
  (hint "4 quarter turns."))
```

---

## A worked example

```example
(example
  (problem "A clock's minute hand goes from 12 to 3. How many degrees does it turn?")
  (step "From 12 to 3 is a quarter of the way around.")
  (step "A quarter turn is 360 ÷ 4.")
  (step (number (ask "360 ÷ 4 = ?") (answer 90) (unit "degrees") (from "360 / 4")
          (wrong-if 3 "3 is the number on the clock. The turn is a quarter of 360.")))
  (answer "It turns 90°."))
```

---

## Practice

```check
(number
  (ask "How many degrees are in 3 quarter turns?")
  (answer 270) (unit "degrees") (from "3 * 90")
  (wrong-if 93 "That adds 3 + 90. 3 quarter turns are 3 × 90.")
  (hint "3 × 90 = ?"))
```

```check
(choice
  (ask "An angle measures 120°. What kind is it?")
  (right "obtuse" (true "90 < 120 < 180"))
  (wrong "acute" (false "120 < 90") "Acute angles are less than 90°. 120° is more.")
  (wrong "straight" (false "120 = 180") "A straight angle is 180°. 120° is less.")
  (hint "Compare with 90° and 180°."))
```

A quarter turn is 90°, a half turn (a straight angle) is 180°, and a full turn is 360°.

# Lecture

## Counting tiny angles

A one-degree angle is tiny. But you can put many of them side by side.

Watch them add up, one after another, all the way to 50.

50 one-degree angles side by side make an angle of 50 degrees.

That is what a measure is: a count of one-degree angles.

```figure
(define n (if (>= (said) 2) 50 (if (>= (said) 1) (min 50 (floor (* 10 (modulo (seconds) 7)))) 1)))
(still (arc 160 170 100 0 180 'grey 1))
(wedge 160 170 100 0 n 'cool)
(m4p4-ray 160 170 120 0)
(m4p4-ray 160 170 120 n)
(dot 160 170)
(text 160 210 (string-append (fmt n 0) (if (= n 1) " one-degree angle" " one-degree angles")) 'centre 'body 'bold)
(if (>= (said) 3) (text 160 40 "the measure: 50 degrees" 'centre 'body))
```

---

## A quarter turn

Turn a ray a quarter of the way around. That is 360 divided by 4: 90
degrees.

That is a right angle, a square corner. A small square at the vertex
shows it.

So a right angle is 90 one-degree angles in a row.

```figure
(still (ring 160 120 80 'grey 1))
(wedge 160 120 80 0 90 'cool)
(m4p4-ray 160 120 100 0)
(m4p4-ray 160 120 100 90)
(dot 160 120)
(text 250 50 "90 degrees" 'centre 'body 'bold)
(if (>= (said) 1) (m4p4-right 160 120 0))
(if (>= (said) 1) (text 160 220 "a right angle" 'centre 'body))
```

---

## Two quarter turns

Now turn one more quarter. 90 and 90 make 180 degrees.

Look at the rays. They point in opposite directions, and make a
straight line.

An angle of 180 degrees is called a straight angle. It is a half turn.

A straight angle still has a vertex. It is 2 rays from one point, not
just a line.

```figure
(still
  (wedge 160 140 70 0 90 'cool)
  (wedge 160 140 70 90 180 'warm))
(m4p4-ray 160 140 130 0)
(m4p4-ray 160 140 130 180)
(m4p4-ray 160 140 90 90)
(text 160 40 "90 + 90 = 180 degrees" 'centre 'body 'bold)
(if (>= (said) 2) (text 160 180 "a straight angle" 'centre 'body 'bold))
(dot 160 140 (if (>= (said) 3) 'warm 'ink))
(if (>= (said) 3) (text 160 205 "its vertex" 'centre 'small))
```

---

## All the way around

Turn one more quarter. 3 quarter turns are 3 times 90. That is 270
degrees.

One more quarter brings the ray all the way around. 4 times 90 is 360
degrees.

So a full turn is 4 right angles.

```figure
(define k (if (>= (said) 1) 4 3))
(still (ring 160 105 70 'grey 1))
(for-range 0 k
  (lambda (i) (wedge 160 105 70 (* 90 i) (* 90 (+ i 1)) (if (even? i) 'cool 'warm))))
(m4p4-ray 160 105 85 0)
(if (= k 3) (m4p4-ray 160 105 85 270))
(dot 160 105)
(text 160 215 (if (= k 3) "3 x 90 = 270 degrees" "4 x 90 = 360 degrees") 'centre 'body 'bold)
(if (>= (said) 2) (text 270 40 "4 right" 'centre 'small))
(if (>= (said) 2) (text 270 56 "angles" 'centre 'small))
```

---

## The turns side by side

Here are the turns side by side.

Each quarter turn adds 90 degrees.

And notice the halves. Half of 360 is 180, and half of 180 is 90.

```figure
(m4p4-table 70 30 180
  (list (list "turn" "degrees")
        (list "1/4" "90")
        (list "1/2" (if (>= (said) 1) "180" ""))
        (list "3/4" (if (>= (said) 1) "270" ""))
        (list "full" (if (>= (said) 1) "360" ""))))
(if (>= (said) 1) (text 256 92 "+90" 'small))
(if (>= (said) 2) (text 160 190 "half of 360 = 180" 'centre 'body))
(if (>= (said) 2) (text 160 212 "half of 180 = 90" 'centre 'body))
```

---

## Slips to watch for

Some people mix up a half turn and a quarter turn. A half turn is not
90 degrees. 90 is only a quarter.

Others think a straight angle is no angle at all. But the ray has turned
halfway around. That is 180 degrees.

```figure
(still
  (wedge 80 130 50 0 90 'cool)
  (m4p4-ray 80 130 70 0) (m4p4-ray 80 130 70 90) (dot 80 130)
  (wedge 230 130 40 0 180 'warm)
  (m4p4-ray 230 130 60 0) (m4p4-ray 230 130 60 180) (dot 230 130))
(text 90 170 "1/4 turn" 'centre 'small 'bold)
(text 90 186 "90 degrees" 'centre 'small 'bold)
(text 230 170 "1/2 turn" 'centre 'small 'bold)
(text 230 186 "180 degrees" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 230 212 "not 0: 180 degrees" 'centre 'small)))
```

---

## An example, slowly

A clock's minute hand starts at 12. It turns to 9. How many degrees does
it turn?

From 12 to 3 is a quarter turn. On to 6 is another quarter. On to 9 is a
third quarter.

So it turns 3 quarter turns. 3 times 90 is 270 degrees.

Check another way. Each step from one number to the next is 30
degrees. From 12 to 9 is 9 steps, and 9 times 30 is 270.

```figure
(still (clock-dial 160 105 80))
(define m (if (>= (said) 2) 45 (if (>= (said) 1) (min 45 (floor (* 8 (modulo (seconds) 8)))) 0)))
(if (> m 0) (wedge 160 105 36 (- 90 (* 6 m)) 90 'cool))
(clock-hands 160 105 80 12 m)
(if (>= (said) 2) (text 160 212 "3 x 90 = 270 degrees" 'centre 'body 'bold))
(if (>= (said) 3) (text 300 24 "9 x 30 = 270" 'right 'small))
```

---

## Turn yourself

You can feel these turns with your own body. Stand up and face the
front.

Turn to face your right side. That is a quarter turn: 90 degrees.

Keep turning until you face the back. Now you have turned 180 degrees,
a half turn.

Keep going until you face the front again. That is 360 degrees, a full
turn.

```figure
(define T (cond ((>= (said) 3) 360) ((>= (said) 2) 180) ((>= (said) 1) 90) (else 0)))
(still
  (text 160 26 "front" 'centre 'small)
  (ring 160 115 60 'grey 1))
(if (> T 0) (wedge 160 115 50 (- 90 T) 90 'cool))
(circle 160 115 14 'warm)
(m4p4-ray 160 115 75 (- 90 T))
(text 160 212 (string-append "turned " (fmt T 0) " degrees") 'centre 'body 'bold)
```

---

## In short

An angle that turns through n one-degree angles measures n degrees.

A quarter turn is 90 degrees: a right angle. A half turn is 180
degrees: a straight angle.

A full turn is 360 degrees, all the way around.

```figure
(still (text 160 40 "n one-degree angles = n degrees" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (m4p4-ray 70 140 50 0) (m4p4-ray 70 140 50 90) (dot 70 140) (m4p4-right 70 140 0)
    (text 85 180 "90 degrees" 'centre 'small)
    (m4p4-ray 200 140 50 0) (m4p4-ray 200 140 50 180) (dot 200 140)
    (text 200 180 "180 degrees" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "full turn: 360 degrees" 'centre 'body 'bold))
```
