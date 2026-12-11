# Springs

```lesson
(objective "Use Hooke's law, F = kx, to find a spring's force or its stretch.")
(standards "HS-PS2-1" "HSA-CED.A.4")
(minutes 25)
(keywords "Hooke's law" "spring constant")
```

You can predict how hard a spring pulls back when you stretch it, and how far a weight stretches it.

Pull a spring and it pulls back; squeeze it and it pushes back. **Hooke's law** says the spring's force grows in step with how far it is stretched or squeezed from its relaxed length:

$$ F = k x $$

Here $x$ is the stretch (or squeeze) in meters, and $F$ is the size of the spring's force, which points back toward the relaxed length. The number $k$ is the **spring constant**, in N/m: how many newtons it takes to stretch the spring 1 m. A stiff spring has a large $k$.

```sources
(source "Robert Hooke, Lectures de Potentia Restitutiva, or of Spring (1678)")
(source "OpenStax, College Physics (2012), section 5.3: elasticity, stress and strain, Hooke's law")
```

```check
(number
  (ask "A spring has k = 200 N/m. What force does it exert when stretched 0.15 m?")
  (answer 30) (unit "N") (from "200 * 0.15")
  (wrong-if 1333 "That divides 200 by 0.15. Hooke's law multiplies: F = k x.")
  (hint "F = k x."))
```

---

## See it

The spring is fixed to a wall. Pull its end out with the slider. The arrow is the spring's force on your hand, drawn to scale.

```figure
(define x (slider 'x -0.3 0.3 0.2 "Stretch x (m)" 0.05))
(define k 100)
(define ex (+ 160 (* 300 x)))
(rect 10 70 10 60 'earth)
(line 20 70 20 130 'ink 2)
(mc-spring 20 ex 100 8)
(rect (- ex 2) 88 12 24 'ink)
(line 160 140 160 150 'ink 1)
(text 160 164 "relaxed" 'centre 'tiny)
(if (> (abs x) 0.01) (mc-vec (+ ex 5) 60 (* 300 (abs x)) (if (> x 0) 180 0) 'ink))
(text 160 36 (string-append "F = " (fmt k 0) " x " (fmt (abs x) 2) " = " (fmt (* k (abs x)) 0) " N") 'centre 'small 'bold)
(graph 200 170 100 50 0 0.3 0 30)
(line (gx 0) (gy 0) (gx 0.3) (gy 0) 'ink 1)
(line (gx 0) (gy 0) (gx 0) (gy 30) 'ink 1)
(text 306 (gy 0) "x" 'small)
(text 192 (+ (gy 30) 8) "F" 'small)
(path (list (gx 0) (gy 0) (gx 0.3) (gy 30)) 'cool 1.5)
(plot-point (abs x) (* k (abs x)) 'warm)
(caption "k = 100 N/m; the graph of F against x is a line")
```

```check
(choice
  (ask "Squeeze the spring (a negative x). Which way does its force on your hand point?")
  (right "Out, away from the wall, back toward the relaxed length")
  (wrong "In, toward the wall"
    "A squeezed spring pushes back out. Its force always points back toward the relaxed length.")
  (wrong "There is no force when it is squeezed"
    "Hooke's law holds for squeezing as well as stretching. The spring pushes back with k x.")
  (hint "Watch the arrow when x is below 0."))
```

---

## A graph of force against stretch

Because $F = k x$, a graph of the force against the stretch is a straight line through 0, and its slope is the spring constant.

In a simulated test, a spring is pulled with known forces:

| Force (N) | Stretch (m) |
|---|---|
| 2 | 0.04 |
| 4 | 0.08 |
| 6 | 0.12 |

```check
(number
  (ask "What is this spring's constant?")
  (answer 50) (unit "N/m") (from "2 / 0.04")
  (wrong-if 0.02 "That is the stretch divided by the force. k = F / x: newtons per meter.")
  (hint "k = F / x for any row."))
```

---

## Hanging a mass

A mass hanging at rest on a spring is in equilibrium: the spring's pull up balances the weight down.

$$ k x = m g $$

so the stretch is $x = m g / k$.

```check
(number
  (ask "A 0.5 kg mass hangs at rest from a spring with k = 98 N/m. How far is the spring stretched?")
  (answer 0.05) (unit "m") (from "0.5 * 9.8 / 98")
  (wrong-if 0.0051 "That divides the mass, not the weight, by k. The spring holds up the weight, m g = 4.9 N.")
  (wrong-if 196 "That multiplies. x = m g / k.")
  (hint "Weight: 0.5 x 9.8 = 4.9 N.")
  (hint "x = 4.9 / 98."))
```

---

## A worked example

```example
(example
  (problem "A spring stretches 3.0 cm when a 1.2 kg mass hangs from it. Find k.")
  (step "Weight: m g = 1.2 x 9.8 = 11.76 N.")
  (step "Stretch in meters: 3.0 cm = 0.030 m.")
  (step "k = F / x = 11.76 / 0.030 = 392 N/m.")
  (answer "k = 392 N/m"))
```

Now you finish one.

```check
(number
  (ask "A spring stretches 4.0 cm when a 2.0 kg mass hangs from it. What is k?")
  (answer 490) (unit "N/m") (from "2 * 9.8 / 0.04")
  (wrong-if 4.9 "That uses the stretch in centimeters. Change 4.0 cm to 0.040 m first.")
  (wrong-if 50 "That uses the mass, not the weight. The spring holds up m g = 19.6 N.")
  (hint "F = 19.6 N and x = 0.040 m."))
```

---

## Practice

```check
(number
  (ask "A car's suspension spring has k = 30,000 N/m. How much force squeezes it 2 cm?")
  (answer 600) (unit "N") (from "30000 * 0.02")
  (wrong-if 60000 "That uses 2 cm as 2 m. Change it to 0.02 m.")
  (hint "x = 0.02 m."))
```

```check
(choice
  (ask "You double the stretch of a spring. What happens to its force, if Hooke's law holds?")
  (right "It doubles")
  (wrong "It becomes 4 times as large"
    "F = k x grows in step with x, not with x squared. Double x, double F.")
  (wrong "It stays the same"
    "The spring pulls harder the more it is stretched.")
  (hint "F is proportional to x."))
```

```check
(choice
  (ask "A spring is stretched far past its usual range and stays longer after you let go. What can you say?")
  (right "Hooke's law no longer held; the spring was bent out of shape")
  (wrong "Its spring constant doubled"
    "A spring stretched too far is damaged, and stops following F = k x at all. It does not just get a new k.")
  (hint "Does F = k x hold for any stretch?"))
```

---

So by Hooke's law, a spring pulls or pushes back with a force $F = k x$, where the spring constant $k$ tells how stiff it is.

# Lecture

## Ut tensio, sic vis

Pull on a spring and it pulls back. Push it in and it pushes back. You
feel this in a clicking pen, a trampoline, a mattress.

In 1678, the English scientist Robert Hooke published the rule these
forces follow.

He wrote it in Latin: ut tensio, sic vis. As the stretch, so the force.

Today we call it Hooke's law. It lets you predict how hard a spring
pulls, and how far a weight stretches it.

```figure
(still
  (rect 10 70 10 60 'earth)
  (line 20 70 20 130 'ink 2)
  (line 160 140 160 150 'ink 1)
  (text 160 164 "relaxed" 'centre 'tiny))
(define x (* 0.25 (sin (/ (* 2 pi (seconds)) 4))))
(define ex (+ 160 (* 300 x)))
(mc-spring 20 ex 100 8)
(rect (- ex 2) 88 12 24 'ink)
(if (> (abs x) 0.01) (mc-vec (+ ex 5) 60 (* 200 (abs x)) (if (> x 0) 180 0) 'ink))
(if (>= (said) 1) (text 160 30 "Robert Hooke, 1678" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 200 "ut tensio, sic vis" 'centre 'body 'bold)
    (text 160 220 "as the stretch, so the force" 'centre 'small)))
```

---

## Back toward relaxed

Start with a spring at its relaxed length, neither stretched nor
squeezed. It pushes and pulls on nothing.

Stretch it, and it pulls back in. Squeeze it, and it pushes back out.

Either way, the spring's force points back toward the relaxed length.
That is why a spring, let go, snaps back.

We call the distance from the relaxed length x, the stretch. A squeeze
is just a stretch that is negative.

```figure
(still
  (rect 10 70 10 60 'earth)
  (line 20 70 20 130 'ink 2)
  (line 160 140 160 150 'ink 1)
  (text 160 164 "relaxed" 'centre 'tiny))
(define x (if (>= (said) 1) (* 0.25 (sin (/ (* 2 pi (seconds)) 4))) 0))
(define ex (+ 160 (* 300 x)))
(mc-spring 20 ex 100 8)
(rect (- ex 2) 88 12 24 'ink)
(if (> (abs x) 0.01) (mc-vec (+ ex 5) 60 (* 200 (abs x)) (if (> x 0) 180 0) 'ink))
(text 160 36
  (if (> x 0.01) "stretched: it pulls in"
      (if (< x -0.01) "squeezed: it pushes out" "relaxed: no force"))
  'centre 'small 'bold)
(if (>= (said) 2) (text 160 196 "its force: back toward relaxed" 'centre 'small))
(if (and (>= (said) 3) (> (abs x) 0.03))
  (begin
    (line 160 126 (+ ex 4) 126 'ink 1)
    (text (/ (+ 164 ex) 2) 122 "x" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 218 "a squeeze: x below 0" 'centre 'small))
```

---

## In step

Hooke's rule is simple. Stretch a spring twice as far, and it pulls
twice as hard. Three times as far, three times as hard.

As a formula, $F = k x$.

```say
(say "As a formula, F equals k times x.")
```

F is the size of the spring's force, in newtons. x is the stretch, in
meters.

It is x, not x squared. Doubling the stretch doubles the force. It does
not make it four times as large.

```figure
(define (row y s lab)
  (wv-wall 20 (- y 14) (+ y 14))
  (line 100 (+ y 16) 100 (+ y 22) 'grey 1)
  (mc-spring 20 (+ 100 s) y 6)
  (rect (+ 98 s) (- y 10) 10 20 'ink)
  (mc-vec (+ 103 s) (- y 18) (/ s 2) 180 'ink)
  (text 250 (+ y 4) lab 'small 'bold))
(define g (min 1 (/ (seconds) 2)))
(row 50 (* 40 g) "x: F")
(row 100 (* 80 g) "2x: 2F")
(row 150 (* 120 g) "3x: 3F")
(if (>= (said) 1) (math 160 196 "F = k x" 22))
(if (>= (said) 3) (text 160 232 "x, not x squared" 'centre 'small 'bold))
```

---

## The spring constant

The number k is the spring constant. It says how stiff the spring is:
how many newtons it takes to stretch it one meter. Its unit is newtons
per meter.

Pull two springs with the same 10 newtons. A soft one, with k equal to
50, stretches 20 centimeters. A stiff one, with k equal to 200,
stretches only 5.

A stiff spring has a large k. The springs under a car are very stiff:
tens of thousands of newtons per meter.

```figure
(still
  (wv-wall 20 56 96) (wv-wall 20 136 176)
  (line 100 100 100 106 'grey 1) (line 100 180 100 186 'grey 1))
(define f (min 1 (/ (seconds) 3)))
(define e1 (+ 100 (* 80 f)))
(define e2 (+ 100 (* 20 f)))
(mc-spring 20 e1 76 7)
(rect (- e1 2) 66 10 20 'ink)
(mc-vec (+ e1 8) 76 (* 40 f) 0 'ink)
(mc-spring 20 e2 156 7)
(rect (- e2 2) 146 10 20 'ink)
(mc-vec (+ e2 8) 156 (* 40 f) 0 'ink)
(text 160 26 "k: newtons per meter of stretch" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 300 60 "k = 50: 20 cm" 'right 'small)
    (text 300 140 "k = 200: 5 cm" 'right 'small)
    (text 160 210 "both pulled with 10 N" 'centre 'small)))
(if (>= (said) 2) (text 160 230 "stiff: large k" 'centre 'small 'bold))
```

---

## A straight line

Here is a test. A spring is pulled with 2, 4, then 6 newtons. Its
stretch is 4, 8, then 12 centimeters.

Plot force against stretch. The points fall on a straight line through
zero.

The slope of that line is k. Take any point: 2 newtons over 0.04 meters
is 50 newtons per meter.

A steeper line means a stiffer spring.

```figure
(graph 60 40 220 150 0 0.14 0 8)
(graph-axes 0.04 2 "x (m)" "F (N)")
(define t (seconds))
(if (> t 0.5) (plot-point 0.04 2 'warm))
(if (> t 1.2) (plot-point 0.08 4 'warm))
(if (> t 1.9) (plot-point 0.12 6 'warm))
(if (>= (said) 1) (plot (lambda (x) (* 50 x)) 'ink 1.5))
(if (>= (said) 2)
  (begin
    (line (gx 0.04) (gy 2) (gx 0.12) (gy 2) 'grey 1)
    (line (gx 0.12) (gy 2) (gx 0.12) (gy 6) 'grey 1)
    (text 160 222 "k = 2 / 0.04 = 50 N/m" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (plot (lambda (x) (* 100 x)) 'cool 1)
    (text (gx 0.07) (gy 7.4) "stiffer" 'small)))
```

---

## Hanging a mass

Now hang a mass from a spring. It drops, bounces a little, and
settles.

At rest, two forces balance. The spring pulls up with k x. The weight
pulls down with m g.

So $k x = m g$, and the stretch is $x = m g / k$.

```say
(say "So k x equals m g, and the stretch x is m g over k.")
```

This is how a hanging scale at a market works. The heavier the load,
the farther the spring stretches, and a pointer shows how far.

```figure
(define (vspring x y0 y1)
  (let ((d (/ (- y1 y0) 8)))
    (path (list x y0 (- x 7) (+ y0 d) (+ x 7) (+ y0 (* 2 d)) (- x 7) (+ y0 (* 3 d))
                (+ x 7) (+ y0 (* 4 d)) (- x 7) (+ y0 (* 5 d)) (+ x 7) (+ y0 (* 6 d))
                (- x 7) (+ y0 (* 7 d)) x y1) 'ink 1.5)))
(still
  (wv-surface 60 150 30 #t)
  (line 70 70 130 70 'grey 1)
  (text 40 74 "relaxed" 'tiny))
(define t (seconds))
(define bt (+ 70 (* 50 (- 1 (* (exp (* -0.6 t)) (cos (/ (* 2 pi t) 1.2)))))))
(vspring 100 30 bt)
(rect 82 bt 36 30 'grey)
(frame 82 bt 36 30 'ink 1.5)
(if (>= (said) 1)
  (begin
    (mc-vec 136 (+ bt 15) 34 90 'ink "kx")
    (mc-vec 136 (+ bt 15) 34 270 'ink "mg")))
(if (>= (said) 2)
  (begin
    (math 245 90 "k x = m g" 20)
    (math 245 130 "x = m g / k" 20)))
(if (>= (said) 3) (text 245 180 "a hanging scale" 'centre 'small 'bold))
```

---

## Two slips

Two mistakes come up again and again.

First, mass is not weight. A spring holds up a weight, in newtons. Half
a kilogram weighs 0.5 times 9.8, which is 4.9 newtons. Use 4.9,
not 0.5.

Second, k is in newtons per meter, so the stretch must be in meters. 4
centimeters is 0.04 meters, not 4.

Miss either one, and your answer is off by about ten times, or a
hundred times.

```figure
(still (text 160 30 "two slips" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 80 "m = 0.5 kg" 'body)
    (line 36 76 136 76 'bad 2)
    (text 180 80 "m g = 4.9 N" 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 130 "x = 4" 'body)
    (line 36 126 90 126 'bad 2)
    (text 180 130 "x = 0.04 m" 'body 'bold)))
(if (>= (said) 3) (text 160 190 "off by 10 times, or 100" 'centre 'small))
```

---

## An example, slowly

A spring stretches 3 centimeters when a 1.2 kilogram mass hangs from
it. What is k?

First, the weight. 1.2 times 9.8 is 11.76 newtons.

Then the stretch in meters. 3 centimeters is 0.03 meters.

Now k is force over stretch: 11.76 divided by 0.03. That is 392
newtons per meter.

Does that make sense? About 12 newtons stretches it 3 centimeters. A
whole meter is about 33 times as far, so it would take about 33 times
the force. About 400 fits.

```figure
(text 20 30 "x = 3 cm, m = 1.2 kg, k = ?" 'body)
(if (>= (said) 1) (text 20 64 "m g = 1.2 x 9.8 = 11.76 N" 'body))
(if (>= (said) 2) (text 20 94 "x = 0.03 m" 'body))
(if (>= (said) 3) (text 20 124 "k = 11.76 / 0.03 = 392 N/m" 'body 'bold))
(if (>= (said) 4) (text 20 170 "12 N for 3 cm: about 400 N for 1 m" 'small))
```

---

## Too far

Hooke's law has a limit. Stretch a spring gently, and it returns to its
length when you let go.

Stretch it too far, and the metal bends for good. Let go, and it stays
longer than before.

Past that point, F equals k x no longer holds. On the graph, the
straight line bends away.

So use Hooke's law only for a spring that springs back.

```figure
(define (F x) (if (< x 0.1) (* 50 x) (+ 5 (* 15 (- x 0.1)))))
(graph 60 40 220 150 0 0.2 0 10)
(graph-axes 0.05 5 "x (m)" "F (N)")
(plot (lambda (x) (if (or (>= (said) 1) (<= x 0.1)) (F x) 99)) 'ink 1.5)
(if (>= (said) 2)
  (begin
    (plot (lambda (x) (if (> x 0.1) (* 50 x) 99)) 'cool 1)
    (plot-point 0.1 5 'warm)
    (text (gx 0.1) (- (gy 5) 10) "limit" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 224 "F = k x: only while it springs back" 'centre 'small))
```

---

## In short

A spring pulls or pushes back toward its relaxed length.

Its force is $F = k x$: in step with the stretch.

```say
(say "Its force is F equals k times x: in step with the stretch.")
```

k, in newtons per meter, says how stiff it is. A hanging mass stretches
it until k x equals m g.

```figure
(still
  (math 160 50 "F = k x" 28)
  (wv-wall 30 180 220))
(define x (* 0.15 (sin (/ (* 2 pi (seconds)) 3))))
(define ex (+ 160 (* 300 x)))
(mc-spring 30 ex 200 7)
(rect (- ex 2) 190 12 20 'ink)
(if (>= (said) 1) (text 160 100 "in step with the stretch" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 128 "k: how stiff, in N/m" 'centre 'small)
    (text 160 148 "hanging: k x = m g" 'centre 'small 'bold)))
```

```sources
(source "Robert Hooke, Lectures de Potentia Restitutiva, or of Spring (1678)")
```
