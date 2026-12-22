# Conservation of momentum

```lesson
(objective "Use the conservation of momentum to find a velocity after two objects interact.")
(standards "HS-PS2-2")
(minutes 25)
(keywords "conservation of momentum")
```

You learn to predict how objects move after they collide or push on
each other, from the fact that their total momentum stays the same.

When two carts collide, each pushes on the other. By Newton's third
law the two forces are equal and opposite, and they act for the same
time. So the impulses are equal and opposite: what one cart gains in
momentum, the other loses.

That gives the law of **conservation of momentum**: in an isolated
system, with no net external force, the total momentum stays the same.

$$ m_1 v_1 + m_2 v_2 = m_1 u_1 + m_2 u_2 $$

Here $v_1$ and $v_2$ are the velocities before, and $u_1$ and $u_2$ the
velocities after.

```sources
(source "OpenStax, College Physics 2e (2022), section 8.3, Conservation of Momentum")
```

```check
(choice
  (ask "Two ice skaters push off each other. Why is their total momentum the same before and after?")
  (right "Their pushes on each other are equal and opposite, so the changes in momentum cancel")
  (wrong "Because neither skater feels a force"
    "Each skater feels a real push and changes velocity. The two changes are equal and opposite, so the total does not change.")
  (wrong "Because they have the same mass"
    "Conservation does not need equal masses. Whatever the masses, the internal forces are equal and opposite.")
  (hint "Think about Newton's third law."))
```

---

## Carts that stick together

Cart A rolls at 2.0 m/s into cart B, which is at rest. They stick
together. Change the masses and watch: the total momentum is the same
before and after.

```figure
(still (wv-surface 10 310 150 #f))
(define m1 (slider 'm1 1 3 2 "Cart A (kg)" 0.5))
(define m2 (slider 'm2 1 3 1 "Cart B (kg)" 0.5))
(define t (modulo (seconds) 3.2))
(define vf (/ (* 2 m1) (+ m1 m2)))
(define after (> t 1.2))
(define x1 (if after (+ 80 (* 25 vf (- t 1.2))) (+ 20 (* 50 t))))
(define x2 (if after (+ 120 (* 25 vf (- t 1.2))) 120))
(define v1 (if after vf 2))
(define v2 (if after vf 0))
(wv-cart x1 150 40 'warm "A")
(wv-cart x2 150 40 'cool "B")
(wv-varrow (+ x1 20) 100 v1 15 'ink)
(wv-varrow (+ x2 20) 80 v2 15 'ink)
(text 160 30 (string-append "p of A = " (fmt (* m1 v1) 1) ", p of B = " (fmt (* m2 v2) 1)) 'centre 'small)
(text 160 50 (string-append "total p = " (fmt (+ (* m1 v1) (* m2 v2)) 1) " kg m/s") 'centre 'small 'bold)
(text 160 190 (string-append "after: " (fmt vf 2) " m/s together") 'centre 'small)
(caption "Real time; the track is about 12 m long.")
```

```check
(number
  (ask "Set A to 2.0 kg and B to 2.0 kg. At what speed do the carts move together, in m/s?")
  (answer 1) (unit "m/s") (from "2.0 * 2.0 / (2.0 + 2.0)")
  (wrong-if 2 "That is A's speed before. After they stick, 4.0 kg share the same 4.0 kg m/s of momentum.")
  (wrong-if 0 "Momentum cannot vanish. The 4.0 kg m/s that A brought is shared by both carts.")
  (hint "Total p before: 2.0 * 2.0 = 4.0 kg m/s.")
  (hint "After: (2.0 + 2.0) v = 4.0."))
```

---

## Using it

1. Choose a positive direction.
2. Add up the momentum of every object before.
3. Write the momentum after with the unknown velocity.
4. Set them equal and solve.

```example
(example
  (problem "A 1,500 kg car moving at 20 m/s rear-ends a 1,000 kg car moving at 10 m/s the same way. They lock together. How fast do they move just after?")
  (step "Before: 1,500 * 20 + 1,000 * 10 = 30,000 + 10,000 = 40,000 kg m/s.")
  (step "After: (1,500 + 1,000) v = 2,500 v.")
  (step "v = 40,000 / 2,500 = 16 m/s, the way they were going.")
  (answer "16 m/s"))
```

```example
(example
  (problem "A 60 kg skater at 4.0 m/s grabs a 40 kg skater who is standing still. How fast do they glide together?")
  (step "Before: 60 * 4.0 + 40 * 0 = 240 kg m/s.")
  (step (number (ask "v after, in m/s?") (answer 2.4) (unit "m/s") (from "240 / (60 + 40)")
    (wrong-if 6 "That divides by 40 kg only. Both skaters move together after, so divide by 100 kg.")
    (hint "240 / 100.")))
  (answer "2.4 m/s"))
```

---

## Head-on

When objects move toward each other, one velocity is negative. Their
momenta partly cancel.

```check
(number
  (ask "A 2.0 kg cart at +3.0 m/s meets a 1.0 kg cart at -3.0 m/s head-on. They stick. What is their velocity after, in m/s? Give the sign.")
  (answer 1) (unit "m/s") (from "(2.0 * 3.0 + 1.0 * (-3.0)) / (2.0 + 1.0)")
  (wrong-if 3 "That adds the momenta as if both moved the same way. The 1.0 kg cart moves in the negative direction: its momentum is -3.0.")
  (wrong-if 0 "The speeds are equal, but the masses are not. Total p = 6.0 - 3.0 = +3.0 kg m/s.")
  (hint "Total p = 2.0 * 3.0 + 1.0 * (-3.0).")
  (hint "Divide by the total mass, 3.0 kg."))
```

---

## Practice

```check
(number
  (ask "A 0.020 kg ball of clay moving at 10 m/s hits a 0.18 kg block at rest on ice and sticks. How fast does the block move off, in m/s?")
  (answer 1) (unit "m/s") (from "0.020 * 10 / (0.020 + 0.18)")
  (wrong-if 1.11 "That divides by the block's mass only. The clay sticks, so it moves with the block: divide by 0.20 kg.")
  (hint "Momentum before: 0.020 * 10 = 0.20 kg m/s.")
  (hint "After: (0.20 kg) v."))
```

```check
(choice
  (ask "A truck and a small car collide head-on. Which is true?")
  (right "The car's change in momentum is as large as the truck's, in the opposite direction")
  (wrong "The truck's momentum changes more, because it is bigger"
    "The two forces are equal and opposite and act for the same time. The changes in momentum are equal in size; the car's velocity changes more because its mass is smaller.")
  (wrong "The truck feels a smaller force than the car"
    "By the third law, the forces are equal in size. The car is hurt more because the same force changes its velocity more.")
  (hint "Equal and opposite forces, for the same time."))
```

So: in an isolated system the total momentum before equals the total
momentum after, so you can solve for an unknown velocity.

# Lecture

## Equal and opposite

When two carts collide, each pushes on the other. By Newton's third
law, the two pushes are equal in size and opposite in direction.

They also last exactly the same time: the time the carts are touching.
So the two impulses are equal and opposite.

An impulse is a change in momentum. So whatever momentum one cart
gains, the other loses. Add the two, and the total does not change.

```figure
(still
  (wv-surface 10 310 150 #f)
  (text 24 80 "2 kg each" 'small))
(define t (mc-mod (seconds) 4))
(define ax (min 100 (+ 20 (* 50 t))))
(define bx (if (< t 1.6) 140 (+ 140 (* 50 (- t 1.6)))))
(wv-cart ax 150 40 'warm "A")
(wv-cart bx 150 40 'cool "B")
(if (and (> t 1.4) (< t 2.2))
  (begin
    (arrow 140 104 110 104 'ink 2.5)
    (arrow 140 104 170 104 'ink 2.5)
    (text 110 96 "on A" 'centre 'tiny)
    (text 170 96 "on B" 'centre 'tiny)))
(text 160 40 "equal and opposite pushes" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 60 "for the same time" 'centre 'small))
(if (>= (said) 2) (text 160 200 "A: -4   B: +4   total: the same" 'centre 'small 'bold))
```

---

## An isolated system

This holds for an isolated system: a group of objects with no net
force on it from outside.

Forces inside the system, between its own parts, always come in equal
and opposite pairs. They move momentum around, but never change the
total.

In symbols, $m_1 v_1 + m_2 v_2 = m_1 u_1 + m_2 u_2$. The v's are the
velocities before, and the u's the velocities after.

```say
(say "In symbols: m one v one, plus m two v two, equals m one u one, plus m two u two. The v's are the velocities before, and the u's the velocities after.")
```

On a level track, gravity and the track's push cancel. If friction is
small, the two carts are very nearly an isolated system.

```figure
(still
  (wv-surface 10 310 150 #f)
  (wv-cart 80 150 50 'warm "A")
  (wv-cart 170 150 50 'cool "B"))
(text 160 36 "the system: A and B" 'centre 'small 'bold)
(frame 50 96 220 52 'grey 1)
(if (>= (said) 1)
  (begin
    (arrow 150 114 128 114 'ink 2)
    (arrow 150 114 172 114 'ink 2)
    (text 160 190 "inside forces: in pairs" 'centre 'small)))
(if (>= (said) 2) (math 160 70 "m_1 v_1 + m_2 v_2 = m_1 u_1 + m_2 u_2" 16))
(if (>= (said) 3)
  (begin
    (arrow 95 156 95 182 'grey 1.5)
    (arrow 115 182 115 156 'grey 1.5)
    (arrow 185 156 185 182 'grey 1.5)
    (arrow 205 182 205 156 'grey 1.5)
    (text 160 210 "outside: up and down cancel" 'centre 'small 'bold)))
```

---

## Carts that stick

Cart A, 3 kilograms at 2 meters per second, rolls into cart B, 1
kilogram at rest. They stick together.

Momentum before: 3 times 2, plus 1 times 0. That is 6 kilogram meters
per second.

After, 4 kilograms move together with that same 6. So their speed is 6
over 4: 1.5 meters per second.

A common slip is to divide by A's mass alone. After they stick, both
carts move, so divide by the total mass.

```figure
(still (wv-surface 10 310 150 #f))
(define t (mc-mod (seconds) 6))
(define stuck (> t 2.25))
(define ax (if stuck (+ 110 (* 30 (- t 2.25))) (+ 20 (* 40 t))))
(define bx (if stuck (+ 150 (* 30 (- t 2.25))) 150))
(wv-cart ax 150 40 'warm "3 kg")
(wv-cart bx 150 36 'cool "1 kg")
(wv-varrow (+ ax 20) 100 (if stuck 1.5 2) 20 'ink)
(wv-varrow (+ bx 18) 84 (if stuck 1.5 0) 20 'ink)
(if (>= (said) 1) (text 160 190 "before: 3 x 2 + 1 x 0 = 6 kg m/s" 'centre 'small))
(if (>= (said) 2) (text 160 210 "after: 4 v = 6, so v = 1.5 m/s" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 40 "divide by the total mass: 4 kg" 'centre 'small 'bold))
```

---

## Two cars, slowly

A 1,200 kilogram car at 15 meters per second rear-ends an 800
kilogram car moving at 5 meters per second, the same way. They lock
together. How fast do they move just after?

Take forward as positive. Before: 1,200 times 15 is 18,000, and 800
times 5 is 4,000. The total is 22,000 kilogram meters per second.

After: the two cars together, 2,000 kilograms, at some speed v. So
2,000 v equals 22,000.

So v is 11 meters per second, forward. That is between the two speeds
before, as it should be.

```figure
(text 24 34 "1,200 kg at 15 m/s  +  800 kg at 5 m/s" 'small)
(if (>= (said) 1)
  (begin
    (text 24 62 "1,200 x 15 = 18,000" 'body)
    (text 24 86 "800 x 5 = 4,000" 'body)
    (text 24 110 "total: 22,000 kg m/s" 'body 'bold)))
(if (>= (said) 2) (text 24 140 "2,000 v = 22,000" 'body))
(if (>= (said) 3)
  (begin
    (text 24 170 "v = 11 m/s, forward" 'body 'bold)
    (text 24 194 "between 5 and 15: sensible" 'small)))
```

---

## Head-on

When objects move toward each other, one velocity is negative, and
their momenta partly cancel.

Say a 3 kilogram cart at plus 2 meters per second meets a 1 kilogram
cart at minus 4. Their momenta are plus 6 and minus 4.

The total is plus 2. If they stick, 4 kilograms share it: plus 0.5
meters per second. They drift off slowly, the way the heavier cart was
going.

Forget the minus sign, and you get 10 over 4, which is 2.5. Far too
fast.

```figure
(still (wv-surface 10 310 150 #f))
(define t (mc-mod (seconds) 5))
(define hit (> t 1.667))
(define ax (if hit (+ 86.7 (* 10 (- t 1.667))) (+ 20 (* 40 t))))
(define bx (if hit (+ 126.7 (* 10 (- t 1.667))) (- 260 (* 80 t))))
(wv-cart ax 150 40 'warm "3 kg")
(wv-cart bx 150 36 'cool "1 kg")
(wv-varrow (+ ax 20) 100 (if hit 0.5 2) 10 'ink)
(wv-varrow (+ bx 18) 84 (if hit 0.5 -4) 10 'ink)
(if (>= (said) 1) (text 160 190 "p: +6 and -4" 'centre 'small))
(if (>= (said) 2) (text 160 210 "total +2: v = 2 / 4 = +0.5 m/s" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 40 "no sign: 10 / 4 = 2.5, wrong" 'centre 'small))
```

---

## Pushing apart

Momentum is kept when things push apart, too. Two skaters stand still
on ice, so their total momentum is zero.

They push off each other. Afterward the total must still be zero, so
they move off in opposite directions, and their momenta cancel.

Say one skater has 50 kilograms and moves off at 3 meters per second:
a momentum of 150. The other, 75 kilograms, must carry minus 150. That
is 2 meters per second, the other way. The lighter skater goes faster.

```figure
(still (line 20 170 300 170 'ink 1.5))
(define t (max 0 (- (mc-mod (seconds) 3.5) 1)))
(define sx (+ 172 (* 45 t)))
(define bx (- 148 (* 30 t)))
(define (skater x r lab)
  (circle x 118 r 'grey)
  (ring x 118 r 'ink 1)
  (line x 128 x 156 'ink 3)
  (line x 156 (- x 6) 170 'ink 2)
  (line x 156 (+ x 6) 170 'ink 2)
  (text x 100 lab 'centre 'tiny))
(skater sx 7 "50 kg")
(skater bx 9 "75 kg")
(text 160 40 (if (>= (said) 2) "150 - 150 = 0" "total p = 0") 'centre 'small 'bold)
(if (and (>= (said) 1) (> t 0))
  (begin
    (arrow sx 84 (+ sx 36) 84 'ink 2)
    (arrow bx 84 (- bx 24) 84 'ink 2)))
(if (>= (said) 2) (text 160 200 "50 x 3 = 150    75 x 2 = 150" 'centre 'small))
```

---

## Rockets

This is how a rocket moves. Its engine pushes hot gas out of the back,
very fast. The gas gets momentum backward, so the rocket gets the same
amount forward.

A rocket pushes only on its own gas, so it needs nothing outside to
push against. It works in empty space, beyond the air.

You can feel the same push back when water rushes out of a garden
hose.

```figure
(define t (mc-mod (seconds) 5))
(define rx (+ 40 (* 7.5 t t)))
(poly (list rx 112 (+ rx 40) 112 (+ rx 56) 120 (+ rx 40) 128 rx 128) 'grey)
(path (list rx 112 (+ rx 40) 112 (+ rx 56) 120 (+ rx 40) 128 rx 128 rx 112) 'ink 1.5)
(for-range 0 5
  (lambda (i)
    (let ((gx0 (- rx 6 (* 12 (mc-mod (+ (* 6 t) i) 5)))))
      (if (> gx0 20) (circle gx0 (+ 120 (* 3 (sin (+ i (* 5 t))))) 3 'warm)))))
(text 160 50 "gas back, rocket forward" 'centre 'small 'bold)
(arrow 150 190 90 190 'warm 2.5)
(text 120 180 "gas" 'centre 'small)
(arrow 170 190 230 190 'ink 2.5)
(text 200 180 "rocket" 'centre 'small)
(if (>= (said) 1) (text 160 70 "no air needed" 'centre 'small))
(if (>= (said) 2) (text 160 212 "a hose pushes back, too" 'centre 'small))
```

---

## Energy is not kept

Momentum is kept in every collision like these. Kinetic energy is not.

Go back to the carts that stuck. Before, cart A had one half times 3
times 2 squared: 6 joules. After, 4 kilograms at 1.5 meters per second
have one half times 4 times 2.25: only 4.5 joules.

The missing 1.5 joules went into bending, sound and warmth as the
carts locked together. The momentum, though, was all still there.

```figure
(still
  (line 30 180 290 180 'ink 1.5)
  (text 75 50 "momentum" 'centre 'small 'bold)
  (text 225 50 "kinetic energy" 'centre 'small 'bold)
  (text 60 196 "before" 'centre 'tiny)
  (text 92 196 "after" 'centre 'tiny)
  (text 210 196 "before" 'centre 'tiny)
  (text 242 196 "after" 'centre 'tiny)
  (rect 48 84 24 96 'warm)
  (rect 80 84 24 96 'warm)
  (rect 198 84 24 96 'cool)
  (rect 230 108 24 72 'cool))
(if (>= (said) 1)
  (begin
    (text 60 78 "6" 'centre 'small)
    (text 92 78 "6" 'centre 'small)
    (text 210 78 "6 J" 'centre 'small)
    (text 242 102 "4.5 J" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "1.5 J: bending, sound, warmth" 'centre 'small 'bold))
```

---

## In short

In an isolated system, the total momentum before equals the total
momentum after.

That is because the forces between the objects are equal and opposite,
and act for the same time.

To use it: choose a positive direction, add up the momenta before, and
solve for the velocity after. Next, you practice.

```figure
(still (math 160 56 "m_1 v_1 + m_2 v_2 = m_1 u_1 + m_2 u_2" 18))
(if (>= (said) 1) (text 160 110 "equal and opposite pushes" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 150 "+ direction, total before," 'centre 'small)
    (text 160 170 "then solve for after" 'centre 'small 'bold)))
```
