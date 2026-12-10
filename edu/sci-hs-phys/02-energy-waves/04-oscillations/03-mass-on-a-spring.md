# A mass on a spring

```lesson
(objective "Use T = 2 pi sqrt(m/k) to predict how mass and stiffness change a spring's period.")
(standards "HSA-CED.A.4" "HSF-TF.B.5")
(minutes 25)
```

You learn to predict how long a block on a spring takes for each
cycle, from its mass and the spring's stiffness.

A heavy block is harder to speed up and slow down, so it oscillates
more slowly. A stiff spring pulls harder, so the block oscillates
faster. For simple harmonic motion on a spring, the period is

$$ T = 2 pi sqrt(m/k) $$

with $m$ in kilograms and $k$ in newtons per meter. The amplitude is
not in the formula: as you saw, it does not change the period.

```sources
(source "OpenStax, College Physics 2e (2022), section 16.3, Simple Harmonic Motion: A Special Periodic Motion")
```

```check
(number
  (ask "A 0.50 kg block oscillates on a spring with k = 50 N/m. What is its period, to the nearest hundredth of a second?")
  (answer 0.63) (within 0.005) (unit "s") (from "2 pi sqrt(0.50/50)")
  (wrong-if 62.83 "That uses k/m instead of m/k. A heavier block should take longer, so m goes on top.")
  (wrong-if 0.1 "That is sqrt(m/k) alone. Multiply by 2 pi.")
  (hint "m/k = 0.50/50 = 0.010.")
  (hint "sqrt(0.010) = 0.10; then 2 pi * 0.10."))
```

---

## Try it

The block slides on a smooth track. Change its mass and the spring
constant, and time a cycle against the period shown.

```figure
(define m (slider 'm 0.5 4 1 "Mass (kg)" 0.5))
(define k (slider 'k 10 80 40 "k (N/m)" 10))
(define T (* 2 pi (sqrt (/ m k))))
(define w (+ 20 (* 6 m)))
(still
  (wv-wall 20 60 130)
  (wv-surface 20 310 130 #f)
  (line 180 50 180 136 'grey 1)
  (text 180 44 "equilibrium" 'centre 'tiny)
  (text 160 180 (string-append "T = 2 pi sqrt(m/k) = " (fmt T 2) " s") 'centre 'body 'bold)
  (text 160 200 (string-append "f = " (fmt (/ 1 T) 2) " Hz") 'centre 'small))
(define x (* 40 (cos (/ (* 2 pi (seconds)) T))))
(wv-spring 20 (- (+ 180 x) (/ w 2)) 110 7)
(wv-block (- (+ 180 x) (/ w 2)) (- 130 w) w w 'grey #f)
(caption "Real time. Amplitude 10 cm, no friction.")
```

```check
(choice
  (ask "Set k = 40 N/m. Change the mass from 1.0 kg to 4.0 kg. What happens to the period?")
  (right "It doubles" (true "sqrt(4) = 2"))
  (wrong "It becomes 4 times as long"
    "The mass is inside a square root. 4 times the mass gives sqrt(4) = 2 times the period.")
  (wrong "It halves"
    "A heavier block is slower to speed up and slow down, so the period gets longer, not shorter.")
  (hint "T grows with sqrt(m)."))
```

---

## Stiffness

$k$ is under the square root in the bottom of the fraction. A spring 4
times as stiff gives half the period: twice the frequency.

```check
(choice
  (ask "A block oscillates on a spring. You swap in a spring 9 times as stiff. What happens to the period?")
  (right "It becomes 1/3 as long" (true "1/sqrt(9) = 1/3"))
  (wrong "It becomes 3 times as long"
    "A stiffer spring pulls harder and makes the block move faster. k is in the bottom of the fraction, so the period gets shorter.")
  (wrong "It becomes 1/9 as long"
    "k is under the square root. 9 times the stiffness gives 1/sqrt(9) = 1/3 of the period.")
  (hint "T = 2 pi sqrt(m/k). What is sqrt(1/9)?"))
```

---

## Worked example

```example
(example
  (problem "A 2.0 kg block on a spring has a period of 0.50 s. What is the spring constant?")
  (step "Square both sides: T^2 = 4 pi^2 m / k.")
  (step "Solve for k: k = 4 pi^2 m / T^2 = 4 pi^2 * 2.0 / 0.25.")
  (step "k = 316 N/m.")
  (answer "about 316 N/m"))
```

```example
(example
  (problem "A spring with k = 100 N/m should give a period of 1.0 s. What mass is needed?")
  (step "From T^2 = 4 pi^2 m / k: m = k T^2 / (4 pi^2).")
  (step (number (ask "m, in kilograms, to the nearest hundredth?") (answer 2.53) (within 0.005) (unit "kg") (from "100 * 1.0^2 / (4 pi^2)")
    (wrong-if 15.92 "That is k T / (2 pi), without squaring. Square both sides first: m = k T^2 / (4 pi^2).")
    (hint "100 / 39.48.")))
  (answer "about 2.53 kg"))
```

---

## Practice

```check
(number
  (ask "A car's body, 1,000 kg, rests on springs with a total k of 40,000 N/m. If the car bounces freely on them, what is its period, to the nearest hundredth of a second?")
  (answer 0.99) (within 0.005) (unit "s") (from "2 pi sqrt(1000/40000)")
  (wrong-if 0.16 "That is sqrt(m/k) without the 2 pi.")
  (wrong-if 39.74 "That uses k/m. Mass goes on top: m/k = 0.025.")
  (hint "m/k = 1,000/40,000 = 0.025.")
  (hint "2 pi sqrt(0.025)."))
```

```check
(choice
  (ask "An astronaut's mass is measured in orbit by strapping her to a chair on a spring and timing its oscillations. Why does this work where a bathroom scale does not?")
  (right "The period depends on mass, not on weight, so it works without apparent weight")
  (wrong "Gravity is stronger in orbit, so the spring stretches more"
    "Gravity in orbit is a little weaker, not stronger. The spring's period depends only on m and k, and needs no gravity at all.")
  (wrong "The spring makes the astronaut heavier"
    "A spring cannot change a mass. It works because T = 2 pi sqrt(m/k) has no g in it.")
  (hint "Is there a g in T = 2 pi sqrt(m/k)?"))
```

```sources
(source "NASA, Skylab experiment M172, Body Mass Measurement (1973)")
```

So: a mass on a spring has $T = 2 pi sqrt(m/k)$: more mass makes it
slower, a stiffer spring makes it faster, each by a square root.

# Lecture

## Weighing yourself in orbit

In 1973 and 1974, the astronauts on Skylab, an American space station,
measured their mass every day. They wanted to see how living in orbit changed
their bodies.

A bathroom scale is no use there. The station and everything in it
fall around the Earth together. Nothing presses down on the scale, so
it reads zero.

Their answer was a chair on springs. An astronaut strapped in, and the
chair moved back and forth. It was timed over about three full
oscillations.

By the end, you will see why timing a spring tells you a mass.

```figure
(still (text 160 22 "Skylab, 1973-74" 'centre 'big 'bold))
(define t (seconds))
(define sx (if (>= (said) 2) 40 160))
(define cx (+ 175 (* 22 (cos (/ (* 2 pi t) 2.4)))))
(define oa (* 0.6 t))
(frame (- sx 34) 150 68 26 'ink 1.5)
(frame (- sx 18) 156 36 12 'ink 1)
(text sx 165 (if (>= (said) 1) "0 kg" "? kg") 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (text sx 192 "nothing presses" 'centre 'tiny)
    (text sx 202 "on it in orbit" 'centre 'tiny)
    (ring 270 80 16 'ink 1)
    (text 270 83 "Earth" 'centre 'tiny)
    (ring 270 80 36 'grey 1)
    (rect (+ 267 (* 36 (cos oa))) (+ 78 (* 36 (sin oa))) 6 4 'ink)))
(if (>= (said) 2)
  (begin
    (wv-wall 95 112 158)
    (wv-surface 95 255 158 #f)
    (wv-spring 95 (- cx 18) 149 5)
    (wv-block (- cx 18) 140 36 18 'grey #f)
    (rect (- cx 18) 132 36 8 'grey)
    (rect (+ cx 12) 98 6 34 'grey)
    (circle (- cx 2) 104 6 'ink)
    (line (- cx 2) 110 (- cx 2) 130 'ink 2)
    (line (- cx 2) 130 (- cx 16) 130 'ink 2)
    (line (- cx 2) 118 (- cx 14) 124 'ink 1.5)
    (text 250 140 (string-append "swings: " (fmt (floor (/ t 2.4)) 0)) 'small)
    (text 175 225 "the chair is timed, not weighed" 'centre 'small)))
```

---

## The period

Here is the simplest version. A block sits on a smooth track, joined to
a wall by a spring.

Pull the block aside and let it go. It slides back, overshoots, stops,
and comes back again, over and over.

The time for one full trip, out and back to where it started, is the
period, T. The graph traces the block's position as time goes on. Each
repeat of the curve is one period.

So: what decides the period?

```figure
(define T 1.6)
(still
  (wv-wall 30 66 100)
  (wv-surface 30 312 100 #f)
  (line 150 40 150 104 'grey 1)
  (text 150 36 "equilibrium" 'centre 'tiny))
(define t (seconds))
(define tt (modulo t 4.8))
(define x (if (>= (said) 1) (* 10 (cos (/ (* 2 pi t) T))) 10))
(define bx (+ 150 (* 4 x)))
(wv-spring 30 (- bx 13) 87 7)
(wv-block (- bx 13) 74 26 26 'grey #f)
(if (= (said) 0) (text bx 68 "pulled aside" 'centre 'tiny))
(if (>= (said) 2)
  (begin
    (graph 40 130 260 70 0 4.8 -12 12)
    (graph-axes 1 10 "t (s)" "x (cm)")
    (plot (lambda (s) (if (<= s tt) (* 10 (cos (/ (* 2 pi s) T))) 99)) 'ink 1.5)
    (plot-point tt x 'warm)
    (if (> tt T)
      (begin
        (line (gx 0) 124 (gx T) 124 'ink 1)
        (text (gx (/ T 2)) 120 "T" 'centre 'small 'bold)))))
(if (>= (said) 3) (text 160 234 "What decides T?" 'centre 'body 'bold))
```

---

## More mass: slower

Now put two blocks on two springs that are the same. One block is 1
kilogram. The other is 4.

The springs pull the same way. But by Newton's second law, the same
force gives four times the mass only a quarter of the acceleration.

So the heavy block speeds up and slows down more lazily. Count the
cycles: the light block makes two for every one of the heavy block.

Four times the mass gave twice the period, not four times. You will see
why soon.

```figure
(define T1 (* 2 pi (sqrt (/ 1 40))))
(define T2 (* 2 pi (sqrt (/ 4 40))))
(still
  (text 160 20 "the same spring, k = 40 N/m" 'centre 'small)
  (wv-wall 24 56 90) (wv-surface 24 312 90 #f)
  (wv-wall 24 156 190) (wv-surface 24 312 190 #f))
(define t (seconds))
(define b1 (+ 150 (* 36 (cos (/ (* 2 pi t) T1)))))
(define b2 (+ 150 (* 36 (cos (/ (* 2 pi t) T2)))))
(wv-spring 24 (- b1 9) 81 6)
(wv-block (- b1 9) 72 18 18 'grey #f)
(text b1 66 "1 kg" 'centre 'tiny)
(wv-spring 24 (- b2 17) 173 6)
(wv-block (- b2 17) 156 34 34 'grey #f)
(text b2 150 "4 kg" 'centre 'tiny)
(if (>= (said) 2)
  (begin
    (text 300 50 (string-append "cycles: " (fmt (floor (/ t T1)) 0)) 'right 'small)
    (text 300 140 (string-append "cycles: " (fmt (floor (/ t T2)) 0)) 'right 'small)))
(if (>= (said) 3)
  (begin
    (text 300 110 "T = 0.99 s" 'right 'small 'bold)
    (text 300 210 "T = 1.99 s" 'right 'small 'bold)
    (text 160 234 "4 times the mass: 2 times the period" 'centre 'small 'bold)))
```

---

## A stiffer spring: faster

Now keep the mass at 1 kilogram and change the spring. The spring
constant, k, says how hard it pulls for each meter of stretch, in
newtons per meter.

The lower spring has k equal to 40. That is four times as stiff as the
upper one, at 10.

A stiffer spring pulls harder, so the block is pulled back sooner. Four
times the stiffness halves the period.

```figure
(define T1 (* 2 pi (sqrt (/ 1 10))))
(define T2 (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 24 56 90) (wv-surface 24 312 90 #f)
  (wv-wall 24 156 190) (wv-surface 24 312 190 #f))
(define t (seconds))
(define b1 (+ 150 (* 36 (cos (/ (* 2 pi t) T1)))))
(define b2 (+ 150 (* 36 (cos (/ (* 2 pi t) T2)))))
(wv-spring 24 (- b1 11) 79 3)
(wv-block (- b1 11) 68 22 22 'grey #f)
(text b1 62 "1 kg" 'centre 'tiny)
(wv-spring 24 (- b2 11) 179 9)
(wv-block (- b2 11) 168 22 22 'grey #f)
(text b2 162 "1 kg" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (text 300 48 "k = 10 N/m" 'right 'small)
    (text 300 148 "k = 40 N/m" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 300 110 "T = 1.99 s" 'right 'small 'bold)
    (text 300 210 "T = 0.99 s" 'right 'small 'bold)
    (text 160 234 "4 times as stiff: half the period" 'centre 'small 'bold)))
```

---

## How far it swings does not matter

Here is something surprising. These two blocks are the same, on the
same springs. But one swings four times as far as the other.

Watch them turn around. They reach their ends at exactly the same
moments.

The far-swinging block has farther to go. But its spring is stretched
more, so it pulls harder, and the block moves faster. The two effects
cancel exactly.

That is what makes a spring a good clock. As the swing dies away, the
period stays the same.

```figure
(define T 1.8)
(still
  (wv-wall 24 56 90) (wv-surface 24 312 90 #f)
  (wv-wall 24 156 190) (wv-surface 24 312 190 #f)
  (line 150 40 150 194 'grey 1))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define ph (/ (modulo t T) T))
(define b1 (+ 150 (* 10 c)))
(define b2 (+ 150 (* 40 c)))
(wv-spring 24 (- b1 11) 79 6)
(wv-block (- b1 11) 68 22 22 'grey #f)
(wv-spring 24 (- b2 11) 179 6)
(wv-block (- b2 11) 168 22 22 'grey #f)
(text 300 50 "a small swing" 'right 'small)
(text 300 150 "4 times as far" 'right 'small)
(if (and (>= (said) 1) (or (< ph 0.06) (> ph 0.94) (< (abs (- ph 0.5)) 0.06)))
  (begin
    (text 250 80 "turn" 'small 'bold)
    (text 250 180 "turn" 'small 'bold)))
(if (>= (said) 2) (text 160 218 "more stretch, more pull, faster" 'centre 'small))
(if (>= (said) 3) (text 160 234 "the same period at any amplitude" 'centre 'small 'bold))
```

---

## Where the 2 pi comes from

There is a beautiful way to see this motion. Imagine a point going
round a circle at a steady speed. Look at it from the side, so that you
see only its shadow on a line.

The shadow slides back and forth. It is fastest in the middle, and it
slows to a stop at each end: exactly like the block.

One full turn of the circle is one full cycle of the block. A full turn
is 2 pi radians, and that is where the 2 pi in the formula comes from.

```figure
(define T 3.0)
(still
  (ring 160 70 50 'ink 1)
  (wv-wall 40 140 180)
  (wv-surface 40 300 180 #f))
(define a (/ (* 2 pi (seconds)) T))
(define px (+ 160 (* 50 (cos a))))
(define py (- 70 (* 50 (sin a))))
(circle px py 3.5 'warm)
(line 160 70 px py 'ink 1)
(line px py px 156 'grey 1)
(wv-spring 40 (- px 12) 168 7)
(wv-block (- px 12) 156 24 24 'grey #f)
(if (>= (said) 1)
  (begin
    (line 110 198 210 198 'ink 1)
    (dot px 198 'warm)
    (text 160 212 "the shadow" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 220 26 "1 turn = 2 pi" 'small 'bold)
    (text 220 40 "= 1 cycle" 'small)
    (text 160 232 (string-append "turns: " (fmt (floor (/ (seconds) T)) 0)) 'centre 'small)))
```

---

## Square roots

Put the pieces together. The period grows with the mass, but only as
its square root. And it shrinks as the stiffness grows, also by a
square root.

One times the mass, one times the period. Four times the mass, twice
the period. Nine times the mass, three times the period.

Turned over, the same holds for k. Four times the stiffness gives half
the period. Nine times gives a third.

```figure
(define (row i m p)
  (let ((y (+ 60 (* i 50))))
    (for-range 0 m
      (lambda (j) (rect (+ 40 (* 14 (modulo j 5))) (+ y (* 14 (floor (/ j 5))) -8) 10 10 'grey)))
    (text 125 (+ y 6) (string-append "x " (fmt m 0)) 'small)
    (rect 170 (- y 4) (* 30 p) 12 'grey)
    (frame 170 (- y 4) (* 30 p) 12 'ink 1)
    (text (+ 178 (* 30 p)) (+ y 6) (string-append "x " (fmt p 0)) 'small)))
(still
  (text 80 30 "mass" 'centre 'body 'bold)
  (text 215 30 "period" 'centre 'body 'bold))
(row 0 1 1)
(if (>= (said) 1) (begin (row 1 4 2) (row 2 9 3)))
(if (>= (said) 2) (text 160 222 "k: 4 times gives 1/2, 9 times gives 1/3" 'centre 'small 'bold))
```

---

## The formula

All of this fits in one line: $T = 2 pi sqrt(m/k)$.

```say
(say "All of this fits in one line: T equals two pi times the square root of m over k.")
```

m is in kilograms, k is in newtons per meter, and T comes out in
seconds.

Check the units. A newton is a kilogram meter per second squared. So
kilograms divided by newtons per meter leaves seconds squared. Its
square root is seconds.

And notice what is not in the formula: how far it swings, and gravity.
Neither one changes the period.

```figure
(math 160 60 "T = 2 pi sqrt(m/k)" 28)
(if (>= (said) 1) (text 160 115 "m in kg     k in N/m     T in s" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 145 "N = kg m/s^2" 'centre 'small)
    (text 160 162 "kg / (N/m) = kg / (kg/s^2) = s^2" 'centre 'small)
    (text 160 180 "sqrt(s^2) = s" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 220 "no amplitude, no g" 'centre 'body 'bold))
```

---

## An example, slowly

A block of half a kilogram is on a spring with k equal to 50 newtons
per meter. How long is one cycle?

First, m over k. 0.5 divided by 50 is 0.01.

The square root of 0.01 is 0.1.

Times 2 pi, about 6.28, gives 0.63 seconds.

A common slip is to divide k by m instead. That gives about 63
seconds, far too slow. A heavier block should be slower, so m goes on
top.

Does 0.63 seconds make sense? Here it is, in real time.

```figure
(define T (* 2 pi (sqrt (/ 0.5 50))))
(define t (seconds))
(define x (* 30 (cos (/ (* 2 pi t) T))))
(text 20 30 "m = 0.5 kg, k = 50 N/m" 'body)
(if (>= (said) 1) (text 20 54 "m/k = 0.5/50 = 0.01" 'body))
(if (>= (said) 2) (text 20 78 "sqrt(0.01) = 0.1" 'body))
(if (>= (said) 3) (text 20 102 "T = 2 pi x 0.1 = 0.63 s" 'body 'bold))
(if (>= (said) 4) (text 20 126 "not k/m: that gives 63 s" 'body))
(if (>= (said) 5)
  (begin
    (wv-wall 24 166 200)
    (wv-surface 24 312 200 #f)
    (wv-spring 24 (- (+ 170 x) 11) 189 7)
    (wv-block (- (+ 170 x) 11) 178 22 22 'grey #f)
    (text 300 160 "T = 0.63 s" 'right 'small 'bold)))
```

---

## Back to Skylab

Now turn the formula around. Square both sides and solve for the mass:
$m = k T^2 / (4 pi^2)$.

```say
(say "Now turn the formula around. Square both sides and solve for the mass: m equals k times T squared, over four pi squared.")
```

The chair's spring constant is known. So timing a few swings gives the
mass. No gravity is needed at all.

Say k were 600 newtons per meter, and one whole cycle took 2 seconds. The
mass would be 600 times 4, over about 39.5. That is about 61
kilograms: the astronaut and the moving part of the chair together.

```figure
(still (math 160 36 "m = k T^2 / (4 pi^2)" 24))
(define t (seconds))
(define cx (+ 160 (* 22 (cos (/ (* 2 pi t) 2.0)))))
(if (>= (said) 1)
  (begin
    (wv-wall 80 92 150)
    (wv-surface 80 250 150 #f)
    (wv-spring 80 (- cx 18) 141 5)
    (wv-block (- cx 18) 132 36 18 'grey #f)
    (rect (- cx 18) 124 36 8 'grey)
    (rect (+ cx 12) 90 6 34 'grey)
    (circle (- cx 2) 96 6 'ink)
    (line (- cx 2) 102 (- cx 2) 122 'ink 2)
    (line (- cx 2) 122 (- cx 16) 122 'ink 2)
    (line (- cx 2) 110 (- cx 14) 116 'ink 1.5)
    (text 300 100 "time it" 'right 'small)
    (text 300 114 (string-append "swings: " (fmt (floor (/ t 2.0)) 0)) 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 160 190 "say k = 600 N/m and T = 2.0 s" 'centre 'small)
    (text 160 212 "m = 600 x 4 / 39.5 = about 61 kg" 'centre 'body 'bold)))
```

---

## Everywhere

Masses on springs are everywhere. A car's body rests on springs. Say
1,000 kilograms sits on springs with a total k of 40,000 newtons per
meter. It bounces with a period of about one second.

That is why a car with worn shock absorbers, the parts that stop the
bouncing, keeps bobbing up and down after a bump, about once a second
for a car like this one.

Next, the practice: you will explain the Skylab chair yourself.

```figure
(define T (* 2 pi (sqrt (/ 1000 40000))))
(define (vspring x y0 y1)
  (let ((d (/ (- y1 y0) 6)))
    (path (list x y0 (- x 6) (+ y0 d) (+ x 6) (+ y0 (* 2 d)) (- x 6) (+ y0 (* 3 d))
                (+ x 6) (+ y0 (* 4 d)) (- x 6) (+ y0 (* 5 d)) x y1) 'ink 1.5)))
(still
  (wv-surface 30 300 190 #f)
  (ring 100 176 14 'ink 2)
  (ring 220 176 14 'ink 2)
  (text 160 222 "1,000 kg on springs, k = 40,000 N/m in all: T = 0.99 s" 'centre 'tiny))
(define t (seconds))
(define A (if (>= (said) 1) (* 10 (exp (* -0.1 (modulo t 12)))) 10))
(define top (+ 70 (* A (cos (/ (* 2 pi t) T)))))
(vspring 100 (+ top 40) 162)
(vspring 220 (+ top 40) 162)
(rect 60 top 200 40 'grey)
(frame 60 top 200 40 'ink 1.5)
(frame 110 (- top 26) 100 26 'ink 1.5)
(if (>= (said) 1) (text 160 28 "worn shock absorbers: it keeps bobbing" 'centre 'small))
```

---

## In short

A mass on a spring repeats with a period T equal to 2 pi times the
square root of m over k.

More mass makes it slower. A stiffer spring makes it faster. Each works
through a square root.

And how far it swings makes no difference.

```figure
(still
  (math 160 50 "T = 2 pi sqrt(m/k)" 28)
  (wv-wall 24 196 230)
  (wv-surface 24 312 230 #f))
(define t (seconds))
(define bx (+ 170 (* 24 (cos (/ (* 2 pi t) 1.4)))))
(if (>= (said) 1)
  (begin
    (text 160 110 "more mass: slower" 'centre 'body)
    (text 160 132 "stiffer spring: faster" 'centre 'body)
    (text 160 154 "each by a square root" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "amplitude: no effect" 'centre 'body 'bold))
(wv-spring 24 (- bx 8) 222 6)
(wv-block (- bx 8) 214 16 16 'grey #f)
```

```sources
(source "NASA, Skylab experiment M172, Body Mass Measurement (1973)")
```
