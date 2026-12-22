# Centripetal force

```lesson
(objective "Find which real force pulls an object toward the center, and compute it with F = mv^2/r.")
(standards "HS-PS2-1")
(minutes 25)
(keywords "centripetal force")
```

You can find which force keeps an object on its circle, and how strong it must be.

An object in uniform circular motion has an acceleration $v^2/r$ toward the center. By Newton's second law, that needs a net force toward the center, of size

$$ F_c = m v^2 / r $$

This net force toward the center is called the **centripetal force**. It is not a new kind of force. It is the name for the job some real force, or several, is doing: a string's tension, friction, gravity or a normal force.

```check
(number
  (ask "A 0.2 kg ball goes around on a string at 3 m/s in a circle of radius 0.5 m, on a smooth level table. What tension does the string need?")
  (answer 3.6) (within 0.001) (unit "N") (from "0.2 * 3^2 / 0.5")
  (wrong-if 1.2 "That uses v, not v squared. F_c = m v^2 / r.")
  (wrong-if 18 "That leaves out the mass. F_c = m v^2 / r = 0.2 x 9 / 0.5.")
  (hint "F_c = m v^2 / r."))
```

---

## Which force does the job?

| Situation | The real force toward the center |
|---|---|
| a ball whirled on a string | the string's tension |
| a car on a flat curve | static friction from the road on the tires |
| the Moon going around Earth | Earth's gravity |
| a rider on the wall of a spinning drum ride | the normal force from the wall |

On a free-body diagram, draw only these real forces. Never add an extra "centripetal force" arrow, and never an outward one.

```check
(choice
  (ask "A car rounds a flat curve at a steady speed. Which force pulls it toward the center?")
  (right "Friction from the road on the tires")
  (wrong "The car's engine"
    "The engine's push from the road is along the car's path. The sideways push toward the center comes from friction between the tires and the road.")
  (wrong "A separate centripetal force, added to the others"
    "Centripetal force is not an extra force. It is the name for the net force toward the center, which here is friction.")
  (hint "What would fail on an icy road?"))
```

---

## No force outward

Riding in a car that turns left, you feel pushed to the right, against the door. No force pushes you outward. By Newton's first law your body tends to keep going straight; the car turns under you, until the door pushes you inward, around the curve.

Tick "Cut string": the string is cut each time the ball reaches the right of the circle. With no force toward the center, it moves off in a straight line along the circle's tangent, not outward.

```figure
(define cut (toggle 'cut "Cut string"))
(still
  (ring 120 130 70 'grey 1)
  (circle 120 130 3 'ink)
  (caption "Seen from above; real time"))
(define t (mc-mod (seconds) 5))
(define ang (* 120 t))
(if (or (not cut) (< t 3))
    (let ((d (deg->rad ang)))
      (line 120 130 (+ 120 (* 70 (cos d))) (- 130 (* 70 (sin d))) 'ink 1)
      (mc-round 120 130 70 ang 0 0 'warm))
    (let ((y (- 130 (* 146.6 (- t 3)))))
      (if (> y 16) (begin (circle 190 y 6 'warm) (ring 190 y 6 'ink 1)))))
```

```check
(choice
  (ask "A ball whirled on a string is at the rightmost point of its circle, moving straight up the page, when the string breaks. Which way does it go?")
  (right "Straight up the page, along the direction it was moving")
  (wrong "Straight to the right, away from the center"
    "No outward force acts on it. With no net force, it keeps the velocity it had: up the page, along the tangent.")
  (wrong "It keeps curving around for a while"
    "Curving needs a force toward the center. Once the string breaks, nothing provides it.")
  (hint "Newton's first law: what does the ball keep?"))
```

---

## A worked example

```example
(example
  (problem "A 1,000 kg car rounds a flat curve of radius 40 m at 12 m/s. How much friction must the road supply?")
  (step "The friction is the centripetal force: F_c = m v^2 / r.")
  (step "F_c = 1,000 x 12^2 / 40 = 1,000 x 144 / 40.")
  (step "F_c = 3,600 N, toward the center of the curve.")
  (answer "3,600 N of friction, toward the center"))
```

Now you finish one.

```check
(number
  (ask "A 50 kg skater glides around a circle of radius 10 m at 4 m/s. What centripetal force does the ice give her?")
  (answer 80) (unit "N") (from "50 * 4^2 / 10")
  (wrong-if 20 "That uses v, not v squared.")
  (wrong-if 1.6 "That leaves out the mass: v^2 / r is the acceleration. Multiply by 50 kg.")
  (hint "F_c = 50 x 16 / 10."))
```

---

## Practice

```check
(choice
  (ask "Which force keeps the Moon moving around Earth?")
  (right "Earth's gravity pulling the Moon toward Earth")
  (wrong "The Moon's speed"
    "Speed is not a force. Without a pull toward Earth, the Moon would move off in a straight line.")
  (wrong "An outward force balanced by gravity"
    "If the forces balanced, the Moon would move in a straight line. The net force, gravity, points toward Earth.")
  (hint "Which real force points toward Earth?"))
```

```check
(number
  (ask "A 2 kg ball on a 1.2 m string goes around a horizontal circle with a string tension of 15 N, on a smooth table. How fast is it going? Round to the nearest hundredth.")
  (answer 3) (within 0.006) (unit "m/s") (from "sqrt(15 * 1.2 / 2)")
  (wrong-if 9 "That is v squared. Take the square root.")
  (hint "15 = 2 v^2 / 1.2.")
  (hint "v^2 = 9."))
```

```check
(choice
  (ask "The same ball is whirled twice as fast on the same string. What tension is needed?")
  (right "4 times as much")
  (wrong "Twice as much"
    "F_c = m v^2 / r. Double v gives 4 times v^2, and 4 times the force.")
  (wrong "The same, because the string is the same"
    "The string must pull harder to turn a faster ball onto the same circle.")
  (hint "Speed is squared."))
```

---

So the centripetal force, $F_c = m v^2 / r$, is the net force toward the center, supplied by real forces such as tension, friction or gravity, and nothing pushes an object outward.

# Lecture

## From acceleration to force

In the last lesson, you found that an object going round a circle
accelerates toward the center, by v squared over r.

By Newton's second law, an acceleration needs a net force in the same
direction. So something must pull the object toward the center.

That net force is m times the acceleration: $F_c = m v^2 / r$. It is
called the centripetal force.

```say
(say "That net force is m times the acceleration: F c equals m v squared over r. It is called the centripetal force.")
```

A half kilogram ball at 2 meters per second, on a circle of radius 1
meter, needs 0.5 times 4, over 1: 2 newtons, toward the center.

```figure
(still
  (ring 100 120 70 'ink 1.5)
  (circle 100 120 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 5) 5)))
(mc-round 100 120 70 ang 36 (if (>= (said) 1) 28 0) 'warm)
(if (>= (said) 1) (text 300 40 "net force: inward" 'right 'small 'bold))
(if (>= (said) 2) (math 235 80 "F_c = m v^2 / r" 20))
(if (>= (said) 3)
  (begin
    (text 300 150 "0.5 x 2^2 / 1" 'right 'small)
    (text 300 170 "= 2 N" 'right 'small 'bold)))
```

---

## A job, not a new force

Here is the key idea. Centripetal force is not a new kind of force. It
is the name of a job: pulling toward the center.

Some real force always does that job. For a ball whirled on a string,
it is the string's tension. For a car on a flat curve, it is friction
from the road.

For the Moon, it is Earth's gravity. For a rider on the wall of a
spinning drum ride, it is the wall, pushing in.

```figure
(define (panel cx cy ang)
  (let* ((d (deg->rad ang)) (x (+ cx (* 28 (cos d)))) (y (- cy (* 28 (sin d)))))
    (ring cx cy 28 'grey 1)
    (arrow x y (+ x (* 0.6 (- cx x))) (+ y (* 0.6 (- cy y))) 'warm 2)
    (circle x y 5 'ink)))
(define ang (* 360 (/ (mc-mod (seconds) 5) 5)))
(still (text 160 36 "the job: pulling toward the center" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (panel 80 80 ang)
    (text 80 124 "string: tension" 'centre 'small)
    (panel 240 80 ang)
    (text 240 124 "curve: friction" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (circle 80 170 8 'cool)
    (panel 80 170 ang)
    (text 80 214 "Moon: gravity" 'centre 'small)
    (ring 240 170 31 'ink 2)
    (panel 240 170 ang)
    (text 240 214 "drum: the wall" 'centre 'small)))
```

---

## The ball on a string

Take a ball whirled on a string, across a smooth table. Seen from
above, one force acts on it sideways: the string, pulling toward your
hand.

That tension is the centripetal force. The ball's weight and the
table's push are up and down, and they cancel.

So its free-body diagram has three arrows: tension, weight and the
normal force. Never add an extra arrow labeled centripetal force. That
would count the tension twice.

```figure
(still
  (ring 80 110 50 'grey 1)
  (circle 80 110 3 'ink)
  (text 80 186 "from above" 'centre 'small))
(define d (deg->rad (* 360 (/ (mc-mod (seconds) 4) 4))))
(define bx (+ 80 (* 50 (cos d))))
(define by (- 110 (* 50 (sin d))))
(line 80 110 bx by 'ink 1)
(circle bx by 6 'warm)
(ring bx by 6 'ink 1)
(if (>= (said) 1)
  (begin
    (mc-fbd 230 110 1.6 '((180 20 "T") (270 25 "mg") (90 25 "F_N")))
    (text 230 186 "from the side" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "no extra centripetal arrow" 'centre 'small 'bold))
```

---

## A car on a curve

A car on a flat curve has no string. Friction from the road on the
tires pushes it sideways, toward the center of the curve.

On an icy road, that friction almost vanishes. Then nothing pulls the
car round. It slides on, nearly straight, off the outside of the curve.

```figure
(still (arc 60 200 130 0 90 'ink 2))
(define f (/ (mc-mod (seconds) 4) 4))
(define d (deg->rad (- 90 (* 90 f))))
(define x (+ 60 (* 130 (cos d))))
(define y (- 200 (* 130 (sin d))))
(circle x y 6 'grey)
(ring x y 6 'ink 1)
(arrow x y (+ x (* 0.25 (- 60 x))) (+ y (* 0.25 (- 200 y))) 'warm 2)
(text 300 40 "friction: toward the center" 'right 'small)
(if (>= (said) 1)
  (begin
    (circle (+ 60 (* 220 f)) 70 6 'cool)
    (ring (+ 60 (* 220 f)) 70 6 'ink 1)
    (text 300 110 "on ice: no grip," 'right 'small 'bold)
    (text 300 128 "it slides on" 'right 'small)))
```

---

## No force outward

Ride in a car turning left, and you feel pushed to the right, against
the door. It feels like a force pushing you outward.

But nothing pushes you outward. By Newton's first law, your body tends
to keep going straight on. The car turns left, under you.

So the door comes to you. It pushes you inward, toward the center of
the curve, and that push turns you with the car.

```figure
(still
  (ring 120 130 70 'grey 1)
  (circle 120 130 3 'ink))
(define ang (* 360 (/ (mc-mod (seconds) 6) 6)))
(define d (deg->rad ang))
(define x (+ 120 (* 70 (cos d))))
(define y (- 130 (* 70 (sin d))))
(circle x y 9 'grey)
(ring x y 9 'ink 1.5)
(text 300 40 "turning left" 'right 'small)
(if (>= (said) 1)
  (begin
    (line x y (- x (* 60 (sin d))) (- y (* 60 (cos d))) 'cool 1.5)
    (text 300 60 "body: straight on" 'right 'small)))
(if (>= (said) 2)
  (begin
    (arrow (+ x (* 22 (cos d))) (- y (* 22 (sin d))) (+ x (* 10 (cos d))) (- y (* 10 (sin d))) 'warm 2.5)
    (text 300 80 "door: pushes in" 'right 'small 'bold)))
```

---

## The Moon

The Moon goes round the Earth on a nearly circular path. No string
holds it. Earth's gravity, pulling it toward Earth, does the job.

If gravity could be switched off, the Moon would not fly straight
outward. It would carry on in a straight line, in the direction it was
moving at that moment.

```figure
(still
  (circle 130 120 18 'cool)
  (ring 130 120 18 'ink 1.5)
  (text 130 124 "Earth" 'centre 'tiny)
  (ring 130 120 80 'grey 1))
(define d (deg->rad (* 360 (/ (mc-mod (seconds) 8) 8))))
(define x (+ 130 (* 80 (cos d))))
(define y (- 120 (* 80 (sin d))))
(circle x y 6 'grey)
(ring x y 6 'ink 1)
(arrow x y (+ x (* 0.35 (- 130 x))) (+ y (* 0.35 (- 120 y))) 'warm 2)
(text 300 40 "gravity: toward Earth" 'right 'small 'bold)
(if (>= (said) 1)
  (begin
    (line x y (- x (* 70 (sin d))) (- y (* 70 (cos d))) 'cool 1.5)
    (text 300 60 "no gravity: straight on" 'right 'small)))
```

---

## An example, slowly

A 1,200 kilogram car rounds a flat curve of radius 50 meters at 15
meters per second. How much friction must the road supply?

Friction is the centripetal force here, so use m v squared over r.
Square the speed first: 15 squared is 225.

Then 1,200 times 225 is 270,000. Divided by 50, that is 5,400
newtons, toward the center of the curve.

Two slips to avoid. Forget to square, and you get only 360 newtons.
Forget the mass, and you get 4.5: that is the acceleration, not the
force.

```figure
(text 24 36 "m = 1,200 kg, r = 50 m, v = 15 m/s" 'small)
(if (>= (said) 1) (text 24 62 "15^2 = 225" 'body))
(if (>= (said) 2)
  (begin
    (text 24 92 "1,200 x 225 = 270,000" 'body)
    (text 24 122 "270,000 / 50 = 5,400 N" 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 24 164 "not squared: 360 N" 'small)
    (text 24 184 "no mass: 4.5 m/s^2, not a force" 'small)))
```

---

## Every force has a limit

Every real force has a limit. A string can pull only so hard before it
snaps. Tires can grip only so hard before they skid.

The force needed grows with the square of the speed. Twice as fast
round the same curve needs four times the grip.

Say this car's tires can grip with at most about 9,400 newtons, just
an example value. That allows about 20 meters per second on this
curve. Past the limit, the car cannot turn tightly enough, and it runs
wide.

That is why sharp curves have lower speed limits, and why the limit is
lower still on wet or icy roads.

```figure
(still
  (graph 60 40 230 140 0 25 0 15000)
  (graph-axes 5 5000 "v (m/s)" "F (N)")
  (plot (lambda (v) (* 24 v v)) 'ink 2))
(graph 60 40 230 140 0 25 0 15000)
(plot-point 15 5400 'warm)
(text (+ (gx 15) 6) (+ (gy 5400) 28) "5,400 N" 'small)
(if (>= (said) 1) (text 70 70 "2 x speed: 4 x force" 'small 'bold))
(if (>= (said) 2)
  (begin
    (line (gx 0) (gy 9400) (gx 25) (gy 9400) 'cool 1.5)
    (plot-point 19.8 9400 'cool)
    (text (gx 1) (- (gy 9400) 6) "example grip limit: 9,400 N" 'small)))
```

---

## In short

The centripetal force is the net force toward the center:
$F_c = m v^2 / r$.

```say
(say "The centripetal force is the net force toward the center: F c equals m v squared over r.")
```

It is not a new force. Tension, friction, gravity or a normal force
does the job.

And nothing pushes outward. Without the inward pull, an object goes
straight on. Next, you practice.

```figure
(still (math 160 56 "F_c = m v^2 / r" 26))
(if (>= (said) 1) (text 160 110 "tension, friction, gravity, normal" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 160 "no outward force" 'centre 'body 'bold))
```
