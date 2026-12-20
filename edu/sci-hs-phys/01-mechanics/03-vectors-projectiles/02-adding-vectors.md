# Adding vectors

```lesson
(objective "Add vectors tip to tail, along a line and at right angles, and find the resultant.")
(standards "HSN-VM.B.4")
(minutes 25)
(keywords "resultant")
```

You can add two vectors by drawing them tip to tail, and find the size of the sum.

To add vectors, draw the first arrow. Then draw the second starting from the tip of the first: **tip to tail**. The sum, called the **resultant**, is the arrow from the tail of the first to the tip of the last.

A walker goes 4 m east, then 3 m in the direction you choose. Move the sliders.

```figure
(define a (slider 'a 1 6 4 "A (m)" 0.5))
(define b (slider 'b 1 6 3 "B (m)" 0.5))
(define d (slider 'd 0 180 90 "B's angle (°)" 15))
(grid 20 20 14 10 20 'grey)
(define bx (* b (cos (deg->rad d))))
(define by (* b (sin (deg->rad d))))
(define rx (+ a bx))
(define r (sqrt (+ (* rx rx) (* by by))))
(mc-vec 50 190 (* 20 a) 0 'ink "A")
(mc-vec (+ 50 (* 20 a)) 190 (* 20 b) d 'ink "B")
(if (> r 0.05) (arrow 50 190 (+ 50 (* 20 rx)) (- 190 (* 20 by)) 'cool 1.5))
(rect 26 24 150 16 'paper)
(text 30 36 (string-append "resultant R: " (fmt r 1) " m") 'small 'bold)
(caption "1 square = 1 m; dashed arrow: the resultant")
```

```check
(number
  (ask "Set A to 4 m, B to 3 m and B's angle to 0°, so both point east. What is the magnitude of the resultant?")
  (answer 7) (unit "m") (from "4 + 3")
  (wrong-if 1 "Both arrows point the same way, so they add: 4 m + 3 m.")
  (wrong-if 5 "5 m is the resultant when B points north, at 90°. Pointing the same way, the lengths simply add.")
  (hint "Put B's tail on A's tip, both pointing east."))
```

---

## Along a line

When the vectors lie along one line, use signs: + for one direction, - for the other, and add.

- 5 m east + 3 m east = 8 m east
- 5 m east + 3 m west = 5 + (-3) = 2 m east

```check
(number
  (ask "A boat moves 12 m/s east in still water, but the river carries it 4 m/s west. What is its velocity, in m/s, with east as +?")
  (answer 8) (unit "m/s") (from "12 + (-4)")
  (wrong-if 16 "The river pushes the other way, so its velocity is -4 m/s. 12 + (-4) = 8.")
  (hint "West is negative."))
```

---

## At right angles

When two vectors are at a right angle, they make the two short sides of a right triangle. The resultant is the long side, so the Pythagorean theorem gives its magnitude:

$$ R = sqrt(A^2 + B^2) $$

4 m east and 3 m north give $R = sqrt(16 + 9) = 5$ m, pointing between east and north.

```check
(number
  (ask "A drone flies 6 m east, then 8 m north. How far is it from where it started?")
  (answer 10) (unit "m") (from "sqrt(6^2 + 8^2)")
  (wrong-if 14 "Adding the lengths is right only when the vectors point the same way. At a right angle, use the Pythagorean theorem.")
  (wrong-if 2 "Subtracting is right only for opposite directions. These are at a right angle.")
  (hint "R = sqrt(6² + 8²).")
  (hint "sqrt(36 + 64)."))
```

---

## The sum is not the sum of the sizes

Usually the magnitude of a resultant is less than the two magnitudes added. It equals that sum only when the vectors point the same way. It is smallest, the difference of the two, when they point opposite ways.

```check
(choice
  (ask "Two displacements of 5 m and 2 m are added. Which magnitudes can the resultant have?")
  (right "Anything from 3 m to 7 m, depending on the angle")
  (wrong "Always 7 m"
    "7 m happens only when both point the same way. Try the sliders: at other angles the resultant is shorter.")
  (wrong "Always the square root of 29 m"
    "sqrt(5² + 2²) is the resultant only when the two are at a right angle.")
  (hint "Set A to 5 and B to 2, then turn B from 0° to 180°."))
```

---

## A worked example

```example
(example
  (problem "A hiker walks 1.2 km north, then 0.5 km west. What is her displacement from the start?")
  (step "The two legs are at a right angle.")
  (step "R = sqrt(1.2^2 + 0.5^2) = sqrt(1.44 + 0.25) = sqrt(1.69).")
  (step "R = 1.3 km.")
  (answer "1.3 km, pointing north and a little west"))
```

Now you finish one.

```check
(number
  (ask "A ball rolls 9 m south, then 12 m east. What is the magnitude of its displacement?")
  (answer 15) (unit "m") (from "sqrt(9^2 + 12^2)")
  (wrong-if 21 "The legs are at a right angle, so they do not simply add. Use the Pythagorean theorem.")
  (hint "sqrt(81 + 144)."))
```

---

## Practice

```check
(number
  (ask "A swimmer swims 2 m/s north across a river that flows 1.5 m/s east. What is her speed relative to the riverbank?")
  (answer 2.5) (within 0.001) (unit "m/s") (from "sqrt(2^2 + 1.5^2)")
  (wrong-if 3.5 "The two velocities are at a right angle, so you cannot just add them.")
  (wrong-if 0.5 "Subtracting is for opposite directions. North and east are at a right angle.")
  (hint "R = sqrt(2² + 1.5²)."))
```

```check
(number
  (ask "A car drives 30 km east, then 50 km west. What is its displacement, with east as +?")
  (answer -20) (unit "km") (from "30 + (-50)")
  (wrong-if 80 "80 km is the distance driven. Displacement adds the vectors with their signs.")
  (wrong-if 20 "The car ends up west of the start, so the displacement is negative.")
  (hint "West is negative: 30 + (-50)."))
```

```check
(choice
  (ask "Where does the resultant arrow start and end?")
  (right "From the tail of the first vector to the tip of the last")
  (wrong "From the tip of the first vector to the tail of the last"
    "Drawn tip to tail, the first tip and the last tail are the same point, where the arrows meet. The resultant goes from the very start to the very end.")
  (wrong "From the tip of the last vector back to the start"
    "That arrow points the wrong way: it would undo the trip. The resultant points from start to finish.")
  (hint "The resultant is the whole trip in one arrow."))
```

---

So vectors add tip to tail, and the resultant runs from the first tail to the last tip; at right angles, its magnitude comes from the Pythagorean theorem.

# Lecture

## One trip, two legs

You walk 4 meters east, then 3 meters north. Each leg of the trip is a
vector.

Where did you end up? Not 7 meters from the start. You took 7 meters
of steps, but you turned.

Draw one arrow straight from where you started to where you ended.
That arrow is the whole trip. It is called the resultant.

Measure it on the grid: 5 meters.

```figure
(define p (mc-mod (seconds) 9))
(define wx (+ 60 (* 20 (min 4 p))))
(define wy (- 190 (* 20 (clamp (- p 4) 0 3))))
(still
  (grid 20 20 14 10 20 'grey)
  (mc-vec 60 190 80 0 'ink "A")
  (mc-vec 140 190 60 90 'ink "B"))
(if (< (said) 2) (circle wx wy 5 'warm))
(if (>= (said) 1)
  (begin (rect 26 24 150 16 'paper) (text 30 36 "steps: 4 + 3 = 7 m" 'small)))
(if (>= (said) 2) (arrow 60 190 140 130 'cool 2.5))
(if (>= (said) 3)
  (begin (rect 26 24 150 16 'paper) (text 30 36 "resultant R = 5 m" 'small 'bold)))
```

---

## Tip to tail

This is the rule for adding vectors: tip to tail. Draw the first
arrow. Start the second one at the tip of the first.

The resultant runs from the tail of the first to the tip of the last.

Does the order matter? Go 3 meters north first, then 4 east. The path
is different, but the resultant is the same. The two paths are the
sides of a rectangle, and the resultant is its diagonal.

```figure
(still (grid 20 20 14 10 20 'grey))
(mc-vec 60 190 80 0 'ink "A")
(mc-vec 140 190 60 90 'ink "B")
(if (= (said) 0) (circle 140 190 4 'warm))
(if (>= (said) 1) (arrow 60 190 140 130 'cool 2.5))
(if (>= (said) 2)
  (begin
    (mc-vec 60 190 60 90 'grey "B")
    (mc-vec 60 130 80 0 'grey "A")
    (rect 166 70 128 16 'paper)
    (text 170 82 "A + B = B + A" 'small 'bold)))
```

---

## Along a line

When the vectors lie on one line, tip to tail is just a number line.
Use signs, and add.

You walk at 1.5 meters per second on an airport's moving walkway. The
walkway moves at 1 meter per second, the same way. Over the floor, you
go at 2.5 meters per second.

Now turn and walk against it. Plus 1 and minus 1.5 add to
minus 0.5. You still move the way you face, but only at half a meter
per second.

```figure
(still
  (line 100 60 100 200 'grey 1)
  (text 100 52 "0" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 100 100 140 100 'ink 2.5)
    (text 120 92 "+1" 'centre 'small)
    (arrow 140 100 200 100 'ink 2.5)
    (text 170 92 "+1.5" 'centre 'small)
    (arrow 100 118 200 118 'cool 2.5)
    (text 210 122 "+2.5 m/s" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 100 160 140 160 'ink 2.5)
    (text 120 152 "+1" 'centre 'small)
    (arrow 140 168 80 168 'ink 2.5)
    (text 60 172 "-1.5" 'centre 'small)
    (arrow 100 186 80 186 'cool 2.5)
    (text 110 200 "-0.5 m/s" 'small 'bold)))
```

---

## At a right angle

When the two legs are at a right angle, they make a right triangle.
The resultant is its long side.

So the Pythagorean theorem gives its length: $R = sqrt(A^2 + B^2)$.

```say
(say "So the Pythagorean theorem gives its length: R equals the square root of A squared plus B squared.")
```

Put a square on each side. The 4 meter leg has a square of 16. The 3
meter leg has a square of 9. Together they make 25, the square on the
resultant. And the square root of 25 is 5.

```figure
(still
  (text 300 40 "A = 4 m, B = 3 m" 'right 'small)
  (line 110 140 174 140 'ink 2.5)
  (line 174 140 174 92 'ink 2.5)
  (line 110 140 174 92 'cool 2.5))
(if (>= (said) 1) (math 250 190 "R = sqrt(A^2 + B^2)" 16))
(if (>= (said) 2)
  (begin
    (frame 110 140 64 64 'ink 1)
    (text 142 178 "16" 'centre 'body 'bold)
    (frame 174 92 48 48 'ink 1)
    (text 198 121 "9" 'centre 'body 'bold)
    (path '(110 140 174 92 126 28 62 76 110 140) 'ink 1)
    (text 118 89 "25" 'centre 'body 'bold)))
```

---

## Never more than the sum

Now keep the lengths, 4 and 3, and turn the second arrow round.

Pointing the same way, the resultant is 7: the most it can be.
Pointing the opposite way, it is 1: the least.

At every angle between, it is somewhere from 1 to 7. Only at a right
angle is it 5.

So never just add the sizes of two vectors, unless they point the same
way.

```figure
(define d (- 90 (* 90 (cos (/ (* 2 pi (seconds)) 10)))))
(define r (deg->rad d))
(define rx (+ 4 (* 3 (cos r))))
(define ry (* 3 (sin r)))
(define R (sqrt (+ (* rx rx) (* ry ry))))
(mc-vec 90 160 80 0 'ink "A")
(mc-vec 170 160 60 d 'ink "B")
(if (> R 0.2) (arrow 90 160 (+ 90 (* 20 rx)) (- 160 (* 20 ry)) 'cool 2.5))
(text 160 40 (string-append "angle " (fmt d 0) "°:  R = " (fmt R 1) " m") 'centre 'body 'bold)
(if (>= (said) 1) (text 160 196 "same way: 7 m    opposite: 1 m" 'centre 'small))
(if (>= (said) 2) (text 160 214 "right angle: 5 m" 'centre 'small))
```

---

## An example, slowly

A robot rolls 5 meters north, then 12 meters east. How far is it from
where it started?

The legs are at a right angle, so use the theorem. 5 squared is 25.
And 12 squared is 144.

Add them: 169. The square root of 169 is 13. The robot is 13 meters
from where it started.

Adding 5 and 12 gives 17. That is how far it rolled. The displacement
is shorter, as a straight line always is.

```figure
(still
  (mc-vec 60 200 60 90 'ink "5 m")
  (mc-vec 60 140 144 0 'ink "12 m"))
(text 24 36 "5 m north, then 12 m east" 'small)
(if (>= (said) 1) (text 24 56 "5^2 + 12^2 = 25 + 144" 'small))
(if (>= (said) 2)
  (begin
    (arrow 60 200 204 140 'cool 2.5)
    (text 24 76 "sqrt(169) = 13 m" 'small 'bold)))
(if (>= (said) 3) (text 300 210 "rolled 17 m; displaced 13 m" 'right 'small))
```

---

## Across a river

Velocities add the same way. A boat aims straight across a river at 3
meters per second. The current carries it downstream at 4.

Tip to tail, its velocity over the ground is 5 meters per second,
partly downstream. It lands well downstream of the point it aimed at.

Pilots do the same sum with the wind, on every flight.

```figure
(define p (min 5 (mc-mod (seconds) 7)))
(still
  (line 20 60 300 60 'ink 2)
  (line 20 190 300 190 'ink 2)
  (arrow 230 120 280 120 'grey 1.5)
  (text 255 112 "current" 'centre 'small)
  (circle 80 60 4 'ink)
  (text 80 48 "aimed here" 'centre 'small))
(rect (- (+ 80 (* 34.7 p)) 6) (- (- 190 (* 26 p)) 6) 12 12 'warm)
(if (>= (said) 1)
  (begin
    (arrow 80 190 80 151 'ink 2)
    (text 72 172 "3" 'right 'small)
    (arrow 80 151 132 151 'ink 2)
    (text 106 145 "4" 'centre 'small)
    (arrow 80 190 132 151 'cool 2.5)
    (text 140 182 "5 m/s" 'small 'bold)))
(if (>= (said) 2) (text 160 214 "a plane and the wind: the same sum" 'centre 'small))
```

---

## In short

To add vectors, draw them tip to tail. The resultant runs from the
first tail to the last tip.

Along a line, add with signs. At a right angle, use the Pythagorean
theorem.

The resultant's size is never more than the sizes added. Now you
practice.

```figure
(still (grid 20 20 14 10 20 'grey))
(mc-vec 60 190 80 0 'ink "A")
(mc-vec 140 190 60 90 'ink "B")
(arrow 60 190 140 130 'cool 2.5)
(if (>= (said) 1)
  (begin (rect 166 60 128 34 'paper)
    (text 170 72 "line: add signs" 'small)
    (text 170 88 "right angle: sqrt" 'small)))
(if (>= (said) 2)
  (begin (rect 166 110 128 16 'paper) (text 170 122 "R <= A + B" 'small 'bold)))
```
