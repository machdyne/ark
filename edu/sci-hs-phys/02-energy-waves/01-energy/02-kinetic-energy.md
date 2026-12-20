# Kinetic energy

```lesson
(objective "Compute kinetic energy as KE = 1/2 m v^2, and predict how it changes when the speed doubles.")
(standards "HS-PS3-1" "HS-PS3-2")
(minutes 20)
(keywords "kinetic energy")
```

You learn to compute the energy an object has because it moves, and to
predict what happens to it when the speed doubles.

A moving object can do work: a rolling ball pushes a pin over, a moving
hammer drives a nail. The energy an object has because of its motion is
its **kinetic energy**:

$$ KE = 1/2 m v^2 $$

with the mass $m$ in kilograms and the speed $v$ in meters per second.
The answer is in joules, since $1 kg * m^2/s^2 = 1 J$.

```sources
(source "OpenStax, College Physics 2e (2022), section 7.2, Kinetic Energy and the Work-Energy Theorem")
```

```check
(number
  (ask "A 2.0 kg ball rolls at 3.0 m/s. What is its kinetic energy?")
  (answer 9) (unit "J") (from "1/2 * 2.0 * 3.0^2")
  (wrong-if 3 "That is 1/2 m v, without squaring the speed. The speed is squared: 3.0^2 = 9.")
  (wrong-if 18 "That is m v^2 without the 1/2. KE = 1/2 m v^2.")
  (wrong-if 6 "That is m times v. Kinetic energy grows with the square of the speed: 1/2 * 2.0 * 3.0^2.")
  (hint "Square the speed first: 3.0^2 = 9.")
  (hint "Then 1/2 * 2.0 * 9."))
```

---

## Speed counts twice

Because the speed is squared, it matters more than the mass. Move the
sliders. The curve is the kinetic energy of the car at every speed; the
dot is the speed you chose.

```figure
(define m (slider 'mass 500 2000 1000 "Mass (kg)" 250))
(define v (slider 'speed 0 30 10 "Speed (m/s)" 1))
(define ke (* 0.5 m v v))
(graph 60 30 230 150 0 30 0 900)
(graph-axes 10 300 "v (m/s)" "KE (kJ)")
(plot (lambda (s) (/ (* 0.5 m s s) 1000)) 'ink 1.5)
(plot-point v (/ ke 1000) 'warm)
(text 160 222 (string-append "KE = " (fmt (/ ke 1000) 1) " kJ = " (fmt ke 0) " J") 'centre 'small 'bold)
```

A kilojoule (kJ) is 1,000 J. Try 10 m/s, then 20 m/s: the speed
doubles, and the kinetic energy becomes 4 times as large.

```check
(choice
  (ask "A bicycle's speed doubles. What happens to its kinetic energy?")
  (right "It becomes 4 times as large" (true "(2)^2 = 4"))
  (wrong "It doubles" (false "(2)^2 = 2")
    "That would be true if KE grew with v. It grows with v^2, so twice the speed gives 2^2 = 4 times the energy.")
  (wrong "It stays the same"
    "The bicycle's mass is the same, but its speed is not. Kinetic energy depends on the speed, squared.")
  (hint "KE has v^2 in it. What is 2^2?"))
```

---

## Mass counts once

The mass is not squared. Twice the mass at the same speed has twice the
kinetic energy. A loaded truck at highway speed has far more kinetic
energy than a car at the same speed, because its mass is many times
larger.

Kinetic energy is a scalar: it has no direction, and it is never
negative, since $v^2$ is never negative.

```check
(choice
  (ask "Car A has twice the mass of car B. Car B goes twice as fast as car A. Which has more kinetic energy?")
  (right "Car B" (true "1/2 * 1 * 2^2 > 1/2 * 2 * 1^2"))
  (wrong "Car A"
    "Doubling the mass doubles KE, but doubling the speed makes it 4 times as large. Car B wins, 4 to 2.")
  (wrong "They are the same"
    "Mass and speed do not count the same way. The speed is squared, so car B's speed counts for 4 and car A's mass for only 2.")
  (hint "Try numbers: A has m = 2, v = 1. B has m = 1, v = 2."))
```

---

## Worked example

```example
(example
  (problem "A 1,000 kg car travels at 20 m/s (about 45 mph). What is its kinetic energy?")
  (step "Square the speed: 20^2 = 400 m²/s².")
  (step "KE = 1/2 * 1,000 * 400 = 200,000 J.")
  (answer "200,000 J, or 200 kJ"))
```

```example
(example
  (problem "The same 1,000 kg car slows to 10 m/s. What is its kinetic energy now?")
  (step "Square the speed: 10^2 = 100 m²/s².")
  (step (number (ask "KE, in joules?") (answer 50000) (unit "J") (from "1/2 * 1000 * 10^2")
    (wrong-if 100000 "That is half the speed, so you may have halved the energy. Half the speed gives (1/2)^2 = 1/4 of the energy: 200,000 / 4.")
    (hint "1/2 * 1,000 * 100.")))
  (answer "50,000 J: half the speed, a quarter of the energy"))
```

---

## Practice

```check
(number
  (ask "A 0.145 kg baseball is pitched at 40 m/s (about 90 mph). What is its kinetic energy, in joules?")
  (answer 116) (within 0.5) (unit "J") (from "1/2 * 0.145 * 40^2")
  (wrong-if 232 "That is m v^2 without the 1/2.")
  (wrong-if 2.9 "That is 1/2 m v, without squaring the speed. Square 40 first: 1,600.")
  (hint "40^2 = 1,600.")
  (hint "1/2 * 0.145 * 1,600."))
```

```check
(number
  (ask "A 4.0 kg cart has 72 J of kinetic energy. How fast is it moving, in m/s?")
  (answer 6) (unit "m/s") (from "sqrt(2 * 72 / 4.0)")
  (wrong-if 36 "36 is v^2. Take the square root to find v.")
  (wrong-if 18 "72 / 4.0 = 18 leaves out the 1/2 and the square. Solve 72 = 1/2 * 4.0 * v^2 for v.")
  (hint "Rearrange: v^2 = 2 KE / m.")
  (hint "v^2 = 2 * 72 / 4.0 = 36. Now take the square root."))
```

---

```check
(choice
  (ask "A runner speeds up from 3 m/s to 9 m/s. By what factor does the runner's kinetic energy grow?")
  (right "9 times" (true "(9/3)^2 = 9"))
  (wrong "3 times" (false "(9/3)^2 = 3")
    "The speed grows 3 times, but kinetic energy grows with the square of the speed: 3^2 = 9.")
  (wrong "6 times"
    "The speed went up by 6 m/s, but kinetic energy goes by the factor of the speed, squared: (9/3)^2.")
  (hint "The speed is multiplied by 9/3 = 3. Square that factor."))
```

So: $KE = 1/2 m v^2$, so twice the mass gives twice the kinetic energy,
and twice the speed gives 4 times as much.

# Lecture

## Energy of motion

A rolling bowling ball knocks over a pin. A swinging hammer drives a
nail. Moving things can do work.

So a moving object has energy, just because it moves. That is its
kinetic energy, from a Greek word for motion.

How much? It depends on the mass and on the speed, but not in the same
way.

```figure
(define t (mc-mod (seconds) 6))
(define bx (min 245 (+ 40 (* 80 t))))
(define hit (max 0 (- t 2.56)))
(define a (min 80 (* 120 hit)))
(still (wv-surface 20 300 180 #f))
(circle bx 166 14 'grey)
(ring bx 166 14 'ink 1.5)
(line 262 180 (+ 262 (* 40 (sin (deg->rad a)))) (- 180 (* 40 (cos (deg->rad a)))) 'ink 6)
(if (>= (said) 1) (text 160 50 "kinetic energy: energy of motion" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 80 "mass and speed: not the same way" 'centre 'small))
```

---

## Where it comes from

Where did that energy come from? Push a cart from rest with a steady
force F, until it reaches a speed v.

The work you did is F times d. By Newton's second law, F is m times a.
And a is v over the time it took, t.

The speed rose steadily from zero to v, so the average speed was half
of v. In the time t, the cart went half of v, times t.

Multiply: m v over t, times half v t. The t's cancel, and the work is
one half m v squared.

```figure
(define t (mc-mod (seconds) 5))
(define x (min 4 t))
(still (line 20 200 300 200 'ink 1.5))
(mc-cart (+ 40 (* 7 x x)) 200 'grey)
(text 24 36 "W = F d" 'body)
(if (>= (said) 1) (text 24 64 "F = m a = m v / t" 'body))
(if (>= (said) 2) (text 24 92 "d = (v / 2) t" 'body))
(if (>= (said) 3) (text 24 126 "W = (m v / t)(v t / 2) = 1/2 m v^2" 'small 'bold))
```

---

## The formula

So the kinetic energy is $KE = 1/2 m v^2$.

```say
(say "So the kinetic energy is: K E equals one half m v squared.")
```

The mass is in kilograms, the speed in meters per second. The unit is
a kilogram meter squared per second squared. That is a newton meter: a
joule.

Kinetic energy is the work it took to get the object moving. It is
also the work the object can do as it stops.

```figure
(math 160 60 "KE = 1/2 m v^2" 28)
(if (>= (said) 1)
  (begin
    (text 160 120 "kg m^2/s^2 = (kg m/s^2) m" 'centre 'small)
    (text 160 140 "= N m = J" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 184 "work to start it" 'centre 'body)
    (text 160 206 "= work it does as it stops" 'centre 'body)))
```

---

## Speed counts twice

The speed is squared, so it counts far more than the mass.

Here is a 1,000 kilogram car. At 10 meters per second it has 50
kilojoules. At 20, twice as fast, it has 200 kilojoules: four times as
much.

At 30, three times as fast, it has 450 kilojoules: nine times as much.
The curve bends up more and more steeply.

```figure
(still
  (graph 70 40 210 140 0 30 0 500)
  (graph-axes 10 250 "v (m/s)" "KE (kJ)")
  (plot (lambda (s) (* 0.5 s s)) 'ink 1.5))
(if (>= (said) 1)
  (begin
    (plot-point 10 50 'warm)
    (plot-point 20 200 'warm)
    (text 84 64 "x 2 speed: x 4" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (plot-point 30 450 'warm)
    (text 84 84 "x 3 speed: x 9" 'small 'bold)))
```

---

## Why speed limits

This is why speed matters so much on the road. To stop, the brakes
must do work that takes away all of the kinetic energy.

With the same braking force, the stopping distance grows like the
energy. Twice the speed: four times the distance.

Say a car can brake to a stop in 12 meters from 50 kilometers an hour.
From 100, it needs 48 meters. That is on top of the distance it covers
before the driver even reacts.

```figure
(define t (mc-mod (seconds) 10))
(define t1 (min t 4))
(define t2 (min t 8))
(define x1 (+ 50 (- (* 25 t1) (* 3.125 t1 t1))))
(define x2 (+ 50 (- (* 50 t2) (* 3.125 t2 t2))))
(still
  (line 20 100 300 100 'ink 1.5)
  (line 20 170 300 170 'ink 1.5)
  (line 50 104 50 112 'ink 1) (line 50 174 50 182 'ink 1))
(mc-cart x1 100 'cool)
(mc-cart x2 170 'warm)
(text 24 50 "v" 'small)
(text 24 120 "2 v" 'small)
(if (>= (said) 1)
  (begin
    (line 100 104 100 112 'ink 2)
    (text 100 126 "d" 'centre 'small)
    (line 250 174 250 182 'ink 2)
    (text 250 196 "4 d" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 214 "12 m from 50 km/h; 48 m from 100" 'centre 'small))
```

---

## Mass counts once

The mass is not squared. Twice the mass at the same speed has twice
the energy.

But masses can differ a lot. A 10,000 kilogram truck at 20 meters per
second has 2 million joules. That is ten times as much as a 1,000
kilogram car at the same speed.

So a loaded truck needs far more room, and stronger brakes, to stop.

```figure
(still (text 160 36 "at 20 m/s, in kJ" 'centre 'small))
(if (= (said) 0) (wv-bars 110 190 130 2000 '(("1 car" 200 grey) ("2 cars" 400 grey))))
(if (>= (said) 1) (wv-bars 110 190 130 2000 '(("car" 200 grey) ("truck" 2000 warm))))
(if (>= (said) 2) (text 300 120 "more to stop" 'right 'small 'bold))
```

---

## An example, slowly

A 60 kilogram runner moves at 5 meters per second. What is the
runner's kinetic energy?

Square the speed first: 5 squared is 25.

Then multiply by the mass, 60: that makes 1,500. Then take half: 750
joules.

Two slips are common. Forget to square, and you get 150. Forget the
half, and you get 1,500.

```figure
(text 24 36 "m = 60 kg, v = 5 m/s" 'body)
(if (>= (said) 1) (text 24 66 "v^2 = 25" 'body))
(if (>= (said) 2) (text 24 96 "1/2 x 60 x 25 = 750 J" 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 24 140 "not 1/2 x 60 x 5 = 150" 'small)
    (text 24 160 "not 60 x 25 = 1,500" 'small)))
```

---

## No direction

Kinetic energy has no direction. It is a scalar: a single number.

Two identical cars at the same speed, one going east and one going
west, have the same kinetic energy. And since v squared is never
negative, kinetic energy is never negative.

```figure
(define s (mc-mod (* 40 (seconds)) 200))
(still
  (line 20 100 300 100 'ink 1.5)
  (line 20 170 300 170 'ink 1.5))
(mc-cart (+ 60 s) 100 'grey)
(mc-cart (- 260 s) 170 'grey)
(if (>= (said) 1)
  (begin
    (text 160 50 "east: KE = 200 kJ" 'centre 'small)
    (text 160 130 "west: KE = 200 kJ" 'centre 'small)
    (text 160 210 "v^2 >= 0: KE >= 0" 'centre 'small 'bold)))
```

---

## In short

A moving object has kinetic energy, one half m v squared, in joules.

It is the work it took to start the object moving.

Twice the mass, twice the energy. Twice the speed, four times. Now you
practice.

```figure
(math 160 60 "KE = 1/2 m v^2" 28)
(if (>= (said) 1) (text 160 120 "= the work to start it" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 170 "2 m: 2 KE" 'centre 'body)
    (text 160 196 "2 v: 4 KE" 'centre 'body 'bold)))
```
