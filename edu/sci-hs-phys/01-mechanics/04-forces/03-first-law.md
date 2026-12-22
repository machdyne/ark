# Newton's first law

```lesson
(objective "Use Newton's first law: with no net force, an object keeps its velocity, at rest or moving.")
(standards "HS-PS2-1")
(minutes 25)
(keywords "Newton's first law" "inertia" "equilibrium (of forces)")
```

You can predict what an object does when the forces on it balance: it keeps doing what it was doing.

**Newton's first law**: an object at rest stays at rest, and a moving object keeps moving at the same speed in a straight line, unless a net force acts on it.

A force is not needed to keep something moving. A force is needed to change its velocity: to start it, stop it, speed it up, slow it down or turn it.

```sources
(source "Isaac Newton, Philosophiae Naturalis Principia Mathematica (1687), Axioms, or Laws of Motion: Law I")
```

```check
(choice
  (ask "A hockey puck slides across a perfectly smooth, level surface with no air. Nothing pushes it along. What does it do?")
  (right "It keeps sliding at the same speed in a straight line")
  (wrong "It slows down and stops, because nothing is pushing it"
    "With no net force, the velocity does not change. Real pucks stop because the ice and the air act on them; take those away and it never stops.")
  (wrong "It speeds up"
    "Speeding up is a change in velocity, which needs a net force. Here there is none.")
  (hint "Is there a net force to change its velocity?"))
```

---

## Watch it

The puck slides on a perfectly smooth, level surface. With the push off, the net force on it is 0. Turn on a steady push and watch what changes.

```figure
(define p (toggle 'p "Steady push to the right"))
(still
  (line 10 150 310 150 'ink 2)
  (caption "Real time, to scale: 1 m = 40 units; repeats"))
(define t (mc-mod (seconds) (if p 2.45 7)))
(define x (if p (+ 20 (* 40 (+ (* 1 t) (* 0.5 1.5 t t)))) (+ 20 (* 40 t))))
(rect (- x 14) 136 28 14 'ink)
(text 160 60 (if p "net force: to the right" "net force: 0") 'centre 'small 'bold)
(text 160 84 (string-append "v = " (fmt (if p (+ 1 (* 1.5 t)) 1) 1) " m/s") 'centre 'small)
```

```check
(choice
  (ask "With the push off, what is true of the puck's velocity?")
  (right "It stays at 1 m/s")
  (wrong "It falls toward 0"
    "Read the velocity: it stays 1 m/s. With no net force, nothing changes it.")
  (wrong "It grows"
    "It grows only when you turn on the push, which gives a net force.")
  (hint "Read v with the push off."))
```

---

## Inertia

**Inertia** is an object's tendency to keep its velocity: to stay at rest, or to keep moving. The more mass an object has, the more inertia it has, and the harder it is to change its velocity.

That is why you lurch forward when a car brakes suddenly. The car slows; your body keeps moving forward until the seat belt pulls on you.

```check
(choice
  (ask "Which has more inertia?")
  (right "A 1,500 kg car at rest")
  (wrong "A 0.06 kg tennis ball moving at 50 m/s"
    "Inertia depends on mass, not on speed. The car has far more mass, so its velocity is far harder to change.")
  (wrong "They have the same inertia"
    "Inertia grows with mass. 1,500 kg is much more than 0.06 kg.")
  (hint "Inertia depends on mass."))
```

---

## Equilibrium

An object is in **equilibrium** when the net force on it is 0. Then, by the first law, its velocity does not change. Equilibrium can mean at rest, like a book on a table, or moving at a steady velocity in a straight line, like a car at a steady 25 m/s on a straight, level road.

```figure
(mc-fbd 160 120 2 '((270 40 "down 40 N") (90 40 "up 40 N") (0 20 "push 20 N") (180 20 "back 20 N")))
(caption "A box pushed at a steady velocity: all forces balance")
```

```check
(choice
  (ask "A car drives at a steady 25 m/s along a straight, level road. What is the net force on it?")
  (right "Zero: it is in equilibrium")
  (wrong "Forward, to keep it moving"
    "A net force would change the car's velocity. At a steady velocity, the forward and backward forces balance.")
  (wrong "It cannot be known without the car's mass"
    "A steady velocity in a straight line means no acceleration, so the net force is 0 whatever the mass.")
  (hint "Is its velocity changing?"))
```

---

## A worked example

```example
(example
  (problem "A crate slides across a floor at a steady 2 m/s while a worker pushes it with 150 N. How large is the backward force from the floor?")
  (step "Steady velocity in a straight line: the crate is in equilibrium.")
  (step "So the net force is 0: the forces along the floor balance.")
  (step "The backward force must equal the push.")
  (answer "150 N backward"))
```

Now you finish one.

```check
(number
  (ask "A parachutist falls at a steady 5 m/s. Earth pulls her down with 700 N. How large is the upward force from the air and the parachute?")
  (answer 700) (unit "N") (from "700")
  (wrong-if 0 "She is not at rest, but her velocity is steady. That is equilibrium, so the upward force balances gravity.")
  (wrong-if 1400 "The forces balance, so the upward force equals the 700 N downward pull, not double it.")
  (hint "A steady velocity means a net force of 0."))
```

---

## Practice

```check
(choice
  (ask "A book lies at rest on a table. Which is true?")
  (right "The forces on it balance: it is in equilibrium")
  (wrong "No forces act on it"
    "Gravity pulls the book down and the table pushes it up. They balance, so the net force is 0.")
  (wrong "Gravity is larger than the table's push, but the table holds it"
    "If gravity were larger, the net force would point down and the book would speed up downward.")
  (hint "Is the book's velocity changing?"))
```

```check
(choice
  (ask "A space probe far from any star or planet has its engines off. It moves at 15 km/s. What happens next?")
  (right "It keeps moving at 15 km/s in a straight line")
  (wrong "It slowly stops, because its engines are off"
    "Engines are needed to change velocity, not to keep it. With almost no forces on it, the probe keeps its velocity.")
  (wrong "It drifts toward the nearest planet at once"
    "Far from any star or planet, the pulls of gravity on it are tiny. Its velocity stays almost exactly the same.")
  (hint "Is there a net force on it?"))
```

```check
(choice
  (ask "You stand in a bus that starts forward suddenly. You fall backward relative to the bus. Why?")
  (right "Your body tends to stay at rest while the bus speeds up under you")
  (wrong "The bus pushes you backward"
    "Nothing pushes you backward. Your inertia keeps you where you were while the floor moves forward, so you seem to fall back.")
  (wrong "Gravity pulls you backward"
    "Gravity pulls down, not back. This is inertia: your body resists the change in velocity.")
  (hint "What does inertia tend to do?"))
```

---

So by Newton's first law, an object in equilibrium, with no net force, keeps its velocity, at rest or moving, and its inertia resists any change.

# Lecture

## Push, then let go

Push a heavy box across the floor, and it moves. Stop pushing, and it
soon stops.

So it seems that moving things need a force to keep them going. For a
long time, many people believed exactly that.

But look again. The box does not stop by itself. The floor rubs
against it as it slides. That rubbing is friction, a force, and it
points backward.

```figure
(still (line 20 150 300 150 'ink 2))
(define t (mc-mod (seconds) 7))
(define s (min 1.5 (- t 3)))
(define x (if (< t 3) (+ 40 (* 30 t)) (+ 130 (* 30 s) (* -10 s s))))
(rect x 118 32 32 'paper)
(frame x 118 32 32 'ink 2)
(if (< t 3)
  (begin
    (arrow (- x 40) 134 x 134 'ink 2.5)
    (text (- x 20) 126 "push" 'centre 'tiny)))
(text 160 50
  (if (= (said) 0) "push, then let go"
    (if (= (said) 1) "motion needs a force?" "no: friction stops it"))
  'centre 'body 'bold)
(if (and (>= (said) 2) (>= t 3) (< t 4.5))
  (begin
    (arrow (+ x 24) 162 (- x 6) 162 'warm 2.5)
    (text (+ x 9) 180 "friction" 'centre 'small)))
```

---

## Take the friction away

Now slide three things off with the same speed: a box on carpet, a box
on a smooth floor, and a puck on ice.

The less friction, the farther each one goes before it stops. The puck
glides a long way.

Now imagine a surface with no friction at all, and no air. What would
stop the puck? Nothing. It would slide on and on, at the same speed.

```figure
(still
  (line 20 80 300 80 'ink 1.5)
  (line 20 140 300 140 'ink 1.5)
  (line 20 200 300 200 'ink 1.5)
  (text 24 58 "carpet" 'small)
  (text 24 118 "smooth floor" 'small)
  (text 24 178 "ice" 'small))
(define t (mc-mod (seconds) 8))
(define (slide y a)
  (let* ((tc (min t (/ 60 a))) (x (+ 40 (* 60 tc) (* -0.5 a tc tc))))
    (rect x (- y 16) 16 16 'grey)
    (frame x (- y 16) 16 16 'ink 1)))
(slide 80 60)
(slide 140 20)
(if (>= (said) 2)
  (let ((x (+ 40 (mc-mod (* 60 (seconds)) 240))))
    (rect x 184 16 16 'grey)
    (frame x 184 16 16 'ink 1)
    (text 296 178 "no friction: on and on" 'right 'small 'bold))
  (slide 200 8))
(if (>= (said) 1) (text 160 36 "less friction: farther" 'centre 'small 'bold))
```

---

## Galileo's ramps

In the 1600s, Galileo Galilei reasoned about this with ramps.
Let a ball roll down one ramp and up another. Without friction, it
climbs back to the height it started from.

Make the second ramp less steep. The ball still climbs to the same
height, but it rolls farther to get there.

Now lay the second ramp flat. The ball can never get back up to its
starting height. So, Galileo argued, it would roll on forever.

```figure
(still
  (line 30 60 110 180 'ink 2)
  (line 20 60 300 60 'grey 1)
  (text 160 52 "start height" 'centre 'tiny))
(define ph (if (>= (said) 2) 2 (if (>= (said) 1) 1 0)))
(define ex (if (= ph 0) 190 (if (= ph 1) 290 300)))
(define ey (if (= ph 2) 180 60))
(define T2 (if (= ph 0) 1.5 2.25))
(define cyc (if (= ph 2) 2.45 (+ 2.5 T2)))
(define t (mc-mod (seconds) cyc))
(define t2 (- t 1.5))
(define f (- 1 (min 1 (/ t2 T2))))
(define u (if (< t 1.5) (* (/ t 1.5) (/ t 1.5)) (- 1 (* f f))))
(define bx (if (< t 1.5) (lerp 30 110 u) (if (= ph 2) (min 290 (+ 110 (* 192 t2))) (lerp 110 ex u))))
(define by (if (< t 1.5) (lerp 60 180 u) (if (= ph 2) 180 (lerp 180 ey u))))
(line 110 180 ex ey 'ink 2)
(circle bx (- by 6) 6 'warm)
(ring bx (- by 6) 6 'ink 1)
(text 160 36
  (if (= ph 0) "down, then up to the same height"
    (if (= ph 1) "gentler: farther, same height" "flat: it never stops"))
  'centre 'small 'bold)
```

---

## Newton's first law

In 1687, Isaac Newton made this the first of his laws of motion.

An object at rest stays at rest, and a moving object keeps moving at
the same speed in a straight line, unless a net force acts on it.

So a force is not needed to keep something moving. A force is needed
to change its velocity: to start it, stop it, speed it up, slow it
down, or turn it.

```figure
(still
  (text 160 40 "Newton's first law, 1687" 'centre 'body 'bold)
  (line 20 205 300 205 'ink 1.5))
(define x (+ 40 (mc-mod (* 50 (seconds)) 240)))
(rect x 193 20 12 'ink)
(if (>= (said) 1)
  (begin
    (text 160 74 "at rest: stays at rest" 'centre 'small)
    (text 160 94 "moving: same speed, straight line" 'centre 'small)
    (text 160 114 "unless a net force acts" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 148 "a force changes velocity:" 'centre 'small)
    (text 160 168 "start, stop, faster, slower, turn" 'centre 'small 'bold)))
```

---

## Turning is a change too

Velocity has a direction. So a change of direction is a change of
velocity, even at a steady speed.

Swing a puck around on a string, on smooth ice. The string pulls it
toward the middle, and that pull keeps it turning.

Now cut the string. With no net force left, the puck goes straight on,
in the direction it was moving at that moment. It does not keep
curving.

```figure
(still
  (ring 120 120 60 'grey 1)
  (circle 120 120 3 'ink))
(define t (if (>= (said) 2) (mc-mod (seconds) 6.5) (seconds)))
(define cut (and (>= (said) 2) (>= t 4)))
(define th (if (>= (said) 2) (+ (/ pi -2) (* 1.5 (- (min t 4) 4))) (* 1.5 t)))
(define px (if cut (+ 120 (* 90 (- t 4))) (+ 120 (* 60 (cos th)))))
(define py (if cut 180 (- 120 (* 60 (sin th)))))
(if (not cut) (line 120 120 px py 'ink 1))
(if (and (>= (said) 1) (not cut))
  (arrow px py (+ px (* 0.4 (- 120 px))) (+ py (* 0.4 (- 120 py))) 'warm 2))
(if (< px 290)
  (begin
    (circle px py 7 'grey)
    (ring px py 7 'ink 1)))
(text 300 40 (if (= (said) 0) "turning: velocity changes" "the string pulls inward") 'right 'small)
(if (>= (said) 2) (text 300 60 "cut: straight on" 'right 'small 'bold))
```

---

## Inertia

The tendency of an object to keep its velocity has a name: inertia.
The more mass something has, the more inertia it has, and the harder
its velocity is to change.

You feel your own inertia in a car. When the car brakes hard, it slows
down, but your body keeps moving forward, until the seat belt pulls on
you.

That is what a seat belt is for. Without one, you would keep going
until something else stopped you, like the dashboard or the
windshield. Always wear it.

```figure
(still
  (line 20 170 300 170 'ink 1.5)
  (text 160 50 "inertia: it keeps its velocity" 'centre 'small 'bold))
(define t (mc-mod (seconds) 5))
(define tau (clamp (- t 2) 0 1))
(define cx (if (< t 2) (+ 40 (* 60 t)) (+ 160 (* 60 tau) (* -30 tau tau))))
(define off (if (< t 2) 0 (min 8 (* 30 tau tau))))
(rect cx 130 90 28 'paper)
(frame cx 130 90 28 'ink 2)
(frame (+ cx 10) 112 50 18 'ink 1.5)
(circle (+ cx 18) 162 8 'ink)
(circle (+ cx 72) 162 8 'ink)
(circle (+ cx 32 off) 121 5 'grey)
(text 160 70 (if (= (said) 0) "more mass: more inertia" "the car brakes; you keep going") 'centre 'small)
(if (>= (said) 2)
  (begin
    (line (+ cx 26) 116 (+ cx 44) 134 'warm 2)
    (text 160 204 "the belt stops you: wear it" 'centre 'small 'bold)))
```

---

## Equilibrium

When the net force on an object is zero, we say it is in equilibrium.
By the first law, its velocity does not change.

A book resting on a table is in equilibrium. So is a car driving at a
steady 25 meters per second, on a straight, level road.

The road pushes the car forward through its wheels. The air pushes
back just as hard. If the forward push were bigger, the car would
speed up.

A common mistake is to think a moving car needs a net forward force to
keep going. It does not. A net force would change its speed.

```figure
(still
  (mc-fbd 160 95 1.6 '((270 30 "Earth") (90 30 "road: up") (0 22 "road: forward") (180 22 "air")))
  (line 20 205 300 205 'ink 1.5))
(text 24 40 "net force 0" 'small 'bold)
(if (>= (said) 1)
  (begin
    (mc-cart (+ 40 (mc-mod (* 50 (seconds)) 220)) 205 'grey)
    (text 300 176 "steady 25 m/s" 'right 'small)))
(if (>= (said) 2) (text 24 60 "forward = back" 'small))
(if (>= (said) 3) (text 24 176 "no net force needed" 'small 'bold))
```

---

## An example, slowly

A sled is pulled across snow at a steady 3 meters per second. The rope
pulls forward with 80 newtons. How big is the friction from the snow?

A steady speed in a straight line means equilibrium. So the net force
is zero, and the forces along the snow must balance.

So friction is 80 newtons, backward. Not zero: with no friction, the
80 newton pull would make the sled speed up.

Now pull with 100 newtons, and say friction stays at 80. The net force
is 20 newtons forward, and the sled speeds up. Newton's second law will
tell you by how much.

```figure
(still (line 20 150 300 150 'ink 2))
(define t (seconds))
(define x (if (>= (said) 3)
  (let ((u (mc-mod t 4))) (+ 40 (* 20 u) (* 5 u u)))
  (+ 40 (mc-mod (* 40 t) 150))))
(rect x 126 40 16 'grey)
(frame x 126 40 16 'ink 1.5)
(line x 146 (+ x 44) 146 'ink 2)
(arrow (+ x 44) 110 (+ x 84) 110 'ink 2.5)
(text (+ x 64) 102 (if (>= (said) 3) "100 N" "80 N") 'centre 'small)
(arrow (+ x 20) 166 (- x 20) 166 'warm 2.5)
(text x 184 (if (>= (said) 2) "friction: 80 N" "friction: ?") 'left 'small)
(text 24 40 "steady 3 m/s, rope 80 N" 'small)
(if (>= (said) 1) (text 24 60 "steady: net force 0" 'small))
(if (= (said) 2) (text 24 80 "friction = 80 N, backward" 'small 'bold))
(if (>= (said) 3) (text 24 80 "pull 100 N: net 20 N forward" 'small 'bold))
```

---

## In short

With no net force, an object keeps its velocity: at rest, or moving
at a steady speed in a straight line.

A force is needed to change velocity, not to keep it. Inertia is the
tendency to keep it, and it grows with mass.

When the forces balance, the object is in equilibrium. Next, you
practice.

```figure
(still (text 160 50 "no net force:" 'centre 'big 'bold))
(text 160 80 "velocity stays the same" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 120 "a force changes velocity" 'centre 'body)
    (text 160 144 "inertia grows with mass" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "balanced: equilibrium" 'centre 'body 'bold))
```

```sources
(source "Isaac Newton, Principia (1687), Axioms, or Laws of Motion: Law I")
(source "Galileo Galilei, Dialogue Concerning the Two Chief World Systems (1632)")
```
