# The pendulum

```lesson
(objective "Use T = 2 pi sqrt(L/g) for small swings, and find from simulated data that the period does not depend on the mass.")
(standards "HSA-CED.A.4" "HSS-ID.B.6")
(minutes 25)
(keywords "simple pendulum")
```

You learn to predict a pendulum's period from its length, and to find
from data what does not matter.

A **simple pendulum** is a small, heavy bob hanging from a light string
or rod that does not stretch. Pull the bob aside and let go: gravity
gives a restoring force toward the lowest point, and the pendulum
oscillates. For small swings, up to about 15 degrees,

$$ T = 2 pi sqrt(L/g) $$

where $L$ is the length from the pivot to the center of the bob, and
$g = 9.8$ m/s^2. The mass of the bob is not in the formula.

```sources
(source "OpenStax, College Physics 2e (2022), section 16.4, The Simple Pendulum")
```

```check
(number
  (ask "A simple pendulum is 1.0 m long. What is its period, to the nearest hundredth of a second?")
  (answer 2.01) (within 0.005) (unit "s") (from "2 pi sqrt(1.0/9.8)")
  (wrong-if 0.32 "That is sqrt(L/g) without the 2 pi.")
  (wrong-if 19.67 "That uses g/L. A longer pendulum swings more slowly, so L goes on top.")
  (hint "L/g = 1.0/9.8 = 0.102.")
  (hint "2 pi sqrt(0.102)."))
```

---

## A pendulum to try

Change the length, the mass and the swing. The graph shows the period
against length, and the dot is your pendulum.

```figure
(define L (slider 'L 0.25 2 1 "Length (m)" 0.25))
(define m (slider 'm 0.1 1 0.5 "Mass (kg)" 0.1))
(define a0 (slider 'a 5 15 10 "Swing (deg)" 5))
(define T (* 2 pi (sqrt (/ L 9.8))))
(still
  (wv-surface 50 150 20 #t)
  (graph 200 40 105 130 0 2 0 3)
  (graph-axes 0.5 1 "L (m)" "T (s)")
  (plot (lambda (l) (* 2 pi (sqrt (/ l 9.8)))) 'ink 1.5)
  (plot-point L T 'warm)
  (text 250 210 (string-append "T = " (fmt T 2) " s") 'centre 'body 'bold))
(wv-pendulum 100 20 (* 85 L) (wv-swing a0 T (seconds)) (+ 4 (* 6 m)) 'warm)
(caption "Real time. Small swings, no air.")
```

```check
(choice
  (ask "Set the length to 1.0 m. Change the mass from 0.1 kg to 1.0 kg. What happens to the period?")
  (right "Nothing: it stays about 2.0 s")
  (wrong "It gets shorter, because heavy things fall faster"
    "With the air ignored, heavy and light things fall the same way. A heavier bob gets a larger pull, but it is harder to speed up by the same factor.")
  (wrong "It gets longer, because the bob is heavier to move"
    "It is harder to move, but gravity pulls it harder in proportion. The two cancel, so the mass drops out of the formula.")
  (hint "Is m in T = 2 pi sqrt(L/g)?"))
```

---

## Finding the law in data

A simulation timed pendulums. Look at what changes the period and
what does not.

| Length (m) | Mass (kg) | Period (s) |
|---|---|---|
| 0.25 | 0.20 | 1.00 |
| 0.50 | 0.20 | 1.42 |
| 1.00 | 0.20 | 2.01 |
| 2.00 | 0.20 | 2.84 |
| 1.00 | 0.50 | 2.01 |
| 1.00 | 1.00 | 2.01 |

Four times the length gives twice the period. So $T$ grows with
$sqrt(L)$, and $T^2 / L$ is the same for every row: about 4.0 s^2/m,
which is $4 pi^2 / g$.

```check
(number
  (ask "Using the pattern in the table, what period would a 4.00 m pendulum have, to the nearest hundredth of a second?")
  (answer 4.01) (within 0.01) (unit "s") (from "2 pi sqrt(4.00/9.8)")
  (wrong-if 8.04 "That makes the period grow in step with the length. From the table, 4 times the length gives only 2 times the period.")
  (hint "4.00 m is 4 times 1.00 m.")
  (hint "4 times the length, sqrt(4) = 2 times the period: 2 * 2.01."))
```

---

## Small swings only

The formula is for small swings. Larger swings take a little longer
than it says, so a pendulum clock keeps good time only if its swing
stays small and steady. Up to about 15 degrees, the formula is very
close.

```check
(choice
  (ask "A pendulum is pulled back 60 degrees and let go. How does its period compare with 2 pi sqrt(L/g)?")
  (right "It is a little longer")
  (wrong "It is exactly the same, since the amplitude never matters"
    "For a spring the amplitude does not matter. For a pendulum the formula holds only for small swings; large ones take longer.")
  (wrong "It is much shorter, because the bob moves faster"
    "The bob does move faster, but it also has much farther to go. Large swings take a little longer, not shorter.")
  (hint "The formula is true for swings up to about 15 degrees."))
```

---

## Worked example

```example
(example
  (problem "A pendulum clock needs a period of exactly 2.00 s. How long must its pendulum be?")
  (step "Square both sides: T^2 = 4 pi^2 L / g.")
  (step "L = g T^2 / (4 pi^2) = 9.8 * 4.00 / 39.48.")
  (step "L = 0.993 m, just under 1 m (about 3.3 ft).")
  (answer "about 0.99 m"))
```

```example
(example
  (problem "A playground swing is 2.5 m long. About what is its period for small swings?")
  (step "T = 2 pi sqrt(2.5 / 9.8) = 2 pi sqrt(0.255).")
  (step (number (ask "T, to the nearest tenth of a second?") (answer 3.2) (within 0.05) (unit "s") (from "2 pi sqrt(2.5/9.8)")
    (wrong-if 0.5 "That is sqrt(L/g) without the 2 pi.")
    (hint "sqrt(0.255) is about 0.505.")))
  (answer "about 3.2 s"))
```

---

## Practice

```check
(number
  (ask "On the Moon, g is about 1.6 m/s^2. What would the period of a 1.0 m pendulum be there, to the nearest tenth of a second?")
  (answer 5) (within 0.05) (unit "s") (from "2 pi sqrt(1.0/1.6)")
  (wrong-if 2 "That is the period on Earth. On the Moon g is smaller, so the pendulum swings more slowly.")
  (wrong-if 0.8 "That is sqrt(L/g) without the 2 pi. Multiply by 2 pi: the period on the Moon is longer than on Earth.")
  (hint "T = 2 pi sqrt(1.0/1.6)."))
```

```check
(choice
  (ask "To make a pendulum swing with half its period, what should you do to its length?")
  (right "Make it 1/4 as long" (true "sqrt(1/4) = 1/2"))
  (wrong "Make it half as long"
    "T grows with sqrt(L). Half the length gives sqrt(1/2), about 0.71 of the period, not half.")
  (wrong "Use a bob of half the mass"
    "The mass does not change the period. Only the length (and g) do.")
  (hint "Which L makes sqrt(L) half as big?"))
```

```sources
(source "NASA, Moon Fact Sheet (NSSDCA): surface gravity 1.62 m/s^2")
```

So: for small swings $T = 2 pi sqrt(L/g)$; the period grows with the
square root of the length and does not depend on the mass.

# Lecture

## A clock that swings

A pendulum clock keeps time with a swinging weight. Each swing takes
very nearly the same time, so counting swings measures time.

What sets that time? And what can you change to make a pendulum faster
or slower? That is what this lecture is about.

```figure
(still (wv-surface 110 210 20 #t))
(define t (seconds))
(wv-pendulum 160 20 150 (wv-swing 10 2 t) 10 'warm)
(text 160 215 (string-append "swings one way: " (fmt (floor t) 0) "   (1 s each)") 'centre 'small)
```

---

## A simple pendulum

A simple pendulum is a small, heavy bob hanging from a light string or
rod that does not stretch.

Its length, L, is measured from the pivot, where it hangs, to the
center of the bob.

Pull the bob aside and let go. It swings back and forth about its
lowest point.

```figure
(still (wv-surface 110 210 20 #t))
(define t (seconds))
(define a (if (>= (said) 2) (wv-swing 12 2.4 t) 0))
(wv-pendulum 160 20 150 a 10 'warm)
(if (< (said) 2)
  (begin
    (text 172 34 "pivot" 'small)
    (text 178 178 "bob" 'small)
    (text 152 100 "string" 'right 'small)))
(if (= (said) 1)
  (begin
    (line 205 20 205 170 'ink 1)
    (line 199 20 211 20 'ink 1)
    (line 199 170 211 170 'ink 1)
    (text 214 100 "L" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (line 160 186 160 198 'grey 1)
    (text 160 212 "lowest point" 'centre 'tiny)))
```

---

## Gravity pulls it back

Pull the bob aside. Gravity pulls it straight down. But the string
holds it on its arc, so only part of that pull can move it.

That part points along the arc, back toward the lowest point. It is a
restoring force.

The farther the bob is pulled aside, the bigger that part. For small
swings it grows very nearly in step with the distance, so the pendulum
moves in very nearly simple harmonic motion.

```figure
(still
  (wv-surface 110 210 20 #t)
  (line 160 20 160 190 'grey 1))
(define t (seconds))
(define a (wv-swing 25 3 t))
(define d (deg->rad a))
(define bx (+ 160 (* 150 (sin d))))
(define by (+ 20 (* 150 (cos d))))
(wv-pendulum 160 20 150 a 9 'warm)
(arrow bx by bx (+ by 40) 'ink 2)
(text (+ bx 6) (+ by 40) "gravity" 'tiny)
(if (and (>= (said) 1) (> (abs a) 2))
  (arrow bx by (- bx (* 40 (sin d) (cos d))) (+ by (* 40 (sin d) (sin d))) 'warm 2.5))
(if (>= (said) 1) (text 20 40 "along the arc: back" 'small))
(if (>= (said) 2) (text 160 234 "farther aside: a bigger pull back" 'centre 'small 'bold))
```

---

## The formula

For small swings, the period of a simple pendulum is
$T = 2 pi sqrt(L/g)$.

```say
(say "For small swings, the period of a simple pendulum is: T equals two pi times the square root of L over g.")
```

L is the length in meters. g is the strength of gravity, 9.8 meters per
second squared.

It looks like the spring's formula, with L in place of m, and g in
place of k. A longer pendulum swings more slowly. Stronger gravity
pulls the bob back harder, so it swings faster.

Here are two pendulums, in real time. One is 1 meter long, with a
period of about 2 seconds. The other is a quarter of a meter long, with
a period of about 1 second.

A playground swing is a pendulum too. One 2.5 meters long has a period
of about 3.2 seconds.

```figure
(still
  (math 160 24 "T = 2 pi sqrt(L/g)")
  (wv-surface 60 260 50 #t))
(define t (seconds))
(wv-pendulum 100 50 140 (wv-swing 10 (* 2 pi (sqrt (/ 1 9.8))) t) 8 'warm)
(wv-pendulum 220 50 35 (wv-swing 10 (* 2 pi (sqrt (/ 0.25 9.8))) t) 8 'warm)
(if (= (said) 1) (text 160 228 "g = 9.8 m/s^2" 'centre 'small))
(if (= (said) 2) (text 160 228 "longer: slower    stronger gravity: faster" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 100 215 "1 m: T = 2.0 s" 'centre 'small)
    (text 220 120 "0.25 m: T = 1.0 s" 'centre 'small)))
(if (>= (said) 4) (text 160 234 "a swing, 2.5 m: T = 3.2 s" 'centre 'small 'bold))
```

---

## The mass does not matter

Notice what is missing from the formula: the mass of the bob.

A heavier bob feels a bigger pull from gravity. But it is also harder
to speed up, by just the same factor. The two effects cancel.

So a light bob and a heavy one, on strings of the same length, swing
side by side.

It is tempting to think the heavy one should swing faster, because
heavy things fall faster. But with the air ignored, heavy and light
things fall the same way.

```figure
(still (wv-surface 60 260 20 #t))
(define t (seconds))
(define a (wv-swing 12 (* 2 pi (sqrt (/ 1 9.8))) t))
(wv-pendulum 110 20 150 a 5 'warm)
(wv-pendulum 210 20 150 a 13 'warm)
(text 110 205 "0.1 kg" 'centre 'small)
(text 210 205 "1.0 kg" 'centre 'small)
(if (>= (said) 2) (text 160 228 "same length, same period" 'centre 'body 'bold))
```

---

## Finding the law in data

Suppose you did not know the formula. A simulation timed pendulums of
different lengths and masses.

Changing the mass did nothing. A 1 meter pendulum took 2.01 seconds,
whether its bob was 0.2, 0.5 or 1 kilogram.

Changing the length did matter. A quarter of a meter gave 1 second. 1
meter gave 2.01 seconds. Four times the length gave only twice the
period.

So the period grows with the square root of the length. Square each
period and divide by its length, and every row gives about 4.0. That
number is 4 pi squared over g.

```figure
(still
  (graph 50 30 230 150 0 2.2 0 3)
  (graph-axes 0.5 1 "L (m)" "T (s)"))
(graph 50 30 230 150 0 2.2 0 3)
(if (>= (said) 1)
  (begin
    (plot-point 1 2.01 'warm)
    (text 160 215 "0.2, 0.5 and 1.0 kg: all 2.01 s" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (plot-point 0.25 1.00 'warm)
    (plot-point 0.5 1.42 'warm)
    (plot-point 2 2.84 'warm)))
(if (>= (said) 3)
  (begin
    (plot (lambda (l) (* 2 pi (sqrt (/ l 9.8)))) 'ink 1)
    (text 160 233 "T^2 / L = about 4.0 = 4 pi^2 / g" 'centre 'small 'bold)))
```

---

## Small swings only

The formula has a limit. It is for small swings, up to about 15
degrees each side.

Larger swings take a little longer than the formula says. Pull a
pendulum back 60 degrees, and it is a little slower.

An ideal spring's period does not depend on the amplitude. A pendulum's does, a
little, once its swings are large. That is why a pendulum clock keeps
good time only if its swing stays small and steady.

```figure
(still
  (wv-surface 110 210 30 #t)
  (wedge 160 30 150 255 285 'grey)
  (text 160 205 "up to 15 degrees: the formula holds" 'centre 'small))
(define t (seconds))
(wv-pendulum 160 30 140 (wv-swing 12 2.4 t) 8 'warm)
(if (>= (said) 1)
  (begin
    (line 160 30 (+ 160 (* 150 (cos (deg->rad 330)))) (- 30 (* 150 (sin (deg->rad 330)))) 'cool 1.5)
    (line 160 30 (+ 160 (* 150 (cos (deg->rad 210)))) (- 30 (* 150 (sin (deg->rad 210)))) 'cool 1.5)
    (text 310 130 "60 degrees:" 'right 'small)
    (text 310 144 "a little slower" 'right 'small)))
(if (>= (said) 2) (text 160 230 "keep a clock's swing small" 'centre 'body 'bold))
```

---

## A clock, slowly

Here is an example, worked slowly. A pendulum clock needs a period of
exactly 2 seconds. How long must its pendulum be?

Turn the formula around. Square both sides, and T squared equals 4 pi
squared L over g. So L equals g T squared, over 4 pi squared.

Put in the numbers: 9.8 times 4, over 39.48. That is 0.993 meters.

Just under 1 meter. Each swing one way then takes 1 second, so the
clock can tick once a second.

```figure
(still (wv-surface 230 300 20 #t))
(define t (seconds))
(wv-pendulum 265 20 140 (wv-swing 8 2 t) 9 'warm)
(text 20 40 "T = 2.00 s.  L = ?" 'body)
(if (>= (said) 1)
  (begin
    (text 20 75 "T^2 = 4 pi^2 L / g" 'body)
    (text 20 100 "L = g T^2 / (4 pi^2)" 'body)))
(if (>= (said) 2)
  (begin
    (text 20 135 "L = 9.8 x 4 / 39.48" 'body)
    (text 20 160 "L = 0.993 m" 'body 'bold)))
(if (>= (said) 3) (text 265 190 (string-append "ticks: " (fmt (floor t) 0)) 'centre 'small))
```

---

## On the Moon

Now take a 1 meter pendulum to the Moon. Gravity there is much weaker:
g is about 1.6 meters per second squared.

Weaker gravity pulls the bob back more gently, so it swings more
slowly. 2 pi times the square root of 1 over 1.6 is about 5 seconds.

On Earth, 2 seconds. On the Moon, 5. It is the same pendulum. A
pendulum's period depends on gravity as well as on its length.

```figure
(still
  (wv-surface 40 140 20 #t)
  (wv-surface 180 280 20 #t)
  (text 90 190 "Earth, g = 9.8" 'centre 'small)
  (text 230 190 "Moon, g = 1.6" 'centre 'small))
(define t (seconds))
(wv-pendulum 90 20 130 (wv-swing 12 (* 2 pi (sqrt (/ 1 9.8))) t) 9 'warm)
(wv-pendulum 230 20 130 (wv-swing 12 (* 2 pi (sqrt (/ 1 1.6))) t) 9 'warm)
(if (>= (said) 1) (text 230 208 "T = 5.0 s" 'centre 'small 'bold))
(if (>= (said) 2) (text 90 208 "T = 2.0 s" 'centre 'small 'bold))
```

---

## Half the period

One last puzzle. You want a pendulum to swing twice as fast, with half
its period. Should you make it half as long?

No. The period goes with the square root of the length. Half the length
gives about 0.71 of the period.

To halve the period, make the pendulum a quarter as long. The square
root of a quarter is a half.

```figure
(still (wv-surface 30 290 20 #t))
(define t (seconds))
(define (p x L role)
  (wv-pendulum x 20 (* 140 L) (wv-swing 10 (* 2 pi (sqrt (/ L 9.8))) t) 8 role))
(p 70 1 'grey)
(p 160 0.5 (if (= (said) 1) 'warm 'grey))
(p 250 0.25 (if (>= (said) 2) 'warm 'grey))
(text 70 190 "1 m: 2.0 s" 'centre 'small)
(text 160 190 "0.5 m: 1.4 s" 'centre 'small)
(text 250 190 "0.25 m: 1.0 s" 'centre 'small)
(if (= (said) 1) (text 160 220 "half the length: not half the period" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 220 "a quarter of the length: half the period" 'centre 'small 'bold))
```

---

## In short

A simple pendulum, swinging through small angles, has a period T equal
to 2 pi times the square root of L over g.

A longer pendulum swings more slowly, by the square root of its length.
Weaker gravity makes it slower too.

The mass of the bob makes no difference. And the formula holds for
small swings, up to about 15 degrees.

```figure
(still
  (math 160 40 "T = 2 pi sqrt(L/g)" 28)
  (wv-surface 230 290 80 #t))
(define t (seconds))
(wv-pendulum 260 80 100 (wv-swing 10 2 t) 8 'warm)
(if (>= (said) 1)
  (begin
    (text 20 110 "longer: slower" 'body)
    (text 20 135 "weaker gravity: slower" 'body)))
(if (>= (said) 2)
  (begin
    (text 20 160 "mass: no effect" 'body)
    (text 20 185 "small swings only" 'body 'bold)))
```
