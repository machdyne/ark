# Impulse

```lesson
(objective "Use impulse, F Delta t = Delta p, to relate a force and its time to a change in momentum.")
(standards "HS-PS2-2" "HSA-CED.A.4")
(minutes 25)
(keywords "impulse")
```

You learn how a force acting for a time changes an object's momentum.

Newton's second law says $F = m a$, and acceleration is the change in
velocity over the time, $a = Delta v / Delta t$. So

$$ F Delta t = m Delta v = Delta p $$

A force times the time it acts is the **impulse** it gives. The impulse
equals the change in momentum it causes. Impulse is measured in newton
seconds, N s, which is the same as kg m/s.

```sources
(source "OpenStax, College Physics 2e (2022), section 8.2, Impulse")
```

```check
(number
  (ask "A bat pushes on a ball with an average force of 50 N for 0.20 s. What impulse does it give the ball, in N s?")
  (answer 10) (unit "N s") (from "50 * 0.20")
  (wrong-if 250 "That is 50 / 0.20. Impulse is force times time.")
  (hint "Impulse = F Delta t."))
```

---

## The area under a force-time graph

On a graph of force against time, the impulse is the area under the
line. Here a steady net force pushes a 2.0 kg cart from rest. Change
the force and the time it acts.

```figure
(define F (slider 'F 0 20 10 "Force (N)" 2))
(define dt (slider 'dt 0 2 1 "Time (s)" 0.25))
(define J (* F dt))
(graph 60 30 220 140 0 2.5 0 25)
(graph-axes 0.5 5 "t (s)" "F (N)")
(if (and (> J 0)) (rect (gx 0) (gy F) (- (gx dt) (gx 0)) (- (gy 0) (gy F)) 'warm))
(if (> F 0) (path (list (gx 0) (gy F) (gx dt) (gy F) (gx dt) (gy 0)) 'ink 2))
(text 160 210 (string-append "impulse = " (fmt J 1) " N s") 'centre 'small 'bold)
(text 160 228 (string-append "2.0 kg cart from rest: v = " (fmt (/ J 2) 1) " m/s") 'centre 'small)
```

```check
(number
  (ask "A net force of 8.0 N acts on the 2.0 kg cart, at rest, for 1.5 s. How fast is it then moving, in m/s?")
  (answer 6) (unit "m/s") (from "8.0 * 1.5 / 2.0")
  (wrong-if 12 "12 N s is the impulse, which is the change in momentum. Divide by the mass to get the change in velocity.")
  (wrong-if 24 "That multiplies by the mass. Delta v = impulse / m.")
  (hint "Impulse = 8.0 * 1.5 = 12 N s = Delta p.")
  (hint "Delta v = 12 / 2.0."))
```

---

## A bounce takes more impulse

Momentum is a vector, so its change must count direction. A ball that
hits a wall at 5 m/s and stops has $Delta p = -m * 5$. A ball that
bounces straight back at 5 m/s goes from $+5$ to $-5$:
$Delta p = -m * 10$. The bounce takes twice the impulse.

```check
(number
  (ask "A 0.50 kg ball hits a wall at +6.0 m/s and bounces straight back at -6.0 m/s. What is its change in momentum, in kg m/s? Give the sign.")
  (answer -6) (unit "kg m/s") (from "0.50 * (-6.0) - 0.50 * 6.0")
  (wrong-if 0 "The speed is the same, but the direction reversed. Momentum went from +3.0 to -3.0 kg m/s.")
  (wrong-if -3 "That is the change for a ball that stops. A bounce goes on to -3.0, so the change is -3.0 - 3.0.")
  (hint "Delta p = p_after - p_before.")
  (hint "p_before = +3.0, p_after = -3.0."))
```

---

## Worked example

```example
(example
  (problem "A 0.058 kg tennis ball leaves the racket at 50 m/s after being in contact for 0.0050 s. It started almost at rest. What average force did the racket exert?")
  (step "Delta p = 0.058 * 50 - 0 = 2.9 kg m/s.")
  (step "F = Delta p / Delta t = 2.9 / 0.0050 = 580 N.")
  (answer "about 580 N, about 130 lb"))
```

```example
(example
  (problem "A 1,000 kg car speeds up from 10 m/s to 20 m/s in 5.0 s. What is the average net force on it?")
  (step "Delta p = 1,000 * 20 - 1,000 * 10 = 10,000 kg m/s.")
  (step (number (ask "F, in newtons?") (answer 2000) (unit "N") (from "10000 / 5.0")
    (wrong-if 50000 "That multiplies by the time. F = Delta p / Delta t.")
    (hint "10,000 / 5.0.")))
  (answer "2,000 N"))
```

---

## Practice

```check
(number
  (ask "A 0.45 kg soccer ball at rest is kicked with an average force of 900 N for 0.010 s. How fast does it leave the foot, in m/s?")
  (answer 20) (unit "m/s") (from "900 * 0.010 / 0.45")
  (wrong-if 9 "9 N s is the impulse. The ball's speed is impulse divided by its mass.")
  (hint "Impulse = 900 * 0.010 = 9.0 N s.")
  (hint "v = 9.0 / 0.45."))
```

```check
(choice
  (ask "Two forces give a cart the same impulse. Force A is 100 N. Force B is 10 N. What else must be true?")
  (right "Force B acts 10 times as long" (true "10 * 10 = 100 * 1"))
  (wrong "Force B changes the momentum less"
    "The same impulse means the same change in momentum. A smaller force simply has to act for longer.")
  (wrong "Force A acts 10 times as long"
    "F Delta t is the same for both. The bigger force needs the shorter time, not the longer one.")
  (hint "F Delta t is the same for both."))
```

So: impulse is force times time, $F Delta t$, and it equals the change
in momentum, $Delta p$.

# Lecture

## Two ways to stop

Drop an egg on a stone floor, and it breaks. Drop it from the same
height onto a pillow, and it may well survive.

Either way, the egg goes from moving to stopped. It loses the same
momentum.

The difference is the force it feels. To see why, we put a force
together with a time.

```figure
(define t (mc-mod (seconds) 4))
(define fall (min t 1.2))
(define y (+ 40 (* 87 fall fall)))
(define sink (* 20 (- 1 (exp (* -3 (max 0 (- t 1.2)))))))
(still
  (rect 40 170 80 20 'grey)
  (frame 40 170 80 20 'ink 1.5)
  (rect 200 170 80 20 'paper)
  (frame 200 170 80 20 'ink 1)
  (text 80 210 "stone" 'centre 'small)
  (text 240 210 "pillow" 'centre 'small))
(circle 80 (min y 163) 7 'paper)
(ring 80 (min y 163) 7 'ink 1.5)
(circle 240 (+ (min y 163) sink) 7 'paper)
(ring 240 (+ (min y 163) sink) 7 'ink 1.5)
(if (and (= (said) 0) (> t 1.2)) (text 80 140 "crack" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 40 "the same loss of momentum" 'centre 'small))
(if (>= (said) 2) (text 160 60 "different forces: why?" 'centre 'small 'bold))
```

---

## Force and time

Start from Newton's second law: F equals m a.

Acceleration is the change in velocity over the time it takes: delta v
over delta t.

Put that in, and multiply both sides by delta t: $F Delta t = m Delta v = Delta p$.

```say
(say "Put that in, and multiply both sides by delta t: F delta t equals m delta v, which equals delta p.")
```

A force times the time it acts is called the impulse. It equals the
change in momentum. Its unit, the newton second, is the same as a
kilogram meter per second.

```figure
(text 24 40 "F = m a" 'body)
(if (>= (said) 1) (text 24 70 "a = Delta v / Delta t" 'body))
(if (>= (said) 2) (math 160 120 "F Delta t = m Delta v = Delta p" 22))
(if (>= (said) 3)
  (begin
    (text 160 172 "impulse = change in momentum" 'centre 'body 'bold)
    (text 160 196 "N s = (kg m/s^2) s = kg m/s" 'centre 'small)))
```

---

## The area under the graph

On a graph of force against time, the impulse is the area under the
line.

For a steady force, it is a rectangle: force times time. 10 newtons
for 1 second gives 10 newton seconds.

Real hits are not steady. The force rises and falls, like this hump.
Its area is still the impulse.

A tall, narrow spike and a low, wide hump can have the same area. They
give the same change in momentum.

```figure
(define (hump A T) (lambda (x) (if (< x T) (let ((s (sin (* pi (/ x T))))) (* A s s)) 0)))
(still
  (graph 70 40 220 140 0 2 0 40)
  (graph-axes 0.5 10 "t (s)" "F (N)"))
(if (= (said) 1)
  (begin
    (rect (gx 0) (gy 10) (- (gx 1) (gx 0)) (- (gy 0) (gy 10)) 'warm)
    (text 300 34 "area = 10 N s" 'right 'small 'bold)))
(if (= (said) 2)
  (begin
    (plot (hump 20 1) 'ink 2)
    (text 300 34 "area = 10 N s" 'right 'small 'bold)))
(if (>= (said) 3)
  (begin
    (plot (hump 40 0.5) 'ink 2)
    (plot (hump 10 2) 'warm 2)
    (text 300 34 "both: 10 N s" 'right 'small 'bold)))
```

---

## Small force, long time

So a gentle push for a long time can give as much momentum as a hard
push for a moment.

Push a stalled 1,000 kilogram car with 300 newtons for 10 seconds.
That is an impulse of 3,000 newton seconds.

Ignoring friction, the car's momentum goes up by 3,000. Divide by its
mass: it rolls at 3 meters per second.

```figure
(define t (mc-mod (seconds) 13))
(define v (* 0.3 (min t 10)))
(define x (+ 60 (* 15 0.15 (min t 10) (min t 10)) (* 15 3 (max 0 (- t 10)))))
(still (line 20 150 300 150 'ink 1.5))
(mc-cart (min x 270) 150 'grey)
(if (< t 10) (arrow (- (min x 270) 50) 136 (- (min x 270) 20) 136 'ink 2.5))
(text 24 40 "300 N for 10 s" 'body)
(if (>= (said) 1) (text 24 66 "impulse = 3,000 N s" 'body))
(if (>= (said) 2)
  (begin
    (text 24 92 "v = 3,000 / 1,000 = 3 m/s" 'body 'bold)
    (text 160 200 (string-append "v = " (fmt v 1) " m/s") 'centre 'small)))
```

---

## Cushions

Now turn it round: F equals delta p over delta t. For the same change
in momentum, a longer time means a smaller force.

A 60 gram egg falls at 5 meters per second. To stop it, all of its
momentum must go: 0.06 times 5, which is 0.3 kilogram meters per
second.

Say a stone floor stops it in a hundredth of a second. That takes 30
newtons. A pillow takes a tenth of a second: only 3 newtons.

Airbags, crumple zones in cars, gym mats and bent knees all work this
way. They make the stop last longer.

```figure
(still
  (line 40 190 290 190 'ink 1.5)
  (text 160 40 "the same area: the same delta p" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 64 "Delta p = 0.06 x 5 = 0.3 kg m/s" 'centre 'small))
(if (>= (said) 2)
  (begin
    (rect 77 90 10 100 'warm)
    (text 82 210 "stone: 30 N" 'centre 'small)
    (rect 170 180 100 10 'warm)
    (text 220 210 "pillow: 3 N" 'centre 'small)))
(if (>= (said) 3) (text 220 150 "longer: gentler" 'centre 'small 'bold))
```

---

## A landing, slowly

A 60 kilogram jumper lands at 4 meters per second. What net force stops
the jumper?

First, the change in momentum: 60 times 4, which is 240 kilogram
meters per second.

Landing stiff-legged, the stop takes about two hundredths of a second.
The net force is 240 over 0.02: 12,000 newtons.

Bending the knees stretches the stop to about two tenths of a second.
Now it is 240 over 0.2: 1,200 newtons, ten times less.

A common slip is to multiply by the time. The force is the impulse
divided by the time.

```figure
(text 24 36 "m = 60 kg, v = 4 m/s" 'body)
(if (>= (said) 1) (text 24 64 "Delta p = 60 x 4 = 240 kg m/s" 'body))
(if (>= (said) 2) (text 24 100 "stiff: 240 / 0.02 = 12,000 N" 'body))
(if (>= (said) 3) (text 24 128 "bent: 240 / 0.2 = 1,200 N" 'body 'bold))
(if (>= (said) 4) (text 24 170 "F = Delta p / Delta t, not times" 'small))
```

---

## A bounce

Direction matters too. A ball that hits a wall and stops loses its
momentum once.

A ball that bounces straight back must be stopped, and then sent back.
Its change in momentum is twice as big, so the wall must give it twice
the impulse.

That is why a bouncing ball gets a bigger push from the wall than a
lump of clay of the same mass that sticks at the same speed.

```figure
(still
  (rect 270 50 10 150 'grey)
  (frame 270 50 10 150 'ink 1))
(define t (mc-mod (seconds) 4))
(define cx (if (< t 2) (+ 60 (* 100 t)) 262))
(define bx (if (< t 2) (+ 60 (* 100 t)) (- 262 (* 100 (- t 2)))))
(circle cx 90 8 'grey)
(ring cx 90 8 'ink 1)
(text 40 60 "clay" 'small)
(if (>= (said) 1)
  (begin
    (circle bx 160 8 'warm)
    (ring bx 160 8 'ink 1)
    (text 40 130 "ball" 'small)
    (text 160 214 "+5 to -5: a change of 10" 'centre 'small 'bold)))
(if (>= (said) 0) (text 160 34 "+5 to 0: a change of 5" 'centre 'small))
```

---

## In short

Impulse is a force times the time it acts, F delta t. It equals the
change in momentum, delta p.

On a force-time graph, it is the area under the line.

For the same change in momentum, a longer time means a smaller force.
Now you practice.

```figure
(math 160 56 "F Delta t = Delta p" 26)
(if (>= (said) 1) (text 160 120 "impulse: the area under F(t)" 'centre 'body))
(if (>= (said) 2) (text 160 170 "longer time: smaller force" 'centre 'body 'bold))
```
