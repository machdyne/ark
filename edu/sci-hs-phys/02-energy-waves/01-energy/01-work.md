# Work

```lesson
(objective "Compute the work a force does as W = F d cos(theta), in joules, and say when a force does no work.")
(standards "HS-PS3-1")
(minutes 25)
(keywords "energy (in physics)" "work (in physics)" "joule")
```

You learn to compute the work a force does, and to tell when a force
does no work at all.

In physics, **energy** is what lets a system make changes: move an
object, lift it, warm it. Energy comes in several forms, and it can
pass from one object to another.

One way energy passes is by **work**: a force does work on an object
when it pushes or pulls the object through a displacement. If the force
points along the displacement, the work is the force times the distance:

$$ W = F d $$

Work and energy are measured in **joules** (J). One joule is the work
of a 1 N force acting through 1 m: $1 J = 1 N * m$. In US customary
units, 1 J is about 0.738 foot-pounds.

```sources
(source "OpenStax, College Physics 2e (2022), section 7.1, Work: The Scientific Definition")
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (2008), appendix B: 1 ft lbf = 1.355818 J")
```

```check
(number
  (ask "You push a crate with a force of 50 N along the floor. It moves 4 m in the direction of the push. How much work does your push do?")
  (answer 200) (unit "J") (from "50 * 4")
  (wrong-if 12.5 "That is 50 divided by 4. Work is force times distance: the bigger the push and the longer the distance, the more work.")
  (wrong-if 54 "Force and distance are multiplied, not added. 50 N through 4 m is 50 * 4 joules.")
  (hint "The force points along the motion, so W = F d.")
  (hint "W = 50 N * 4 m."))
```

---

## When the force is at an angle

Often a force pulls at an angle to the motion, like a rope pulled
upward on a box that slides along the floor. Only the force's
component along the displacement does work:

$$ W = F d cos(theta) $$

Here $theta$ is the angle between the force and the displacement. Move
the slider: the rope's force stays 100 N and the box moves 5 m, but the
work changes with the angle.

```figure
(define a (slider 'angle 0 90 30 "Angle (deg)" 5))
(define W (* 100 5 (cos (deg->rad a))))
(define d (deg->rad a))
(define tx (+ 160 (* 90 (cos d))))
(define ty (- 130 (* 90 (sin d))))
(wv-surface 20 300 150 #f)
(wv-block 100 110 60 40 'grey "box")
(arrow 160 130 (+ 160 (* 90 (cos d))) 130 'cool 1.5)
(line tx ty tx 130 'grey 1)
(arrow 160 130 tx ty 'ink 2)
(angle-mark 160 130 26 0 a (fmt a 0))
(text 20 30 "Rope force F = 100 N" 'small)
(text 20 46 "Dashed: its part along the motion" 'small)
(arrow 100 178 260 178 'ink 1.5)
(text 180 194 "d = 5 m" 'centre 'small)
(text 160 222 (string-append "W = F d cos(angle) = " (fmt W 0) " J") 'centre 'body 'bold)
```

```check
(number
  (ask "A rope pulls a sled with 100 N at 60 degrees above the ground. The sled moves 5 m along the ground. How much work does the rope do?")
  (answer 250) (unit "J") (from "100 * 5 * cos(pi/3)")
  (wrong-if 500 "That is F times d, as if the rope pulled straight along the ground. At 60 degrees only part of the force, F cos(60), pulls forward.")
  (wrong-if 433 "That uses sin(60). The part of the force along the motion is F cos(theta), when theta is measured from the direction of motion.")
  (hint "Set the slider to 60 degrees.")
  (hint "cos(60 degrees) = 0.5, so W = 100 * 5 * 0.5."))
```

---

## Forces that do no work

The formula shows two ways a force can do no work at all:

- **No displacement.** Push hard on a wall that does not move: $d = 0$, so $W = 0$. Your muscles tire, but your push does no work on the wall.
- **A force at right angles to the motion.** At $theta = 90$ degrees, $cos(theta) = 0$. You carry a bag across a level room: your upward hold on the bag is at right angles to its sideways motion, so the hold does no work on the bag.

```check
(choice
  (ask "A waiter carries a tray across a level floor at a steady speed. How much work does the waiter's upward force do on the tray?")
  (right "None: the force is at right angles to the motion")
  (wrong "Some: the waiter holds the tray up the whole way"
    "Holding a tray up takes effort, but work in physics needs motion along the force. The tray moves sideways and the force is upward, so cos(90) = 0.")
  (wrong "The tray's weight times the distance walked"
    "That would be true if the tray moved upward that far. It moves sideways, at right angles to the upward force, so that force does no work.")
  (hint "What is the angle between the waiter's force and the tray's motion?")
  (hint "cos(90 degrees) = 0."))
```

---

## Negative work

When a force points against the motion, $theta = 180$ degrees and
$cos(theta) = -1$, so the work is negative. A force that does negative
work takes energy away from the object. Friction on a sliding box does
negative work: it slows the box down.

```check
(choice
  (ask "A ball rises straight up after it is thrown. What work does gravity do on it while it rises?")
  (right "Negative work: gravity points down, the ball moves up")
  (wrong "Positive work: gravity acts the whole time"
    "A force acting is not enough for positive work. Gravity points down and the ball moves up: the angle is 180 degrees, so the work is negative.")
  (wrong "No work: gravity does not touch the ball"
    "A force does not need contact to do work. Gravity pulls on the ball through its displacement, at 180 degrees to it.")
  (hint "What is the angle between the downward pull and the upward motion?"))
```

---

## Worked example

```example
(example
  (problem "You lift a 2.0 kg book straight up 1.5 m at a steady speed. How much work does your lift do? Use g = 9.8 m/s^2.")
  (step "At a steady speed the net force is 0, so your upward force equals the book's weight: F = m g = 2.0 * 9.8 = 19.6 N.")
  (step "Your force points up and the book moves up: theta = 0, so cos(theta) = 1.")
  (step "W = F d = 19.6 N * 1.5 m = 29.4 J.")
  (answer "29.4 J"))
```

```example
(example
  (problem "You lift a 5.0 kg box straight up 0.80 m at a steady speed. How much work does your lift do?")
  (step "Your force equals the box's weight: F = 5.0 * 9.8 = 49 N.")
  (step "The force and the motion are both upward, so W = F d.")
  (step (number (ask "W, in joules, to the nearest tenth?") (answer 39.2) (within 0.05) (unit "J") (from "5.0 * 9.8 * 0.80")
    (wrong-if 4 "That is 5.0 * 0.80, the mass times the distance. Work uses the force, the weight m g, in newtons.")
    (hint "W = 49 N * 0.80 m.")))
  (answer "39.2 J"))
```

---

## Practice

```check
(number
  (ask "A tow rope pulls a car 20 m along a level road with a force of 1,500 N, at 30 degrees above the road. How much work does the rope do, to the nearest 100 J?")
  (answer 26000) (within 50) (unit "J") (from "1500 * 20 * cos(pi/6)")
  (wrong-if 30000 "That leaves out the angle. Only the part of the force along the road, F cos(30), does work.")
  (wrong-if 15000 "That uses sin(30) = 0.5. Measured from the road, the forward part of the force is F cos(30), about 0.866 F.")
  (hint "W = F d cos(30 degrees).")
  (hint "cos(30 degrees) is about 0.866: 1,500 * 20 * 0.866."))
```

```check
(choice
  (ask "Which force does work on the object?")
  (right "A shopper's push on a cart that rolls forward")
  (wrong "A student's push on a brick wall that stays still"
    "The wall does not move, so d = 0 and W = 0. Effort is not the same as work.")
  (wrong "The floor's upward push on a box sliding along it"
    "That push is at right angles to the sliding motion, so cos(90) = 0 and it does no work.")
  (hint "Work needs a displacement with a part along the force."))
```

---

```check
(number
  (ask "Friction of 30 N acts on a box while it slides 2 m. How much work does friction do on the box? Give the sign.")
  (answer -60) (unit "J") (from "30 * 2 * cos(pi)")
  (wrong-if 60 "Friction points against the motion: theta = 180 degrees and cos(180) = -1. The work is negative, because friction takes energy away.")
  (hint "Friction points backward while the box moves forward.")
  (hint "W = 30 * 2 * cos(180 degrees)."))
```

So: work is $W = F d cos(theta)$ in joules, and a force does no work
when nothing moves or when it acts at right angles to the motion.

# Lecture

## Energy on the move

In physics, energy is what lets something make changes. It can move an
object, lift it, or warm it.

Energy can pass from one object to another. One way it passes is by
work.

A force does work on an object when it pushes or pulls the object
through a displacement. A push alone is not enough: something has to
move.

```figure
(still (wv-surface 20 300 160 #f))
(define x (if (>= (said) 2) (* 30 (mc-mod (seconds) 5)) 0))
(wv-block (+ 60 x) 120 40 40 'grey "box")
(if (>= (said) 2) (arrow (+ 20 x) 140 (+ 60 x) 140 'ink 2.5))
(text 160 40 "energy: what lets a system make changes" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 64 "work: one way energy passes" 'centre 'small))
(if (>= (said) 2) (text 160 200 "a force, through a displacement" 'centre 'small))
```

---

## Force times distance

When the force points along the motion, the work is the force times the
distance: $W = F d$.

```say
(say "When the force points along the motion, the work is the force times the distance: W equals F d.")
```

Push a crate with fifty newtons, and let it move four meters along the
push. The work is fifty times four: two hundred joules.

A joule is the work of one newton acting through one meter. That is
about the work of lifting a small apple one meter.

In US units, one joule is about three quarters of a foot-pound.

```figure
(still (wv-surface 20 300 160 #f))
(define p (if (>= (said) 1) (clamp (/ (mc-mod (seconds) 6) 4) 0 1) 0))
(define x (* 4 p))
(define bx (+ 60 (* 40 x)))
(wv-block bx 120 40 40 'grey "crate")
(arrow (- bx 36) 140 bx 140 'ink 2.5)
(text (- bx 18) 132 "50 N" 'centre 'tiny)
(math 160 40 "W = F d" 24)
(if (>= (said) 1)
  (text 160 196 (string-append "d = " (fmt x 1) " m    W = 50 x " (fmt x 1) " = " (fmt (* 50 x) 0) " J") 'centre 'small 'bold))
(if (>= (said) 2) (text 160 218 "1 J = 1 N x 1 m" 'centre 'small))
(if (>= (said) 3) (text 160 236 "1 J = about 0.74 ft lb" 'centre 'tiny))
```

---

## At an angle

Often a force pulls at an angle. Think of a rope pulled upward on a box
that slides along the floor.

Only the part of the force along the motion does work. The upward part
does nothing to move the box along.

The part along the motion is F times the cosine of the angle. So
$W = F d cos(theta)$.

```say
(say "The part along the motion is F times the cosine of the angle. So W equals F d cosine theta.")
```

Watch the angle grow. The rope's force stays a hundred newtons, but the
work falls from five hundred joules, all the way to zero.

```figure
(still
  (wv-surface 20 300 150 #f)
  (wv-block 100 110 60 40 'grey "box")
  (text 20 30 "rope force F = 100 N" 'small))
(define a (if (>= (said) 3) (- 45 (* 45 (cos (/ (* 2 pi (seconds)) 10)))) 30))
(define d (deg->rad a))
(define W (* 100 5 (cos d)))
(define tx (+ 160 (* 90 (cos d))))
(define ty (- 130 (* 90 (sin d))))
(arrow 160 130 tx ty 'ink 2)
(if (>= (said) 1)
  (begin
    (arrow 160 130 tx 130 'cool 1.5)
    (line tx ty tx 130 'grey 1)
    (text 20 46 "dashed: its part along the motion" 'small)))
(if (>= (said) 2)
  (begin
    (angle-mark 160 130 26 0 a (fmt a 0))
    (math 160 196 "W = F d cos(theta)" 20)))
(if (>= (said) 3)
  (text 160 230 (string-append "F = 100 N, d = 5 m:  W = " (fmt W 0) " J") 'centre 'body 'bold))
```

---

## A sled, slowly

Let's do one slowly. A rope pulls a sled with a hundred newtons, at
sixty degrees above the ground. The sled moves five meters.

The cosine of sixty degrees is one half. So only fifty newtons of the
pull point forward.

Fifty newtons times five meters: two hundred fifty joules.

Two slips are common. Leaving out the angle gives five hundred joules.
Using the sine instead gives about four hundred thirty-three. With the
angle measured from the motion, it is the cosine.

```figure
(still (wv-surface 20 300 220 #f))
(define sx (+ 40 (* 30 (mc-mod (seconds) 6))))
(wv-block sx 196 50 24 'grey "sled")
(arrow (+ sx 50) 208 (+ sx 90) 139 'ink 2)
(if (>= (said) 1)
  (begin
    (arrow (+ sx 50) 208 (+ sx 90) 208 'cool 1.5)
    (line (+ sx 90) 139 (+ sx 90) 208 'grey 1)))
(text 16 30 "F = 100 N at 60°,  d = 5 m" 'small)
(if (>= (said) 1) (text 16 54 "cos 60° = 0.5: 50 N forward" 'small))
(if (>= (said) 2) (text 16 78 "W = 50 N x 5 m = 250 J" 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 16 104 "not 500 J: the angle left out" 'small)
    (text 16 120 "not 433 J: the sine" 'small)))
```

---

## No work at all

The formula shows two ways for a force to do no work at all.

First, nothing moves. Push hard on a wall. The distance is zero, so the
work is zero. Your muscles tire, but your push does no work on the
wall.

Second, the force is at right angles to the motion. A waiter carries a
tray at a steady speed across a level room. The hold is upward, the motion is sideways,
and the cosine of ninety degrees is zero.

This is the mistake people make: in physics, effort is not work. Work
needs motion along the force.

```figure
(define tx (+ 190 (* 20 (mc-mod (seconds) 5))))
(text 160 30 (if (>= (said) 3) "effort is not work" "two ways to do no work") 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (rect 120 70 16 130 'grey)
    (frame 120 70 16 130 'ink 1.5)
    (arrow 60 140 118 140 'ink 2.5)
    (text 89 132 "push" 'centre 'tiny)
    (text 80 224 "d = 0, so W = 0" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line (- tx 16) 130 (+ tx 16) 130 'ink 3)
    (rect (- tx 6) 118 12 12 'grey)
    (arrow tx 170 tx 133 'ink 2.5)
    (text tx 182 "hold" 'centre 'tiny)
    (arrow 190 196 290 196 'cool 1.5)
    (text 240 224 "90°: cos = 0, W = 0" 'centre 'small)))
```

---

## Negative work

When a force points against the motion, the angle is a hundred eighty
degrees. Its cosine is minus one, so the work is negative.

Negative work takes energy away. Friction on a sliding box does
negative work, and the box slows down.

Throw a ball straight up. As it rises, gravity pulls down, against the
motion. Gravity does negative work, and the ball slows until it stops.

On the way down, gravity points along the motion. Now its work is
positive, and the ball speeds up.

```figure
(still (wv-surface 20 300 210 #f))
(define t (seconds))
(define p (mc-mod t 4))
(define q (min p 2))
(define bx (+ 40 (* 80 q) (* -20 q q)))
(define r (mc-mod t 3))
(define by (- 202 (* 560 (/ r 3) (- 1 (/ r 3)))))
(define v (- 1 (* 2 (/ r 3))))
(if (< (said) 2)
  (begin
    (wv-block bx 180 36 30 'grey "box")
    (if (< p 2) (arrow (+ bx 18) 216 (- bx 14) 216 'ink 2))
    (text 160 40 "against the motion: cos 180° = -1" 'centre 'small 'bold)
    (if (>= (said) 1) (text 160 64 "friction: W < 0, the box slows" 'centre 'small))))
(if (>= (said) 2)
  (begin
    (circle 160 by 8 'warm)
    (ring 160 by 8 'ink 1)
    (mc-vec 172 by 30 270 'ink "g")
    (mc-vec 148 by (* 40 (abs v)) (if (> v 0) 90 270) 'cool)
    (text 136 (+ by 4) "v" 'right 'small)
    (if (> v 0) (text 300 60 "rising: W < 0" 'right 'body 'bold))
    (if (and (>= (said) 3) (< v 0)) (text 300 60 "falling: W > 0" 'right 'body 'bold))))
```

---

## Lifting a book, slowly

One more. You lift a two-kilogram book straight up, one and a half
meters, at a steady speed.

At a steady speed, the net force is zero. So your lift equals the
book's weight: two times nine point eight, which is nineteen point six
newtons.

Your force and the motion both point up. The angle is zero, and its
cosine is one.

So the work is nineteen point six times one point five: twenty-nine
point four joules. Use the weight in newtons, not the mass in
kilograms.

```figure
(still (wv-surface 220 300 184 #f))
(define by (- 170 (* 60 (clamp (/ (mc-mod (seconds) 5) 4) 0 1))))
(rect 240 by 40 14 'grey)
(frame 240 by 40 14 'ink 1.5)
(text 16 30 "m = 2.0 kg, up 1.5 m, steady" 'small)
(if (>= (said) 1)
  (begin
    (mc-vec 260 by 24 90 'ink "F")
    (mc-vec 260 (+ by 14) 24 270 'ink "mg")
    (text 16 54 "F = m g = 2.0 x 9.8 = 19.6 N" 'small)))
(if (>= (said) 2) (text 16 78 "up and up: cos 0° = 1" 'small))
(if (>= (said) 3)
  (begin
    (text 16 104 "W = 19.6 x 1.5 = 29.4 J" 'body 'bold)
    (text 16 126 "not 2.0 x 1.5: use newtons" 'small)))
```

---

## A wagon's handle

You can feel this yourself. Pull a wagon by a long, low handle, and
most of your pull goes forward.

Lift the handle steeply, and more of your pull just lifts. For the same
pull over the same distance, less work goes into moving the wagon
along.

```figure
(define (wagon y a)
  (let* ((d (deg->rad a)) (hx (+ 120 (* 80 (cos d)))) (hy (- y 20 (* 80 (sin d)))))
    (wv-cart 50 y 70 'grey #f)
    (line 120 (- y 20) hx hy 'ink 2)
    (arrow hx hy (+ hx (* 0.5 (cos d) 60)) (- hy (* 0.5 (sin d) 60)) 'ink 2)
    (arrow 120 (+ y 8) (+ 120 (* 80 (cos d))) (+ y 8) 'cool 1.5)
    (text 300 (- y 4) (string-append (fmt a 0) "°: W = " (fmt (* 100 5 (cos d)) 0) " J") 'right 'small)))
(wagon 100 20)
(if (>= (said) 1) (wagon 210 70))
(caption "100 N pull, 5 m: the dashed part does the work")
```

---

## In short

Work is $W = F d cos(theta)$, in joules.

```say
(say "Work is W equals F d cosine theta, in joules.")
```

A force does no work when nothing moves, or when it acts at right
angles to the motion.

Against the motion, its work is negative. Now practice.

```figure
(math 160 50 "W = F d cos(theta)" 26)
(if (>= (said) 1)
  (begin
    (text 160 110 "d = 0: no work" 'centre 'body)
    (text 160 134 "90°: no work" 'centre 'body)))
(if (>= (said) 2) (text 160 170 "180°: negative work" 'centre 'body 'bold))
```
