# Energy in oscillations

```lesson
(objective "Follow kinetic and potential energy through one swing, and find the greatest speed from the amplitude.")
(standards "HS-PS3-1")
(minutes 25)
```

You learn how energy passes back and forth in an oscillation, and how
to find the greatest speed from it.

A block on a smooth track, joined to a spring, has two kinds of energy:
kinetic energy $1/2 m v^2$ and the spring's elastic potential energy
$1/2 k x^2$. With no friction, their sum stays the same:

- At each end, the block stops: all the energy is in the spring, $1/2 k A^2$.
- At equilibrium, the spring is relaxed: all the energy is kinetic, and the block moves fastest.

```sources
(source "OpenStax, College Physics 2e (2022), section 16.5, Energy and the Simple Harmonic Oscillator")
```

```check
(choice
  (ask "A block on a spring passes through its equilibrium position. Where is its energy?")
  (right "All kinetic: the spring is relaxed and the block is at its fastest")
  (wrong "All in the spring, because the block is at the middle"
    "At equilibrium x = 0, so the spring stores 1/2 k (0)^2 = 0. All the energy is in the motion.")
  (wrong "There is none: the force is zero there"
    "The force is zero at equilibrium, but the block is moving fastest. Its energy is all kinetic.")
  (hint "What is x at equilibrium? What is v?"))
```

---

## Watching the energy

A 1.0 kg block on a spring with $k = 40$ N/m. Change the amplitude.
The bars show the energy now, in millijoules (mJ, thousandths of a
joule); the graph shows it over time.

```figure
(define A (slider 'A 0.04 0.12 0.10 "Amplitude (m)" 0.02))
(define E (* 0.5 40 A A 1000))
(define T (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (graph 40 100 140 95 0 1 0 300)
  (graph-axes 0.5 100 "" "mJ")
  (text 180 210 "t (s)" 'right 'tiny)
  (plot (lambda (s) (* E (expt (sin (/ (* 2 pi s) T)) 2))) 'cool 1.5)
  (plot (lambda (s) (* E (expt (cos (/ (* 2 pi s) T)) 2))) 'warm 1.5)
  (text 110 92 "KE dashed, PE solid" 'centre 'tiny))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define x (* A c))
(define pe (* E c c))
(define bx (+ 145 (* 400 x)))
(graph 40 100 140 95 0 1 0 300)
(wv-spring 20 bx 50 6)
(wv-block bx 40 30 30 'grey #f)
(plot-point (modulo t T) pe 'warm)
(wv-bars 196 200 100 300 (list (list "KE" (- E pe) 'cool) (list "PE" pe 'warm) (list "total" E 'grey)))
(caption "Real time. No friction.")
```

```check
(number
  (ask "Set the amplitude to 0.10 m. What is the total energy, in millijoules?")
  (answer 200) (unit "mJ") (from "1/2 * 40 * 0.10^2 * 1000")
  (wrong-if 400 "That is k A^2, without the 1/2. 1/2 * 40 * 0.010 = 0.20 J = 200 mJ.")
  (wrong-if 0.2 "0.20 is right in joules. The question asks for millijoules: 1 J = 1,000 mJ.")
  (hint "Total energy = 1/2 k A^2, all in the spring at the end."))
```

---

## The greatest speed

The energy at an end, all in the spring, equals the energy at the
middle, all kinetic:

$$ 1/2 k A^2 = 1/2 m v_m^2 $$

so the greatest speed is $v_m = A sqrt(k/m)$.

For a pendulum, the same idea uses gravity: the bob at the end of its
swing is a height $h$ above the lowest point, so $v_m = sqrt(2 g h)$.

```check
(number
  (ask "A 1.0 kg block on a spring with k = 40 N/m has an amplitude of 0.10 m. What is its greatest speed, to the nearest hundredth of a m/s?")
  (answer 0.63) (within 0.005) (unit "m/s") (from "0.10 * sqrt(40/1.0)")
  (wrong-if 4 "That is k A / m, the greatest acceleration. Set the energies equal: v = A sqrt(k/m).")
  (wrong-if 0.02 "That uses sqrt(m/k). Solve 1/2 k A^2 = 1/2 m v^2 for v: v = A sqrt(k/m).")
  (hint "v_m = A sqrt(k/m).")
  (hint "sqrt(40) is about 6.32."))
```

---

## Worked example

```example
(example
  (problem "A pendulum's bob is let go 5.0 cm above its lowest point. How fast is it moving at the bottom?")
  (step "All the potential energy m g h becomes kinetic energy 1/2 m v^2; the mass cancels.")
  (step "v = sqrt(2 g h) = sqrt(2 * 9.8 * 0.050) = sqrt(0.98).")
  (step "v = 0.99 m/s.")
  (answer "about 0.99 m/s"))
```

```example
(example
  (problem "A 0.50 kg block on a spring with k = 200 N/m is pulled 0.050 m from equilibrium and let go. What is its greatest speed?")
  (step "v_m = A sqrt(k/m) = 0.050 * sqrt(200 / 0.50) = 0.050 * sqrt(400).")
  (step (number (ask "v_m, in m/s?") (answer 1) (unit "m/s") (from "0.050 * sqrt(200/0.50)")
    (wrong-if 20 "sqrt(400) = 20. Now multiply by the amplitude, 0.050 m.")
    (hint "0.050 * 20.")))
  (answer "1.0 m/s"))
```

---

## Practice

```check
(number
  (ask "A block on a spring stores 0.36 J at each end of its swing. Its mass is 2.0 kg. What is its greatest speed, in m/s?")
  (answer 0.6) (unit "m/s") (from "sqrt(2 * 0.36 / 2.0)")
  (wrong-if 0.36 "0.36 is v^2. Take the square root.")
  (wrong-if 0.18 "That is the energy divided by the mass. Solve 0.36 = 1/2 * 2.0 * v^2 for v.")
  (hint "0.36 = 1/2 * 2.0 * v^2."))
```

```check
(choice
  (ask "You double the amplitude of a block on a spring. What happens to its greatest speed?")
  (right "It doubles" (true "2 * 1 = 2"))
  (wrong "It becomes 4 times as large"
    "The energy becomes 4 times as large, but speed grows with the square root of the energy: sqrt(4) = 2.")
  (wrong "It stays the same, because the period stays the same"
    "The period stays the same, but the block covers twice the distance in that time, so it must move twice as fast.")
  (hint "v_m = A sqrt(k/m)."))
```

So: in an oscillation, energy passes between kinetic and potential, its
total stays $1/2 k A^2$, and the greatest speed is $A sqrt(k/m)$.

# Lecture

## Where does the motion go?

A block on a spring speeds up, slows down, stops, and speeds up again.
Its motion seems to come and go.

But with no friction, nothing is lost. The energy only moves: from the block into the
spring, and back again. In this lecture, you will follow it.

```figure
(define T (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (line 160 14 160 74 'grey 1))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define pe (* 200 c c))
(define bx (+ 145 (* 40 c)))
(wv-spring 20 bx 55 6)
(wv-block bx 40 30 30 'grey #f)
(if (>= (said) 1)
  (wv-bars 110 200 100 300 (list (list "KE" (- 200 pe) 'cool) (list "PE" pe 'warm) (list "total" 200 'grey))))
```

---

## Two kinds of energy

The moving block has kinetic energy, one half m v squared. The faster
it moves, the more it has.

The spring, stretched or squeezed by a distance x, stores elastic
potential energy: one half k x squared.

With no friction, the sum of the two stays the same, all the way
through the motion. Only the share changes.

```figure
(define T (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (line 160 14 160 74 'grey 1)
  (text 232 196 "mJ" 'small))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define s (sin (/ (* 2 pi t) T)))
(define pe (* 200 c c))
(define ke (- 200 pe))
(define bx (+ 145 (* 40 c)))
(wv-spring 20 bx 55 6)
(wv-block bx 40 30 30 'grey #f)
(if (> (abs s) 0.1) (arrow (+ bx 15) 90 (- (+ bx 15) (* 40 s)) 90 'cool 2))
(text 30 94 "v" 'tiny)
(wv-bars 110 200 100 300
  (if (= (said) 0) (list (list "KE" ke 'cool))
      (if (= (said) 1) (list (list "KE" ke 'cool) (list "PE" pe 'warm))
          (list (list "KE" ke 'cool) (list "PE" pe 'warm) (list "total" 200 'grey)))))
(caption "1.0 kg, k = 40 N/m, amplitude 0.10 m. Real time.")
```

---

## At the ends

At each end of the swing, the block stops for an instant. Its kinetic
energy is zero.

There the spring is stretched or squeezed the most, by the amplitude,
A. So all the energy is in the spring: $1/2 k A^2$.

```say
(say "There the spring is stretched or squeezed the most, by the amplitude, A. So all the energy is in the spring: one half k A squared.")
```

That is the total energy of the whole oscillation. Pull the block
farther before you let go, and you store more.

```figure
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (line 160 14 160 74 'grey 1)
  (wv-spring 20 185 55 6)
  (wv-block 185 40 30 30 'grey #f)
  (text 200 34 "v = 0" 'centre 'tiny)
  (wv-bars 40 200 100 300 (list (list "KE" 0 'cool) (list "PE" 200 'warm) (list "total" 200 'grey))))
(if (>= (said) 1)
  (begin
    (arrow 160 86 200 86 'warm 1.5)
    (text 180 100 "A" 'centre 'small 'bold)
    (math 245 150 "1/2 k A^2")))
(if (>= (said) 2) (text 245 185 "the total energy" 'centre 'small 'bold))
```

---

## At the middle

At equilibrium, the spring is neither stretched nor squeezed. It stores
nothing.

So all the energy is kinetic, and the block moves fastest here.

A common mistake is to think there is no energy in the middle, because
the force there is zero. The force is zero, but the block is moving
fastest. All its energy is in its motion.

```figure
(define T (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (line 160 14 160 74 'grey 1))
(define t (/ (seconds) 4))
(define c (cos (/ (* 2 pi t) T)))
(define pe (* 200 c c))
(define bx (+ 145 (* 40 c)))
(wv-spring 20 bx 55 6)
(wv-block bx 40 30 30 'grey #f)
(wv-bars 40 200 100 300 (list (list "KE" (- 200 pe) 'cool) (list "PE" pe 'warm) (list "total" 200 'grey)))
(if (and (>= (said) 1) (< (abs c) 0.2)) (text 240 140 "middle: all KE" 'centre 'body 'bold))
(if (>= (said) 2) (text 240 170 "force 0, speed greatest" 'centre 'small))
(caption "Slowed down 4 times.")
```

---

## Watching it swap

Here is the whole story, in real time. The bars show the energy now.
The graph shows it over time: kinetic energy dashed, potential energy
solid.

The two curves rise and fall in turn. Where one is high, the other is
low. Their sum, the total, never changes.

Each curve peaks twice in every cycle. The energy flows from the spring
to the block and back again, twice each period.

```figure
(define E 200)
(define T (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (graph 40 100 140 95 0 1 0 300)
  (graph-axes 0.5 100 "" "mJ")
  (text 180 210 "t (s)" 'right 'tiny)
  (plot (lambda (s) (* E (expt (sin (/ (* 2 pi s) T)) 2))) 'cool 1.5)
  (plot (lambda (s) (* E (expt (cos (/ (* 2 pi s) T)) 2))) 'warm 1.5)
  (text 110 92 "KE dashed, PE solid" 'centre 'tiny))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define pe (* E c c))
(define bx (+ 145 (* 40 c)))
(graph 40 100 140 95 0 1 0 300)
(wv-spring 20 bx 50 6)
(wv-block bx 40 30 30 'grey #f)
(plot-point (modulo t T) pe 'warm)
(wv-bars 196 200 100 300 (list (list "KE" (- E pe) 'cool) (list "PE" pe 'warm) (list "total" E 'grey)))
(if (>= (said) 1) (line (gx 0) (gy E) (gx 1) (gy E) 'grey 1))
(caption "Real time. No friction.")
```

---

## How much energy?

Let us put in numbers. A 1 kilogram block is on a spring with k equal
to 40 newtons per meter. It is pulled 0.1 meters from equilibrium.

The energy is one half, times 40, times 0.1 squared. That is 0.2
joules, or 200 millijoules. A millijoule is a thousandth of a joule.

Now watch the amplitude change. Twice the amplitude stores four times
the energy, because A is squared.

```figure
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (line 160 14 160 74 'grey 1))
(define t (seconds))
(define n (floor (/ (modulo t 9) 3)))
(define A (if (>= (said) 2) (if (= n 0) 0.04 (if (= n 1) 0.08 0.12)) 0.1))
(define E (* 0.5 40 A A 1000))
(define bx (+ 145 (* 400 A)))
(wv-spring 20 bx 55 6)
(wv-block bx 40 30 30 'grey #f)
(arrow 160 86 (+ 160 (* 400 A)) 86 'warm 1.5)
(text 160 100 (string-append "A = " (fmt A 2) " m") 'small)
(wv-bars 40 210 100 300 (list (list "PE" E 'warm)))
(if (>= (said) 1)
  (text 200 150 (string-append "1/2 x 40 x " (fmt A 2) "^2 = " (fmt E 0) " mJ") 'centre 'small 'bold))
(if (>= (said) 2) (text 200 180 "A twice as large: E 4 times" 'centre 'small))
```

---

## The greatest speed

The energy at an end, all in the spring, equals the energy in the
middle, all kinetic: $1/2 k A^2 = 1/2 m v_m^2$.

```say
(say "The energy at an end, all in the spring, equals the energy in the middle, all kinetic. One half k A squared equals one half m v m squared.")
```

Here v m, with a small m, stands for the greatest speed. Cancel the
halves, and solve for it: $v_m = A sqrt(k/m)$.

```say
(say "Here v m, with a small m, stands for the greatest speed. Cancel the halves, and solve for it. v m equals A times the square root of k over m.")
```

For our block, that is 0.1 times the square root of 40. The square root
of 40 is about 6.32, so the greatest speed is about 0.63 meters per
second.

```figure
(define T (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 20 170 210)
  (wv-surface 20 300 210 #f)
  (math 160 40 "1/2 k A^2 = 1/2 m v_m^2"))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define s (sin (/ (* 2 pi t) T)))
(define bx (+ 145 (* 40 c)))
(wv-spring 20 bx 195 6)
(wv-block bx 180 30 30 'grey #f)
(if (> (abs s) 0.1) (arrow (+ bx 15) 165 (- (+ bx 15) (* 40 s)) 165 'cool 2))
(if (>= (said) 1) (math 160 85 "v_m = A sqrt(k/m)"))
(if (>= (said) 2) (text 160 130 "0.1 x sqrt(40) = 0.63 m/s" 'centre 'body 'bold))
```

---

## Twice as far, twice as fast

Double the amplitude, and the energy becomes four times as large. Does
the greatest speed become four times as large too?

No. Speed grows with the square root of the energy. The square root of
4 is 2, so the greatest speed doubles.

Here is another way to see it. The period stays the same. But the block
now covers twice the distance in that time, so it must move twice as
fast.

```figure
(define T 1.6)
(still
  (wv-wall 24 46 80) (wv-surface 24 312 80 #f)
  (wv-wall 24 146 180) (wv-surface 24 312 180 #f)
  (line 150 30 150 184 'grey 1)
  (text 300 40 "A" 'right 'small 'bold)
  (text 300 140 "2 A" 'right 'small 'bold))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define s (sin (/ (* 2 pi t) T)))
(define b1 (+ 150 (* 20 c)))
(define b2 (+ 150 (* 40 c)))
(wv-spring 24 (- b1 11) 69 6)
(wv-block (- b1 11) 58 22 22 'grey #f)
(wv-spring 24 (- b2 11) 169 6)
(wv-block (- b2 11) 158 22 22 'grey #f)
(if (> (abs s) 0.1)
  (begin
    (arrow b1 96 (- b1 (* 25 s)) 96 'cool 2)
    (arrow b2 196 (- b2 (* 50 s)) 196 'cool 2)))
(if (>= (said) 1) (text 160 220 "2 A: energy x 4, greatest speed x 2" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 235 "the same period, twice the distance" 'centre 'small))
```

---

## A pendulum, the same way

A pendulum trades energy too, with gravity in place of the spring. At
the end of its swing, the bob is a height h above its lowest point. It
stops there, so its energy is all potential: m g h.

At the bottom, it is all kinetic. Set m g h equal to one half m v
squared. The mass cancels, and $v_m = sqrt(2 g h)$.

```say
(say "At the bottom, it is all kinetic. Set m g h equal to one half m v squared. The mass cancels, and v m equals the square root of two g h.")
```

Let a bob go 5 centimeters above its lowest point. 2 times 9.8 times
0.05 is 0.98. Its square root is about 0.99. So the bob passes the
bottom at about 1 meter per second, whatever its mass.

```figure
(still
  (wv-surface 60 160 20 #t)
  (line 20 170 190 170 'grey 1)
  (line 20 150 190 150 'grey 1)
  (text 26 164 "h" 'small 'bold))
(define t (seconds))
(define a (wv-swing 30 2 t))
(define f (/ (- 1 (cos (deg->rad a))) (- 1 (cos (deg->rad 30)))))
(define pe (* 490 f))
(wv-pendulum 110 20 150 a 9 'warm)
(wv-bars 210 200 100 500 (list (list "KE" (- 490 pe) 'cool) (list "PE" pe 'warm)))
(if (>= (said) 1) (math 250 50 "v_m = sqrt(2 g h)"))
(if (>= (said) 2) (text 250 80 "h = 5 cm: 0.99 m/s" 'centre 'small 'bold))
(caption "A 1 kg bob let go 5 cm up; energy in mJ. Drawn larger.")
```

---

## An example, slowly

Here is one more, worked slowly. A 2 kilogram block on a spring stores
0.36 joules at each end of its swing. What is its greatest speed?

In the middle, all 0.36 joules is kinetic. So 0.36 equals one half,
times 2, times v squared. One half times 2 is 1, so that is just v
squared.

So v squared is 0.36. Don't stop there: 0.36 is not the speed. Take the
square root. The greatest speed is 0.6 meters per second.

```figure
(define T (* 2 pi (sqrt (/ 2 200))))
(still
  (wv-wall 20 170 210)
  (wv-surface 20 300 210 #f))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define bx (+ 145 (* 30 c)))
(wv-spring 20 bx 195 6)
(wv-block bx 180 30 30 'grey #f)
(text 20 34 "2.0 kg, 0.36 J at each end" 'body)
(if (>= (said) 1) (text 20 64 "0.36 = 1/2 x 2.0 x v^2 = v^2" 'body))
(if (>= (said) 2)
  (begin
    (text 20 94 "v = sqrt(0.36) = 0.6 m/s" 'body 'bold)
    (text 20 120 "not 0.36: take the square root" 'small)))
```

---

## In short

In an oscillation, energy passes back and forth between kinetic and
potential, twice in every cycle.

With no friction, the total stays the same: one half k A squared for a
spring. At the ends it is all potential. In the middle it is all
kinetic.

Setting the two equal gives the greatest speed: A times the square root
of k over m for a spring, and the square root of 2 g h for a pendulum.

```figure
(define T (* 2 pi (sqrt (/ 1 40))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (line 160 14 160 74 'grey 1))
(define t (seconds))
(define c (cos (/ (* 2 pi t) T)))
(define pe (* 200 c c))
(define bx (+ 145 (* 40 c)))
(wv-spring 20 bx 55 6)
(wv-block bx 40 30 30 'grey #f)
(wv-bars 30 200 100 300 (list (list "KE" (- 200 pe) 'cool) (list "PE" pe 'warm) (list "total" 200 'grey)))
(if (>= (said) 1) (math 230 120 "E = 1/2 k A^2"))
(if (>= (said) 2)
  (begin
    (math 230 160 "v_m = A sqrt(k/m)")
    (math 230 200 "v_m = sqrt(2 g h)")))
```
