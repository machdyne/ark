# Slopes

```lesson
(objective "Find the acceleration of an object on a slope, with and without friction.")
(standards "HS-PS2-1" "HSG-SRT.C.8")
(minutes 30)
(keywords "inclined plane")
```

You can predict how fast a block speeds up on a ramp, and whether it slides at all.

A flat surface tilted at an angle $theta$ to the level is an **inclined plane**, or ramp. On it, the easiest way to handle gravity is to split the weight into two components:

- along the slope, pulling the block down it: $m g sin(theta)$;
- perpendicular to the slope, pressing the block into it: $m g cos(theta)$.

```figure
(define th (slider 'th 10 60 30 "Slope (°)" 5))
(define c (mc-slope 40 190 (* 180 (cos (deg->rad th))) th 0.55 26 'paper))
(define bx (car c))
(define by (cadr c))
(mc-vec bx by 50 270 'ink "mg")
(mc-vec bx by (* 50 (cos (deg->rad th))) (+ th 90) 'ink "F_N")
(arrow bx by (+ bx (* -50 (sin (deg->rad th)) (cos (deg->rad th)))) (+ by (* 50 (sin (deg->rad th)) (sin (deg->rad th)))) 'cool 1.5)
(text 10 20 (string-append "a = g sin " (fmt th 0) "° = " (fmt (* 9.8 (sin (deg->rad th))) 2) " m/s²") 'small 'bold)
(caption "No friction; dashed: the weight's part along the slope")
```

```check
(choice
  (ask "Make the slope steeper. What happens to the part of the weight along the slope?")
  (right "It grows, so the block speeds up faster")
  (wrong "It shrinks"
    "sin(theta) grows as theta grows, so a steeper slope pulls the block down it harder.")
  (wrong "It stays the same, because the weight is the same"
    "The weight is the same, but more of it points along a steeper slope.")
  (hint "Watch the dashed arrow."))
```

---

## No friction

The normal force balances the part of the weight pressing into the slope, $F_N = m g cos(theta)$. With no friction, the only force left along the slope is $m g sin(theta)$, so by Newton's second law

$$ a = g sin(theta) $$

The mass cancels: on a smooth ramp, heavy and light blocks speed up the same.

```check
(number
  (ask "A block slides down a smooth ramp at 30°. What is its acceleration?")
  (answer 4.9) (within 0.001) (unit "m/s²") (from "9.8 * sin(30 * pi / 180)")
  (wrong-if 8.49 "That is g cos(30°). The part of gravity along the slope uses the sine.")
  (wrong-if 9.8 "Only part of gravity points along the slope: g sin(theta).")
  (hint "a = g sin(theta)."))
```

---

## With friction

When the block slides, kinetic friction acts up the slope, against the sliding: $f_k = mu_k F_N = mu_k m g cos(theta)$. The net force down the slope is the difference, so

$$ a = g (sin(theta) - mu_k cos(theta)) $$

```check
(number
  (ask "A box slides down a 30° ramp with mu_k = 0.2. What is its acceleration? Round to the nearest hundredth.")
  (answer 3.20) (within 0.006) (unit "m/s²") (from "9.8 * (sin(30 * pi / 180) - 0.2 * cos(30 * pi / 180))")
  (wrong-if 4.9 "That leaves out friction. Kinetic friction up the slope takes away mu_k g cos(theta) = 1.70 m/s².")
  (wrong-if 2.94 "That uses mu_k g instead of mu_k g cos(theta). Friction depends on the normal force, m g cos(theta).")
  (hint "g sin(30°) = 4.90; mu_k g cos(30°) = 1.70.")
  (hint "4.90 - 1.70."))
```

---

## Will it slide?

A block at rest stays put while static friction can hold it: while $m g sin(theta)$ is no more than $mu_s m g cos(theta)$. Dividing by $m g cos(theta)$, it stays put while

$$ tan(theta) <= mu_s $$

```check
(choice
  (ask "A book rests on a board with mu_s = 0.5. You tilt the board to 20°, where tan(20°) is 0.36. What happens?")
  (right "The book stays at rest")
  (wrong "The book slides, because the board is tilted"
    "Tilting is not enough. Static friction can hold the book while tan(theta), 0.36, is no more than mu_s, 0.5.")
  (hint "Compare tan(theta) with mu_s."))
```

---

## A worked example

```example
(example
  (problem "A 5 kg crate is on a 40° ramp with mu_s = 0.6 and mu_k = 0.5. Does it slide? If so, find its acceleration.")
  (step "tan(40°) = 0.84, more than mu_s = 0.6, so it slides.")
  (step "g sin(40°) = 9.8 x 0.643 = 6.30 m/s².")
  (step "mu_k g cos(40°) = 0.5 x 9.8 x 0.766 = 3.75 m/s².")
  (step "a = 6.30 - 3.75 = 2.55 m/s², down the slope.")
  (answer "It slides, with a = 2.55 m/s² (the 5 kg cancels)"))
```

Now you finish one.

```check
(number
  (ask "A sled slides down a 20° snowy hill with mu_k = 0.1. What is its acceleration? Round to the nearest hundredth.")
  (answer 2.43) (within 0.006) (unit "m/s²") (from "9.8 * (sin(20 * pi / 180) - 0.1 * cos(20 * pi / 180))")
  (wrong-if 3.35 "That leaves out friction: g sin(20°). Take away mu_k g cos(20°) = 0.92 m/s².")
  (hint "g sin(20°) = 3.35; 0.1 g cos(20°) = 0.92."))
```

---

## Practice

```check
(number
  (ask "A 10 kg box rests on a 25° ramp. What is the normal force on it? Round to the nearest newton.")
  (answer 89) (within 0.6) (unit "N") (from "10 * 9.8 * cos(25 * pi / 180)")
  (wrong-if 98 "That is the full weight. The ramp only has to balance the part pressing into it: m g cos(theta).")
  (wrong-if 41 "That is m g sin(25°), the part along the slope.")
  (hint "F_N = m g cos(theta)."))
```

```check
(choice
  (ask "On a smooth ramp, a 1 kg block and a 4 kg block slide down from rest together. Which reaches the bottom first?")
  (right "They arrive together")
  (wrong "The 4 kg block"
    "The heavier block has 4 times the pull along the slope, but 4 times the mass to move. a = g sin(theta) for both.")
  (wrong "The 1 kg block"
    "Being light does not help either. Both have a = g sin(theta).")
  (hint "Does the mass appear in a = g sin(theta)?"))
```

```check
(number
  (ask "A block starts to slide when a board is tilted to 35°. What is mu_s? Round to the nearest hundredth.")
  (answer 0.70) (within 0.006) (from "tan(35 * pi / 180)")
  (wrong-if 0.57 "That is sin(35°). At the point of slipping, mu_s = tan(theta).")
  (hint "At the point of slipping, tan(theta) = mu_s."))
```

---

So on an inclined plane the weight splits into $m g sin(theta)$ along the slope and $m g cos(theta)$ into it, giving $a = g (sin(theta) - mu_k cos(theta))$ when it slides.

# Lecture

## Tilted axes

Put a block on a ramp. Gravity still pulls it straight down. But the
block can only move one way: along the ramp's surface.

So tilt your axes to match. Let x run along the slope, and y straight
out of it. Then all the motion is along x.

Now split the weight into components along these tilted axes, just as
you split forces in the last lesson.

```figure
(define c (mc-slope 40 190 200 30 0.55 26 'paper))
(define bx (car c))
(define by (cadr c))
(mc-vec bx by 60 270 'ink "mg")
(text 24 40 "moves only along the slope" 'small)
(if (>= (said) 1)
  (begin
    (mc-vec bx by 50 30 'grey "x")
    (mc-vec bx by 50 120 'grey "y")
    (text 300 40 "tilted axes" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (mc-vec bx by 30 210 'cool "along")
    (mc-vec bx by 52 300 'cool "into")))
```

---

## Which part gets the sine?

Look at the angles. The angle between the weight and the line into the
slope is the same as the slope's own angle, theta.

So the part pressing into the slope is next to theta: m g cos theta.
The part pulling down the slope is across from it: m g sin theta.

Check it at the ends, as before. On a flat floor, nothing pulls along
it, and the sine of 0 is 0. Tip the ramp toward upright, and almost all
of the weight pulls along it.

```figure
(define th (if (>= (said) 2) (- 45 (* 40 (cos (/ (* 2 pi (seconds)) 8)))) 30))
(define r (deg->rad th))
(define c (mc-slope 60 200 (* 140 (cos r)) th 0.5 24 'paper))
(define bx (car c))
(define by (cadr c))
(mc-vec bx by 60 270 'ink)
(mc-vec bx by (* 60 (cos r)) (- th 90) 'cool)
(mc-vec bx by (* 60 (sin r)) (+ 180 th) 'cool)
(if (< (said) 2) (angle-mark bx by 26 270 (+ 270 th) "30°"))
(if (>= (said) 1)
  (begin
    (text 300 40 "into: m g cos theta" 'right 'small)
    (text 300 58 "along: m g sin theta" 'right 'small 'bold)))
(if (>= (said) 2) (text 300 90 (string-append "along: " (fmt (sin r) 2) " of mg") 'right 'small))
```

---

## The normal force

The block does not sink into the ramp, or jump off it. So across the
slope the forces balance, and the ramp pushes back with a normal force
equal to the part pressing in: $F_N = m g cos(theta)$.

```say
(say "The block does not sink into the ramp, or jump off it. So across the slope the forces balance, and the ramp pushes back with a normal force equal to the part pressing in: F N equals m g cos theta.")
```

That is less than the full weight. A 2 kilogram block weighs 19.6
newtons. On a 30 degree ramp, the ramp pushes back with only about 17.0
newtons.

Meanwhile, 19.6 times sin 30 degrees, which is 9.8 newtons, pulls the
block down the slope.

```figure
(define c (mc-slope 120 200 170 30 0.5 24 'paper))
(define bx (car c))
(define by (cadr c))
(mc-vec bx by 50 270 'ink "mg")
(mc-vec bx by 43.3 120 'ink "F_N")
(mc-vec bx by 25 210 'cool)
(math 160 50 "F_N = m g cos(theta)" 18)
(if (>= (said) 1)
  (begin
    (text 24 100 "2 kg: mg = 19.6 N" 'small)
    (text 24 118 "F_N = 19.6 x 0.866" 'small)
    (text 24 136 "= 17.0 N" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 24 160 "along: 19.6 x 0.5" 'small)
    (text 24 178 "= 9.8 N" 'small 'bold)))
```

---

## No friction

With no friction, the part along the slope is the only force along it.
Newton's second law says the acceleration is that force divided by the
mass.

So $a = g sin(theta)$. The mass cancels.

```say
(say "That is m g sin theta, divided by m. So a equals g times the sine of theta. The mass cancels.")
```

A heavy block feels a bigger pull, but it has more inertia to match.
So on a smooth ramp, heavy and light blocks speed up together.

On a gentle 10 degree ramp, a is 9.8 times about 0.174: 1.70 meters
per second squared, far less than g. Galileo used gentle ramps like
this, to slow a fall down enough to time it.

```figure
(define t (mc-mod (seconds) 4))
(define f (max 0.08 (- 0.85 (* 0.77 (/ (* t t) 6.25)))))
(mc-slope 30 110 120 25 f 14 'grey)
(mc-slope 170 200 120 25 f 26 'grey)
(text 90 126 "1 kg" 'centre 'small)
(text 230 214 "4 kg" 'centre 'small)
(if (>= (said) 1) (math 240 60 "a = g sin(theta)" 18))
(if (>= (said) 2) (text 300 90 "same a for both" 'right 'small 'bold))
(if (>= (said) 3)
  (begin
    (text 24 150 "10°: 9.8 x 0.174" 'small)
    (text 24 168 "= 1.70 m/s^2" 'small 'bold)
    (text 24 196 "Galileo used ramps" 'small)))
```

---

## With friction

Now add friction. While the block slides, kinetic friction acts up the
slope, against the sliding.

Its size is mu k times the normal force, and on a ramp the normal force
is m g cos theta. So friction is mu k m g cos theta.

The net force down the slope is the pull minus friction. Divide by m:
$a = g (sin(theta) - mu_k cos(theta))$.

```say
(say "The net force down the slope is the pull minus friction. Divide by m: a equals g times, sine theta minus mu k cosine theta.")
```

A common slip is to use mu k times m g, the whole weight. On a ramp,
the normal force is less than the weight.

```figure
(define c (mc-slope 120 200 170 30 0.5 24 'paper))
(define bx (car c))
(define by (cadr c))
(mc-vec bx by 43.3 120 'ink "F_N")
(mc-vec bx by 25 210 'cool)
(mc-vec bx by 18 30 'warm)
(text 255 105 "friction" 'tiny)
(text 24 100 "sliding down" 'small)
(if (>= (said) 1)
  (begin
    (text 24 122 "f_k = mu_k F_N" 'small)
    (text 24 140 "= mu_k m g cos theta" 'small 'bold)))
(if (>= (said) 2) (math 160 50 "a = g (sin(theta) - mu_k cos(theta))" 16))
(if (>= (said) 3)
  (begin
    (text 24 166 "not mu_k m g:" 'small 'bold)
    (text 24 184 "F_N < weight" 'small)))
```

---

## Will it slide?

A block at rest may not slide at all. Static friction can hold it, up
to mu s times the normal force.

It holds while m g sin theta is no more than mu s m g cos theta. Divide
both sides by m g cos theta, and it holds while tan theta is no more
than mu s.

Watch a board tilt slowly, with mu s equal to 0.5. The block stays put
until tan theta reaches 0.5, at about 27 degrees. Then it slips.

So tilting a board until something slips measures mu s: it is the
tangent of that angle. Again, the mass cancels.

```figure
(define t (if (>= (said) 2) (mc-mod (seconds) 9) 3.75))
(define th (min 26.57 (+ 5 (* 4 t))))
(define ts (max 0 (- t 5.4)))
(define f (max 0.06 (- 0.7 (* 0.25 ts ts))))
(define r (deg->rad th))
(mc-slope 60 200 (* 200 (cos r)) th f 22 'grey)
(text 300 40 (string-append "tan = " (fmt (tan r) 2)) 'right 'small 'bold)
(if (>= (said) 1) (math 100 52 "tan(theta) <= mu_s" 18))
(if (>= (said) 2)
  (begin
    (text 300 60 "mu_s = 0.5" 'right 'small)
    (if (> ts 0) (text 300 80 "slips at about 27°" 'right 'small 'bold))))
(if (>= (said) 3) (text 24 90 "slip angle: mu_s = tan theta" 'small))
```

---

## An example, slowly

A crate sits on a 30 degree ramp, with mu s equal to 0.5 and mu k
equal to 0.4. Does it slide? If so, how fast does it speed up?

First, will it slide? Tan 30 degrees is about 0.58. That is more than
0.5, so static friction cannot hold it.

Down the slope, gravity gives g sin 30 degrees: 9.8 times 0.5, or 4.90
meters per second squared. Friction takes away mu k g cos 30 degrees:
0.4 times 9.8 times 0.866, about 3.39.

So a is 4.90 minus 3.39: 1.51 meters per second squared, down the
slope. The crate's mass never came into it.

```figure
(define t (mc-mod (seconds) 5))
(define f (if (>= (said) 3) (max 0.1 (- 0.8 (* 0.12 t t))) 0.8))
(mc-slope 150 205 140 30 f 20 'grey)
(text 24 36 "30°, mu_s = 0.5, mu_k = 0.4" 'small)
(if (>= (said) 1) (text 24 58 "tan 30° = 0.58 > 0.5: it slides" 'small))
(if (>= (said) 2)
  (begin
    (text 24 80 "g sin 30° = 4.90" 'small)
    (text 24 100 "mu_k g cos 30° = 3.39" 'small)))
(if (>= (said) 3) (text 24 124 "a = 4.90 - 3.39 = 1.51 m/s^2" 'small 'bold))
```

---

## Why ramps help

Ramps make heavy loads easier to raise. To lift a 50 kilogram box
straight up, you must pull with its whole weight: 490 newtons.

On a smooth 10 degree ramp, you only have to match the part along the
slope: 490 times sin 10 degrees, about 85 newtons.

The price is distance. To raise the box 1 meter, you push it about 5.8
meters along the ramp. A real ramp has some friction, so the push is a
little more.

```figure
(still
  (rect 30 150 30 30 'grey)
  (frame 30 150 30 30 'ink 1.5)
  (line 20 180 70 180 'ink 2)
  (mc-vec 45 150 70 90 'ink "490 N")
  (text 24 40 "straight up: all of mg" 'small))
(define c (mc-slope 110 200 180 10 0.5 20 'grey))
(if (>= (said) 1)
  (begin
    (mc-vec (car c) (cadr c) 12 10 'ink "85 N")
    (text 300 120 "ramp: mg sin 10°" 'right 'small 'bold)))
(if (>= (said) 2) (text 300 140 "1 m up: 5.8 m along" 'right 'small))
```

---

## In short

On a ramp, split the weight along the slope and into it: m g sin theta
and m g cos theta. The normal force balances the part pressing in.

Without friction, a equals g sin theta. With friction, take away mu k
g cos theta.

The block stays put while tan theta is no more than mu s. Next, you
practice.

```figure
(still
  (text 40 56 "along:" 'small)
  (math 180 52 "m g sin(theta)" 18)
  (text 40 92 "into:" 'small)
  (math 180 88 "m g cos(theta)" 18))
(if (>= (said) 1) (math 160 140 "a = g (sin(theta) - mu_k cos(theta))" 18))
(if (>= (said) 2) (math 160 194 "tan(theta) <= mu_s" 18))
```

```sources
(source "Galileo Galilei, Dialogues Concerning Two New Sciences (1638), Third Day")
```
