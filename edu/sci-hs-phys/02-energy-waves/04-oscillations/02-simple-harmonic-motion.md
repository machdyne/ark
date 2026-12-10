# Simple harmonic motion

```lesson
(objective "Explain simple harmonic motion by a restoring force that grows with displacement, and graph position against time as a sine curve.")
(standards "HS-PS2-1" "HSF-TF.B.5")
(minutes 25)
(keywords "restoring force" "simple harmonic motion" "radian")
```

You learn why a block on a spring oscillates, and why its position
against time is a smooth sine curve.

Move the block to the right of equilibrium, and the spring pulls it
left. Move it left, and the spring pushes it right. A force that always
points back toward the equilibrium position is a **restoring force**.

For a spring, Hooke's law gives the restoring force: $F = -k x$. The
minus sign says the force points opposite to the displacement $x$, and
the force grows in step with $x$.

```sources
(source "OpenStax, College Physics 2e (2022), section 16.1, Hooke's Law: Stress and Strain Revisited, and section 16.3, Simple Harmonic Motion: A Special Periodic Motion")
```

```check
(choice
  (ask "A block on a spring is 5 cm to the left of equilibrium. Which way does the spring's force on it point?")
  (right "To the right, back toward equilibrium")
  (wrong "To the left, the way it was moved"
    "A restoring force points back toward equilibrium, opposite to the displacement. The block is left of equilibrium, so the force points right.")
  (wrong "There is no force until the block moves"
    "The spring is squeezed or stretched whenever the block is away from equilibrium, so it pushes even while the block is still for an instant.")
  (hint "F = -k x. The displacement is to the left."))
```

---

## Watching the motion

When the restoring force is in proportion to the displacement, the
motion is **simple harmonic motion**. Watch the arrows: the force is
largest at the ends and zero in the middle; the velocity is zero at the
ends and largest in the middle.

```figure
(still
  (wv-wall 20 20 70)
  (line 155 14 155 76 'grey 1)
  (graph 50 120 250 90 0 4 -10 10)
  (graph-axes 1 5 "t (s)" "x (cm)")
  (plot (lambda (s) (* 8 (cos (* pi s)))) 'ink 1.5))
(define t (seconds))
(define x (* 8 (cos (* pi t))))
(define v (* -8 pi (sin (* pi t))))
(define bx (+ 140 (* 4 x)))
(graph 50 120 250 90 0 4 -10 10)
(wv-spring 20 bx 45 6)
(wv-block bx 30 30 30 'grey #f)
(if (> (abs x) 0.3) (arrow (+ bx 15) 82 (- (+ bx 15) (* 4 x)) 82 'warm 2))
(text 30 86 "force" 'tiny)
(if (> (abs v) 0.6) (arrow (+ bx 15) 100 (+ bx 15 (* 1.2 v)) 100 'cool 2))
(text 30 104 "velocity" 'tiny)
(plot-point (modulo t 4) x 'warm)
(caption "Real time. Amplitude 8 cm, period 2.0 s.")
```

```check
(choice
  (ask "Where is the block moving fastest?")
  (right "At the equilibrium position")
  (wrong "At the ends, where the force is greatest"
    "At the ends the block stops for an instant and turns around. The force is greatest there, but the speed is zero.")
  (wrong "It moves at the same speed everywhere"
    "Watch the velocity arrow: it shrinks to nothing at the ends and is longest in the middle.")
  (hint "Pause the figure (P) in the middle and at an end."))
```

---

## A cosine of time

The graph of position against time is a cosine curve. If the block
starts at $x = A$ when $t = 0$:

$$ x = A cos(2 pi t / T) $$

The angle in the cosine is in **radians**, a measure of angle in which
a whole turn, 360 degrees, is $2 pi$ radians. After a quarter period, $t = T/4$,
the angle is $pi/2$ and $x = 0$; after half a period, $x = -A$; after a
whole period, the block is back at $x = A$.

```check
(number
  (ask "A block oscillates with amplitude 10 cm and period 2.0 s, starting at x = +10 cm. Where is it at t = 1.0 s, in cm? Give the sign.")
  (answer -10) (unit "cm") (from "10 * cos(2 pi * 1.0 / 2.0)")
  (wrong-if 10 "At t = 1.0 s, half a period has passed. Half a cycle takes the block to the other end, -10 cm.")
  (wrong-if 0 "x = 0 is a quarter period in, at 0.5 s. At 1.0 s, half a period, it is at the far end.")
  (hint "1.0 s is what fraction of the period?"))
```

---

## Worked example

```example
(example
  (problem "A block has A = 0.20 m and T = 4.0 s, starting at x = +0.20 m. Where is it at t = 0.50 s?")
  (step "The angle is 2 pi * 0.50 / 4.0 = pi/4 radians.")
  (step "cos(pi/4) is about 0.707.")
  (step "x = 0.20 * 0.707 = 0.141 m.")
  (answer "about 0.14 m"))
```

```example
(example
  (problem "The same block, at t = 1.5 s. Where is it?")
  (step "The angle is 2 pi * 1.5 / 4.0 = 3 pi/4 radians, and cos(3 pi/4) is about -0.707.")
  (step (number (ask "x, in meters, to the nearest hundredth? Give the sign.") (answer -0.14) (within 0.005) (unit "m") (from "0.20 * cos(3 pi / 4)")
    (wrong-if 0.14 "The cosine of 3 pi/4 is negative: the block has passed equilibrium and is on the other side.")
    (hint "0.20 * (-0.707).")))
  (answer "about -0.14 m"))
```

---

## Practice

```check
(choice
  (ask "Which force could NOT give simple harmonic motion?")
  (right "A force of the same size at every position, always pointing right")
  (wrong "F = -k x, from a spring"
    "This is the restoring force of simple harmonic motion itself: back toward equilibrium, in proportion to the displacement.")
  (wrong "A force twice as large at twice the displacement, pointing back to the middle"
    "That is a restoring force in proportion to the displacement, exactly what simple harmonic motion needs.")
  (hint "The force must point back to equilibrium and grow with the displacement."))
```

```check
(number
  (ask "A block with A = 5.0 cm and T = 1.2 s starts at x = +5.0 cm. Where is it at t = 0.30 s, in cm?")
  (answer 0) (within 0.01) (unit "cm") (from "5.0 * cos(2 pi * 0.30 / 1.2)")
  (wrong-if 5 "0.30 s is a quarter of the period. The block has moved from the end to the middle.")
  (wrong-if -5 "That is half a period. 0.30 s is a quarter of 1.2 s.")
  (hint "0.30 s / 1.2 s = 1/4 of a period."))
```

So: a restoring force in proportion to the displacement, $F = -k x$,
gives simple harmonic motion, with $x = A cos(2 pi t / T)$.

# Lecture

## Why does it come back?

A block on a spring keeps coming back to the middle. However far it
goes, it turns around and returns.

Something must push it back each time it strays. In this lecture you
will meet that push, and see why it gives such a smooth, even motion.

```figure
(still
  (wv-wall 30 86 120)
  (wv-surface 30 300 120 #f)
  (line 160 60 160 124 'grey 1)
  (text 160 54 "equilibrium" 'centre 'tiny))
(define t (seconds))
(define bx (+ 160 (* 50 (cos (* pi t)))))
(wv-spring 30 (- bx 15) 105 7)
(wv-block (- bx 15) 90 30 30 'grey #f)
(if (>= (said) 1) (text 160 180 "what pushes it back?" 'centre 'body 'bold))
```

---

## A restoring force

Move the block to the right of equilibrium, and the stretched spring
pulls it to the left.

Move it to the left, and the squeezed spring pushes it to the right.

Either way, the force points back toward the equilibrium position. A
force like this is called a restoring force.

```figure
(still
  (wv-wall 30 86 120)
  (wv-surface 30 300 120 #f)
  (line 160 60 160 124 'grey 1)
  (text 160 54 "equilibrium" 'centre 'tiny))
(define t (seconds))
(define x (if (= (said) 0) 50 (if (= (said) 1) -50 (* 50 (cos (* pi t))))))
(define bx (+ 160 x))
(wv-spring 30 (- bx 15) 105 7)
(wv-block (- bx 15) 90 30 30 'grey #f)
(if (> (abs x) 3) (arrow bx 140 (- bx (* 0.8 x)) 140 'warm 2.5))
(text 160 165 (if (= (said) 0) "stretched: pulls left"
                (if (= (said) 1) "squeezed: pushes right" "always back toward equilibrium")) 'centre 'small)
(if (>= (said) 2) (text 160 200 "a restoring force" 'centre 'big 'bold))
```

---

## Hooke's law

For a spring, Hooke's law gives the restoring force: $F = -k x$.

```say
(say "For a spring, Hooke's law gives the restoring force: F equals minus k x.")
```

Here x is the displacement: how far the block is from equilibrium, with
a sign. To the right is plus, to the left is minus. And k is the spring
constant: how stiff the spring is, in newtons per meter.

The minus sign says the force points the opposite way to the
displacement. And the force grows in step with x. Twice as far out,
twice the force.

Take a spring with k equal to 40 newtons per meter. Pull the block 5
centimeters to the right, so x is 0.05 meters. The force is minus 40
times 0.05, which is minus 2 newtons. That means 2 newtons, pointing
left.

```figure
(still
  (wv-wall 30 46 80)
  (wv-surface 30 300 80 #f)
  (line 160 30 160 84 'grey 1)
  (graph 70 125 180 70 -10 10 -4 4)
  (graph-axes 5 2 "x (cm)" "F (N)")
  (plot (lambda (v) (* -0.4 v)) 'ink 1.5))
(define t (seconds))
(define x (if (>= (said) 3) 5 (* 10 (sin (/ (* 2 pi t) 8)))))
(define F (* -0.4 x))
(define bx (+ 160 (* 4 x)))
(wv-spring 30 (- bx 13) 67 7)
(wv-block (- bx 13) 54 26 26 'grey #f)
(if (> (abs F) 0.1) (arrow bx 100 (+ bx (* 20 F)) 100 'warm 2.5))
(text 160 20 (string-append "x = " (fmt x 1) " cm     F = " (fmt F 1) " N") 'centre 'small 'bold)
(graph 70 125 180 70 -10 10 -4 4)
(plot-point x F 'warm)
```

---

## Simple harmonic motion

When the restoring force is in proportion to the displacement, the
motion has a name: simple harmonic motion.

Not every force will do. The lower block feels a force of the same size
everywhere, always pointing right. That is not a restoring force. It
just pushes the block away, faster and faster.

For simple harmonic motion, the force must point back to equilibrium,
and it must grow with the distance.

```figure
(still
  (wv-wall 30 36 70)
  (wv-surface 30 300 70 #f)
  (line 160 20 160 74 'grey 1)
  (text 160 100 "F = -k x" 'centre 'small 'bold)
  (wv-surface 30 300 170 #f))
(define t (seconds))
(define x (* 50 (cos (* pi t))))
(define b1 (+ 160 x))
(define tt (modulo t 3))
(define b2 (+ 60 (* 25 tt tt)))
(wv-spring 30 (- b1 12) 58 6)
(wv-block (- b1 12) 46 24 24 'grey #f)
(if (> (abs x) 3) (arrow b1 86 (- b1 (* 0.6 x)) 86 'warm 2))
(text 160 14 "simple harmonic motion" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (wv-block (- b2 12) 146 24 24 'grey #f)
    (arrow b2 186 (+ b2 30) 186 'warm 2)
    (text 160 210 "the same force everywhere: not SHM" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 120 "back toward equilibrium, growing with x" 'centre 'small))
```

---

## Force and speed through a cycle

Watch the two arrows. The force arrow is longest at the ends, and zero
in the middle.

The velocity arrow does the opposite. It is zero at the ends, and
longest in the middle.

At an end, the block stops for an instant and turns around. It is not
moving, but the spring is stretched or squeezed the most, so the force
is greatest.

In the middle, there is no force at all. But the block is moving
fastest, so it carries on right through.

```figure
(still
  (wv-wall 20 20 70)
  (line 155 14 155 76 'grey 1)
  (graph 50 120 250 90 0 4 -10 10)
  (graph-axes 1 5 "t (s)" "x (cm)")
  (plot (lambda (s) (* 8 (cos (* pi s)))) 'ink 1.5))
(define t (seconds))
(define x (* 8 (cos (* pi t))))
(define v (* -8 pi (sin (* pi t))))
(define bx (+ 140 (* 4 x)))
(graph 50 120 250 90 0 4 -10 10)
(wv-spring 20 bx 45 6)
(wv-block bx 30 30 30 'grey #f)
(if (> (abs x) 0.3) (arrow (+ bx 15) 82 (- (+ bx 15) (* 4 x)) 82 'warm 2))
(text 30 86 "force" 'tiny)
(if (>= (said) 1)
  (begin
    (if (> (abs v) 0.6) (arrow (+ bx 15) 100 (+ bx 15 (* 1.2 v)) 100 'cool 2))
    (text 30 104 "velocity" 'tiny)))
(plot-point (modulo t 4) x 'warm)
(caption "Real time. Amplitude 8 cm, period 2.0 s.")
```

---

## A cosine of time

Now record where the block is as time goes on. The curve it traces is
smooth and even, the same shape over and over.

This shape is a cosine curve. If the block starts at the far end, at x
equals A, when the clock starts, then its position is
$x = A cos(2 pi t / T)$.

```say
(say "This shape is a cosine curve. If the block starts at the far end, at x equals A, when the clock starts, then its position is: x equals A times the cosine of two pi t over T.")
```

A is the amplitude, T is the period, and t is the time on the clock.

```figure
(still
  (wv-wall 20 20 70)
  (line 155 14 155 76 'grey 1)
  (graph 50 120 250 90 0 4 -10 10)
  (graph-axes 1 5 "t (s)" "x (cm)"))
(define t (seconds))
(define tt (modulo t 4))
(define x (* 8 (cos (* pi tt))))
(define bx (+ 140 (* 4 x)))
(graph 50 120 250 90 0 4 -10 10)
(wv-spring 20 bx 45 6)
(wv-block bx 30 30 30 'grey #f)
(plot (lambda (s) (if (<= s tt) (* 8 (cos (* pi s))) 99)) 'ink 1.5)
(plot-point tt x 'warm)
(if (>= (said) 1) (math 160 100 "x = A cos(2 pi t / T)"))
(if (>= (said) 2) (text 160 236 "A = 8 cm, T = 2 s" 'centre 'small))
```

---

## Radians

The angle inside the cosine is measured in radians. Radians are another
way to measure an angle. A whole turn, 360 degrees, is 2 pi radians.

So half a turn is pi radians, and a quarter turn is pi over 2.

As the clock runs through one period, the angle, 2 pi t over T, runs
through one whole turn. So the block comes back to where it began.

```figure
(still
  (ring 110 115 70 'ink 1)
  (line 30 115 190 115 'grey 1)
  (line 110 35 110 195 'grey 1)
  (text 230 40 "a whole turn" 'small)
  (text 230 54 "= 2 pi rad" 'small 'bold))
(define t (seconds))
(define a (* 2 pi (/ (modulo t 6) 6)))
(define px (+ 110 (* 70 (cos a))))
(define py (- 115 (* 70 (sin a))))
(line 110 115 px py 'ink 2)
(circle px py 4 'warm)
(arc 110 115 20 0 (rad->deg a) 'warm 2)
(text 230 100 (string-append (fmt a 2) " rad") 'small 'bold)
(text 230 116 (string-append (fmt (rad->deg a) 0) " degrees") 'small)
(if (>= (said) 1)
  (begin
    (text 110 30 "pi/2" 'centre 'tiny)
    (text 26 118 "pi" 'right 'tiny)
    (text 110 205 "3 pi/2" 'centre 'tiny)
    (text 186 110 "0, 2 pi" 'tiny)))
(if (>= (said) 2) (text 160 230 "one period = one whole turn" 'centre 'body 'bold))
```

---

## Four moments

Follow one cycle in four steps. At the start, the angle is 0. The
cosine of 0 is 1, so the block is at A, at the far end.

After a quarter of a period, the angle is pi over 2. Its cosine is 0,
so the block is at equilibrium.

After half a period, the angle is pi. Its cosine is minus 1, so the
block is at minus A, the other end.

After a whole period, the angle is 2 pi, and the block is back at A,
ready to go round again.

```figure
(still
  (wv-wall 20 20 70)
  (line 155 14 155 76 'grey 1)
  (graph 40 110 260 90 0 1.1 -1.3 1.3)
  (graph-axes 0.25 1 "t / T" "x / A")
  (plot (lambda (s) (cos (* 2 pi s))) 'ink 1.5))
(define t (seconds))
(define p (/ (modulo t 4) 4))
(define c (cos (* 2 pi p)))
(define bx (+ 140 (* 40 c)))
(wv-spring 20 bx 45 6)
(wv-block bx 30 30 30 'grey #f)
(graph 40 110 260 90 0 1.1 -1.3 1.3)
(plot-point p c 'grey)
(plot-point 0 1 'warm "A")
(if (>= (said) 1) (plot-point 0.25 0 'warm "0"))
(if (>= (said) 2) (plot-point 0.5 -1 'warm "-A"))
(if (>= (said) 3) (plot-point 1 1 'warm "A"))
```

---

## An example, slowly

Here is an example, worked slowly. A block has an amplitude of 0.2
meters and a period of 4 seconds. It starts at plus 0.2 meters. Where
is it after half a second?

First, the angle. 2 pi times 0.5, over 4, is pi over 4. That is an
eighth of a turn.

The cosine of pi over 4 is about 0.707. So x is 0.2 times 0.707: about
0.14 meters. The block has moved a little way in from its end.

Now try 1.5 seconds. The angle is 3 pi over 4, and its cosine is about
minus 0.707. So x is about minus 0.14 meters. The minus sign matters:
the block has passed equilibrium, and is on the other side.

One common slip is a calculator set to degrees. It would take pi over 4
as less than one degree, and give a cosine of almost 1. Set it to
radians first.

```figure
(still
  (graph 50 140 240 70 0 4 -0.25 0.25)
  (graph-axes 1 0.1 "t (s)" "x (m)")
  (plot (lambda (s) (* 0.2 (cos (/ (* 2 pi s) 4)))) 'ink 1.5))
(graph 50 140 240 70 0 4 -0.25 0.25)
(text 20 24 "A = 0.2 m, T = 4 s, start at +0.2 m" 'small)
(if (>= (said) 1) (text 20 46 "t = 0.5 s: angle = 2 pi (0.5) / 4 = pi/4" 'small))
(if (>= (said) 2)
  (begin
    (text 20 66 "x = 0.2 cos(pi/4) = 0.2 x 0.707 = 0.14 m" 'small 'bold)
    (plot-point 0.5 0.1414 'warm)))
(if (>= (said) 3)
  (begin
    (text 20 88 "t = 1.5 s: x = 0.2 cos(3 pi/4) = -0.14 m" 'small 'bold)
    (plot-point 1.5 -0.1414 'warm)))
(if (>= (said) 4) (text 20 110 "calculator in radians, not degrees" 'small))
```

---

## Everywhere

Why does this matter so much? Many things pulled a little way from a
steady resting place feel a restoring force that grows with the
distance, at least for small pulls.

So simple harmonic motion, or something close to it, is everywhere: a
diving board after a jump, a ruler twanged on the edge of a desk, a car
rocking on its springs. Real ones slowly die away, as this ruler does.

```figure
(define (bend y n pts)
  (if (< n 0) pts
      (let ((s (/ n 8)))
        (bend y (- n 1) (cons (+ 120 (* 160 s)) (cons (+ 110 (* y s s)) pts))))))
(still
  (rect 20 110 100 50 'grey)
  (frame 20 110 100 50 'ink 1.5)
  (line 40 110 120 110 'ink 2)
  (rect 70 98 24 12 'ink)
  (text 70 190 "a ruler held down on a desk" 'small))
(define t (seconds))
(define tt (modulo t 5))
(define y (* 30 (exp (* -0.5 tt)) (cos (* 2 pi 3 tt))))
(path (bend y 8 '()) 'ink 2)
```

---

## In short

A restoring force always points back toward equilibrium. For a spring,
it is F equals minus k x.

When the restoring force is in proportion to the displacement, the
motion is simple harmonic motion.

The force is greatest at the ends, and the speed is greatest in the
middle. Position against time is a cosine curve, with its angle in
radians: x equals A times the cosine of 2 pi t over T.

```figure
(still
  (wv-wall 20 20 70)
  (line 155 14 155 76 'grey 1))
(define t (seconds))
(define x (* 8 (cos (* pi t))))
(define bx (+ 140 (* 4 x)))
(wv-spring 20 bx 45 6)
(wv-block bx 30 30 30 'grey #f)
(if (> (abs x) 0.3) (arrow (+ bx 15) 82 (- (+ bx 15) (* 4 x)) 82 'warm 2))
(math 160 125 "F = -k x")
(if (>= (said) 1) (text 160 160 "simple harmonic motion" 'centre 'body 'bold))
(if (>= (said) 2) (math 160 205 "x = A cos(2 pi t / T)"))
```
