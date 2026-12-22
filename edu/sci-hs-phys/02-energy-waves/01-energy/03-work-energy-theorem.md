# The work-energy theorem

```lesson
(objective "Use the work-energy theorem: the net work on an object equals its change in kinetic energy.")
(standards "HS-PS3-1")
(minutes 25)
(keywords "work-energy theorem")
```

You learn how the work done on an object changes its kinetic energy.

Add up the work that every force on an object does. That total is the
net work, and it is also the work the net force does. The
**work-energy theorem** says the net work equals the change in the
object's kinetic energy. With $W$ for the net work, and $i$ and $f$ for
the first and final values:

$$ W = KE_f - KE_i $$

Positive net work speeds the object up. Negative net work slows it
down. Zero net work leaves its speed the same.

```sources
(source "OpenStax, College Physics 2e (2022), section 7.2, Kinetic Energy and the Work-Energy Theorem")
```

```check
(number
  (ask "A cart has 20 J of kinetic energy. The net force on it then does 50 J of work. What is its kinetic energy now?")
  (answer 70) (unit "J") (from "20 + 50")
  (wrong-if 30 "Positive net work adds energy; it does not take it away. 20 J + 50 J.")
  (wrong-if 50 "The cart already had 20 J. The net work is the change, so it is added to what was there.")
  (hint "KE_f = KE_i + W_net."))
```

---

## A push along a track

A 2.0 kg cart starts at 2.0 m/s, so it has 4 J of kinetic energy. A
steady net force pushes it along the track. Move the sliders and watch
the energy bars and the final speed.

```figure
(define F (slider 'force 0 10 5 "Force (N)" 1))
(define d (slider 'dist 0 5 2 "Distance (m)" 0.5))
(define W (* F d))
(define kf (+ 4 W))
(define vf (sqrt (/ (* 2 kf) 2)))
(wv-surface 10 310 70 #f)
(wv-cart 30 70 50 'grey "2 kg")
(arrow 30 32 (+ 30 (* 4 F)) 32 'ink 2)
(text 30 22 "net force" 'small)
(arrow 80 86 (+ 80 (* 40 d)) 86 'ink 1)
(text 80 100 "d" 'small)
(wv-bars 60 200 90 54 (list (list "KE i" 4 'cool) (list "W" W 'warm) (list "KE f" kf 'cool)))
(text 240 150 "final speed" 'centre 'small)
(text 240 170 (string-append (fmt vf 2) " m/s") 'centre 'body)
(caption "Net work W = F d is added to the kinetic energy.")
```

```check
(number
  (ask "A 2.0 kg cart starts at rest. A net force of 10 N pushes it 5.0 m. How fast is it then moving, to the nearest tenth of a m/s?")
  (answer 7.1) (within 0.05) (unit "m/s") (from "sqrt(2 * 10 * 5.0 / 2.0)")
  (wrong-if 50 "50 J is the kinetic energy it gains. Turn it into a speed: 50 = 1/2 * 2.0 * v^2.")
  (wrong-if 5 "That would give KE = 1/2 * 2.0 * 25 = 25 J. The cart gains 50 J, so v^2 = 50.")
  (hint "W_net = 10 N * 5.0 m = 50 J, and KE_i = 0.")
  (hint "50 = 1/2 * 2.0 * v^2, so v^2 = 50."))
```

---

## Negative net work: stopping

To stop a moving car, the brakes and the road must take away all its
kinetic energy. The friction on the tires points backward, so it does
negative work: $W = -F d$.

So the stopping distance is $d = KE / F$. With the same braking force,
a car going twice as fast has 4 times the kinetic energy, and needs 4
times the distance to stop.

```check
(choice
  (ask "A car stops in 10 m from 30 km/h. With the same braking force, about how far does it need to stop from 60 km/h?")
  (right "40 m" (true "10 * 2^2 = 40"))
  (wrong "20 m"
    "Twice the speed gives 4 times the kinetic energy. The same force must act over 4 times the distance to take it all away.")
  (wrong "10 m"
    "The car has more kinetic energy at 60 km/h. The same braking force needs more distance to remove it.")
  (hint "d = KE / F, and KE grows with v^2."))
```

```sources
(source "OpenStax, College Physics 2e (2022), section 7.2, Kinetic Energy and the Work-Energy Theorem")
```

---

## Worked example

```example
(example
  (problem "A 1,200 kg car moves at 15 m/s. Its brakes give a net backward force of 6,000 N. How far does it travel while stopping?")
  (step "KE_i = 1/2 * 1,200 * 15^2 = 135,000 J, and KE_f = 0.")
  (step "So the net work is W_net = 0 - 135,000 = -135,000 J.")
  (step "W_net = -F d, so d = 135,000 / 6,000 = 22.5 m.")
  (answer "22.5 m (about 74 ft)"))
```

```example
(example
  (problem "A 0.50 kg hockey puck slides at 8.0 m/s. Friction of 2.0 N slows it. How far does it slide before it stops?")
  (step "KE_i = 1/2 * 0.50 * 8.0^2 = 16 J, and KE_f = 0.")
  (step (number (ask "Distance, in meters?") (answer 8) (unit "m") (from "16 / 2.0")
    (wrong-if 32 "That is 16 * 2.0. The work friction does is F d = 16 J, so d = 16 / 2.0.")
    (hint "F d = 16 J, with F = 2.0 N.")))
  (answer "8.0 m"))
```

---

## Practice

```check
(number
  (ask "A 60 kg skater moving at 4.0 m/s is pushed so that she reaches 6.0 m/s. What net work was done on her, in joules?")
  (answer 600) (unit "J") (from "1/2 * 60 * 6.0^2 - 1/2 * 60 * 4.0^2")
  (wrong-if 1080 "1,080 J is her final kinetic energy. The net work is the change: final minus first.")
  (wrong-if 120 "That uses the change in speed, 2.0 m/s, squared. Work goes by the change in KE: 1/2 m (6^2) - 1/2 m (4^2).")
  (hint "KE_i = 1/2 * 60 * 16 = 480 J.")
  (hint "KE_f = 1/2 * 60 * 36 = 1,080 J. Subtract."))
```

```check
(choice
  (ask "A box slides across a floor at a steady speed while you push it. What is the net work on it?")
  (right "Zero: its kinetic energy does not change")
  (wrong "Positive: you push it forward"
    "Your push does positive work, but friction does the same amount of negative work. The speed is steady, so the net work is zero.")
  (wrong "Negative: friction slows it"
    "Friction does negative work, but your push does as much positive work. The kinetic energy stays the same.")
  (hint "The theorem: net work = change in kinetic energy. Does the speed change?"))
```

So: the net work on an object equals its change in kinetic energy,
$W = KE_f - KE_i$.

# Lecture

## Already moving

In the last lesson, kinetic energy was the work it takes to get an
object moving from rest. But what if it is already moving?

Take a 2 kilogram cart rolling at 2 meters per second. It has 4 joules.
Now a net force of 5 newtons pushes it along for 2 meters: 10 joules of
work.

The work adds to the energy it already had: 4 plus 10 is 14 joules.
One half times 2 times v squared is 14, so v squared is 14. The cart
now goes about 3.7 meters per second.

```figure
(still
  (wv-surface 10 310 90 #f)
  (line 55 104 115 104 'ink 1)
  (text 85 118 "d = 2 m" 'centre 'small)
  (text 300 30 "shown at half speed" 'right 'tiny))
(define t (mc-mod (seconds) 4))
(define u (/ t 2))
(define s (if (< u 0.697) (+ (* 2 u) (* 1.25 u u)) (+ 2 (* 3.742 (- u 0.697)))))
(define x (if (>= (said) 1) (+ 30 (* 30 s)) (+ 30 (* 30 (* 2 u)))))
(wv-cart x 90 50 'grey "2 kg")
(if (and (>= (said) 1) (< u 0.697))
  (begin
    (arrow x 52 (+ x 40) 52 'ink 2.5)
    (text (+ x 20) 44 "5 N" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (wv-bars 60 200 70 14 (list (list "KE i" 4 'cool) (list "W" 10 'warm) (list "KE f" 14 'cool)))
    (text 300 160 "2 m/s to 3.7 m/s" 'right 'small 'bold)))
```

---

## The theorem

This is the work-energy theorem. Add up the work done by every force
on an object. That total is the net work, and it equals the change in
the object's kinetic energy.

In symbols, $W = KE_f - KE_i$.

```say
(say "In symbols: W equals K E f, minus K E i. The final kinetic energy, minus the first.")
```

The net work is also the work done by the net force. Find each work
and add them, or add the forces first and find one work. You get the
same answer.

```figure
(still (text 160 40 "net work = change in KE" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 92 "W = KE_f - KE_i" 26))
(if (>= (said) 2)
  (begin
    (text 160 150 "add the works of all the forces" 'centre 'small)
    (text 160 172 "= the work of the net force" 'centre 'small 'bold)))
```

---

## Plus, minus, zero

Positive net work speeds an object up.

Negative net work slows it down.

Zero net work leaves its speed the same, even while forces act on it.

```figure
(still
  (line 20 80 300 80 'ink 1.5)
  (line 20 140 300 140 'ink 1.5)
  (line 20 200 300 200 'ink 1.5))
(define t (mc-mod (seconds) 4))
(define x1 (+ 60 (* 10 t) (* 6 t t)))
(define x2 (+ 60 (* 50 t) (* -6.25 t t)))
(define x3 (+ 60 (* 30 t)))
(text 24 44 "W > 0: faster" 'small 'bold)
(mc-cart x1 80 'grey)
(arrow (+ x1 20) 70 (+ x1 44) 70 'ink 2)
(if (>= (said) 1)
  (begin
    (text 24 104 "W < 0: slower" 'small 'bold)
    (mc-cart x2 140 'grey)
    (arrow (- x2 20) 130 (- x2 44) 130 'ink 2)))
(if (>= (said) 2)
  (begin
    (text 24 164 "W = 0: the same speed" 'small 'bold)
    (mc-cart x3 200 'grey)
    (arrow (+ x3 20) 190 (+ x3 40) 190 'ink 2)
    (arrow (- x3 20) 190 (- x3 40) 190 'ink 2)))
```

---

## Many forces

Usually several forces act at once. Say you push a box with 60 newtons
for 3 meters, while friction pulls back with 20 newtons.

Your push does plus 180 joules of work. Friction does minus 60.
Gravity and the floor's push are at right angles to the motion, so
they do none.

The net work is 180 minus 60: plus 120 joules, so the box gains 120
joules of kinetic energy. The net force, 40 newtons, times 3 meters
gives the same 120.

```figure
(still
  (mc-fbd 90 110 0.8 '((0 60 "60 N") (180 20 "20 N") (270 40 "mg") (90 40 "F_N")))
  (text 24 40 "d = 3 m, forward" 'small))
(if (>= (said) 1)
  (begin
    (text 180 70 "push: +180 J" 'small)
    (text 180 90 "friction: -60 J" 'small)
    (text 180 110 "mg, F_N: 0 J" 'small)))
(if (>= (said) 2)
  (begin
    (text 180 140 "net: +120 J" 'small 'bold)
    (text 160 196 "or: (60 - 20) x 3 = 120 J" 'centre 'small)))
```

---

## A steady slide

Now push the box just hard enough to keep it sliding at a steady
speed. Your push matches friction: 20 newtons each way.

Over 3 meters, your push does plus 60 joules, and friction does
minus 60. The net work is zero, so the kinetic energy does not change.

So where did your 60 joules go? Not into speed. The rubbing makes the
box and the floor a little warmer. A later lesson follows that energy.

```figure
(still (wv-surface 20 300 150 #f))
(define x (+ 40 (mc-mod (* 30 (seconds)) 180)))
(wv-block x 110 40 40 'grey "box")
(arrow (- x 36) 124 x 124 'ink 2.5)
(text (- x 18) 116 "20 N" 'centre 'tiny)
(arrow (+ x 30) 146 (+ x 6) 146 'warm 2.5)
(text 160 40 "steady speed" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 64 "+60 J - 60 J = 0" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arc (+ x 10) 104 5 0 180 'warm 1)
    (arc (+ x 30) 104 5 0 180 'warm 1)
    (text 160 196 "the push's work: warmth" 'centre 'small 'bold)))
```

---

## Stopping, slowly

A 1,000 kilogram car moves at 20 meters per second. Its brakes give a
net backward force of 8,000 newtons. How far does it go while
stopping?

First, the kinetic energy: one half times 1,000 times 20 squared,
which is 200,000 joules. At the end, it is zero.

So the net work is 0 minus 200,000: minus 200,000 joules. The braking
force points backward, so its work is minus F d.

Minus 8,000 times d equals minus 200,000. So d is 200,000 over 8,000:
25 meters.

```figure
(still (line 20 200 300 200 'ink 1.5))
(define u (min 1 (/ (mc-mod (seconds) 5) 2.5)))
(mc-cart (+ 60 (* 200 (- 1 (* (- 1 u) (- 1 u))))) 200 'grey)
(text 24 34 "m = 1,000 kg, v = 20 m/s, F = 8,000 N" 'small)
(if (>= (said) 1) (text 24 58 "KE i = 1/2 x 1,000 x 20^2 = 200,000 J" 'small))
(if (>= (said) 2) (text 24 82 "W = 0 - 200,000 = -200,000 J" 'small))
(if (>= (said) 3)
  (begin
    (text 24 110 "-8,000 d = -200,000" 'small)
    (text 24 136 "d = 25 m" 'body 'bold)))
```

---

## Finding a speed

The theorem also gives speeds. Say a bow pushes an arrow with an
average force of 150 newtons, over half a meter, as the string springs
forward.

That is 75 joules of work, and the arrow started at rest. So it leaves
the bow with 75 joules of kinetic energy.

The arrow's mass is 25 grams, which is 0.025 kilograms. One half times
0.025 times v squared is 75. So v squared is 6,000, and v is about 77
meters per second.

Notice what you did not need: the time. The theorem links force and
distance straight to speed.

```figure
(still (arc 30 120 60 -60 60 'ink 2.5))
(define t (mc-mod (seconds) 3))
(define nx (if (< t 1) 20 (if (< t 1.2) (lerp 20 60 (/ (- t 1) 0.2)) 60)))
(define ax (if (< t 1.2) nx (+ 60 (* 400 (- t 1.2)))))
(line 60 68 nx 120 'ink 1)
(line 60 172 nx 120 'ink 1)
(if (< ax 210) (arrow ax 120 (+ ax 80) 120 'ink 2))
(text 300 40 "150 N over 0.5 m" 'right 'small)
(if (>= (said) 1) (text 300 60 "W = 75 J = KE" 'right 'small))
(if (>= (said) 2)
  (begin
    (text 300 170 "v^2 = 2 x 75 / 0.025" 'right 'small)
    (text 300 190 "= 6,000: v = 77 m/s" 'right 'small 'bold)))
(if (>= (said) 3) (text 24 210 "no time needed" 'small 'bold))
```

---

## In short

The net work on an object equals its change in kinetic energy.

Positive net work speeds it up, negative slows it down, and zero leaves
its speed the same.

Use it to find a speed, or a stopping distance, from forces and
distances alone. Next, you practice.

```figure
(still (math 160 56 "W = KE_f - KE_i" 26))
(if (>= (said) 1)
  (begin
    (text 160 110 "W > 0: faster" 'centre 'body)
    (text 160 134 "W < 0: slower" 'centre 'body)
    (text 160 158 "W = 0: same speed" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "forces and distances to speeds" 'centre 'small 'bold))
```
