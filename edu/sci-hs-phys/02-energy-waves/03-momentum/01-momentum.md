# Momentum

```lesson
(objective "Compute momentum as p = mv, a vector in the direction of the velocity.")
(standards "HS-PS2-2" "HSA-CED.A.4")
(minutes 20)
(keywords "momentum")
```

You learn to compute momentum, and to give it a direction.

A slow truck and a fast baseball are both hard to stop. What makes a
moving object hard to stop depends on both its mass and its velocity.
The product of the two is the object's **momentum**:

$$ p = m v $$

Momentum is measured in kilogram meters per second, kg m/s. It has no
special name of its own.

```sources
(source "OpenStax, College Physics 2e (2022), section 8.1, Linear Momentum and Force")
```

```check
(number
  (ask "A 1,200 kg car moves at 25 m/s (about 56 mph). What is the size of its momentum, in kg m/s?")
  (answer 30000) (unit "kg m/s") (from "1200 * 25")
  (wrong-if 375000 "That is 1/2 m v^2, the kinetic energy in joules. Momentum is m v, with the speed not squared.")
  (wrong-if 48 "That is 1,200 / 25. Momentum is mass times velocity.")
  (hint "p = m v."))
```

---

## Momentum is a vector

Velocity has a direction, so momentum does too: it points the way the
object moves. Along a line, choose one direction as positive. A cart
moving the other way has a negative velocity, and a negative momentum.

Move the sliders. The arrow is the cart's momentum, to scale.

```figure
(define m (slider 'm 1 4 2 "Mass (kg)" 0.5))
(define v (slider 'v -3 3 2 "v (m/s)" 0.5))
(define p (* m v))
(wv-surface 10 310 130 #f)
(wv-cart 125 130 70 'grey (string-append (fmt m 1) " kg"))
(if (> (abs p) 0.01) (arrow 160 70 (+ 160 (* 12 p)) 70 'warm 3))
(text 160 54 "momentum" 'centre 'small)
(arrow 240 196 290 196 'ink 1)
(text 230 186 "+ direction" 'small)
(text 120 200 (string-append "p = m v = " (fmt p 1) " kg m/s") 'centre 'body 'bold)
```

```check
(number
  (ask "A 2.0 kg cart moves at 3.0 m/s in the negative direction. What is its momentum, in kg m/s? Give the sign.")
  (answer -6) (unit "kg m/s") (from "2.0 * (-3.0)")
  (wrong-if 6 "The size is right, but the cart moves the negative way. Momentum has the direction of the velocity, so it is -6.")
  (hint "The velocity is -3.0 m/s.")
  (hint "p = 2.0 * (-3.0)."))
```

---

## Mass or speed

A heavy, slow object can have the same momentum as a light, fast one.
Unlike kinetic energy, momentum grows with the speed itself, not its
square: twice the speed means twice the momentum.

```check
(choice
  (ask "Which has more momentum: a 0.15 kg baseball at 40 m/s, or a 60 kg runner at 0.5 m/s?")
  (right "The runner" (true "60 * 0.5 > 0.15 * 40"))
  (wrong "The baseball, because it is much faster" (false "0.15 * 40 > 60 * 0.5")
    "Speed is only half the story. The ball's p = 0.15 * 40 = 6 kg m/s; the runner's is 60 * 0.5 = 30 kg m/s.")
  (wrong "They are the same" (false "0.15 * 40 = 60 * 0.5")
    "Work out each one: 6 kg m/s and 30 kg m/s are not equal.")
  (hint "Compute m v for each."))
```

---

## Worked example

```example
(example
  (problem "A 0.40 kg ball moving at 10 m/s to the right is hit and moves at 15 m/s to the left. Taking right as positive, what are its momenta before and after?")
  (step "Before: p = 0.40 * 10 = +4.0 kg m/s.")
  (step "After: v = -15 m/s, so p = 0.40 * (-15) = -6.0 kg m/s.")
  (step "The change is -6.0 - 4.0 = -10 kg m/s: the direction counts.")
  (answer "+4.0 kg m/s before, -6.0 kg m/s after"))
```

```example
(example
  (problem "A 70 kg skater has a momentum of 280 kg m/s. How fast is she moving?")
  (step "Rearrange p = m v: v = p / m.")
  (step (number (ask "v, in m/s?") (answer 4) (unit "m/s") (from "280 / 70")
    (wrong-if 19600 "That is p times m. Divide the momentum by the mass.")
    (hint "280 / 70.")))
  (answer "4.0 m/s"))
```

---

## Practice

```check
(number
  (ask "A 9,000 kg truck has the same momentum as a 1,500 kg car moving at 24 m/s. How fast is the truck moving, in m/s?")
  (answer 4) (unit "m/s") (from "1500 * 24 / 9000")
  (wrong-if 144 "That multiplies by the truck's mass ratio instead of dividing. The heavier truck needs a smaller speed for the same momentum.")
  (hint "The car's p = 1,500 * 24 = 36,000 kg m/s.")
  (hint "36,000 / 9,000."))
```

```check
(choice
  (ask "A cart's speed doubles. What happens to its momentum?")
  (right "It doubles" (true "2 * 1 = 2"))
  (wrong "It becomes 4 times as large"
    "That is what kinetic energy does, because of the v^2. Momentum, m v, grows in step with the speed.")
  (wrong "It stays the same, since the mass is the same"
    "The mass is the same, but momentum is mass times velocity, so the faster cart has more.")
  (hint "p = m v. Nothing is squared."))
```

So: momentum is $p = m v$, in kg m/s, pointing the way the object
moves.

# Lecture

## Hard to stop

A slow truck is hard to stop. So is a fast baseball. What do the two
have in common?

Being hard to stop depends on two things: how much mass is moving, and
how fast it moves.

Physics puts the two together into one quantity. It is called
momentum.

```figure
(still
  (wv-surface 10 310 110 #f)
  (wv-surface 10 310 210 #f))
(define t (seconds))
(define tx (+ 10 (* 20 (mc-mod t 10))))
(define bx (+ 10 (* 150 (mc-mod t 2))))
(wv-block tx 70 70 40 'grey "truck")
(circle bx 202 6 'warm)
(ring bx 202 6 'ink 1)
(text 310 60 "heavy, slow" 'right 'small)
(text 310 160 "light, fast" 'right 'small)
(if (>= (said) 1) (text 160 30 "mass and velocity" 'centre 'body))
(if (>= (said) 2) (text 160 136 "momentum" 'centre 'big 'bold))
```

---

## Mass times velocity

Momentum is mass times velocity: $p = m v$.

```say
(say "Momentum is mass times velocity: p equals m v.")
```

Mass in kilograms, times velocity in meters per second, gives
kilogram meters per second. Momentum has no special unit name of its
own.

A car of twelve hundred kilograms, at twenty-five meters per second,
has a momentum of thirty thousand kilogram meters per second.

```figure
(math 160 50 "p = m v" 30)
(if (>= (said) 1) (text 160 96 "kg x m/s = kg m/s" 'centre 'body))
(if (>= (said) 2)
  (begin
    (wv-surface 10 310 190 #f)
    (wv-cart (+ 10 (* 60 (mc-mod (seconds) 4))) 190 60 'grey "car")
    (text 160 226 "1,200 kg x 25 m/s = 30,000 kg m/s" 'centre 'small 'bold)))
```

---

## Momentum has a direction

Velocity has a direction, so momentum does too. It points the way the
object moves.

Along a line, choose one way as positive. Watch this cart roll back and
forth.

Moving right, its momentum is positive. Moving left, the same speed
gives a negative momentum.

So a two-kilogram cart at three meters per second the negative way has
a momentum of minus six.

```figure
(still
  (wv-surface 10 310 150 #f)
  (arrow 240 216 290 216 'ink 1)
  (text 230 206 "+ direction" 'small))
(define ph (mc-mod (seconds) 6))
(define v (if (< ph 3) 3 -3))
(define p (* 2 v))
(define x (if (< ph 3) (+ 60 (* 40 ph)) (- 180 (* 40 (- ph 3)))))
(wv-cart x 150 70 'grey "2 kg")
(if (>= (said) 1)
  (begin
    (arrow (+ x 35) 90 (+ x 35 (* 10 p)) 90 'warm 3)
    (text (+ x 35) 76 "p" 'centre 'small)))
(if (>= (said) 2)
  (text 120 200 (string-append "p = 2 x (" (fmt v 0) ") = " (fmt p 0) " kg m/s") 'centre 'small 'bold))
(if (>= (said) 3) (text 160 30 "minus: the negative way" 'centre 'body 'bold))
```

---

## Mass or speed

A heavy, slow object can have more momentum than a light, fast one.

A baseball of zero point one five kilograms flies at forty meters per
second. Its momentum is six.

A sixty-kilogram runner, moving at only half a meter per second, has
thirty. That is five times the ball's.

Speed is only half the story. Mass is the other half.

```figure
(define t (seconds))
(define bx (+ 20 (* 70 (mc-mod t 2))))
(define rx (+ 20 (* 7 (mc-mod t 20))))
(if (>= (said) 1)
  (begin
    (circle bx 70 5 'warm)
    (ring bx 70 5 'ink 1)
    (text 20 100 "0.15 kg x 40 m/s = 6" 'small)
    (rect 190 62 24 14 'warm)
    (frame 190 62 24 14 'ink 1)))
(if (>= (said) 2)
  (begin
    (circle rx 136 6 'ink)
    (line rx 142 rx 162 'ink 2)
    (line rx 162 (- rx 6) 178 'ink 2)
    (line rx 162 (+ rx 6) 178 'ink 2)
    (line (- rx 8) 150 (+ rx 8) 150 'ink 2)
    (text 20 200 "60 kg x 0.5 m/s = 30" 'small)
    (rect 190 150 120 14 'warm)
    (frame 190 150 120 14 'ink 1)))
(text 250 40 "momentum" 'centre 'small)
(if (>= (said) 3) (text 160 230 "mass counts as much as speed" 'centre 'small 'bold))
```

---

## Not squared

Momentum grows with the speed itself, not with its square. Twice the
speed means twice the momentum.

This is easy to mix up with kinetic energy, one half m v squared.
Double the speed, and the kinetic energy becomes four times as large.

So keep the two apart. Momentum is m times v, and nothing is squared.

```figure
(define v (if (< (mc-mod (seconds) 4) 2) 1 2))
(text 160 40 (string-append "m = 2 kg,  v = " (fmt v 0) " m/s") 'centre 'body 'bold)
(if (>= (said) 1)
  (wv-bars 120 200 100 4 (list (list "p" (* 2 v) 'warm) (list "KE" (* v v) 'cool)))
  (wv-bars 140 200 100 4 (list (list "p" (* 2 v) 'warm))))
(if (>= (said) 2) (text 160 70 "2 x speed:  p x 2,  KE x 4" 'centre 'small))
(caption "p in kg m/s, KE in J")
```

---

## A ball turned round, slowly

Now one slowly, where the direction changes. A ball of zero point four
kilograms moves right at ten meters per second. Right is positive.

Before it is hit, its momentum is zero point four times ten: plus four.

A bat hits it, and it flies left at fifteen meters per second. Its
velocity is minus fifteen, so its momentum is minus six.

The change is minus six, minus four: minus ten. The common mistake is
to say two, from four and six. But turning round counts: the bat had
to stop the ball, then send it back.

```figure
(still
  (line 160 86 160 130 'ink 5)
  (text 160 146 "bat" 'centre 'tiny))
(define ph (mc-mod (seconds) 6))
(define x (if (< ph 2.75) (+ 40 (* 40 ph)) (max 20 (- 150 (* 60 (- ph 2.75))))))
(define p (if (< ph 2.75) 4 -6))
(circle x 108 6 'warm)
(ring x 108 6 'ink 1)
(arrow x 70 (+ x (* 10 p)) 70 'ink 2.5)
(if (>= (said) 1) (text 16 176 "before: 0.40 x 10 = +4.0" 'small))
(if (>= (said) 2) (text 16 196 "after: 0.40 x (-15) = -6.0" 'small))
(if (>= (said) 3) (text 16 222 "change: -6.0 - 4.0 = -10 kg m/s" 'body 'bold))
```

---

## Finding a speed

Turn the formula around to find a speed: v equals p over m.

A seventy-kilogram skater with two hundred eighty kilogram meters per
second is moving at four meters per second.

Or take a car of fifteen hundred kilograms at twenty-four meters per
second. It has thirty-six thousand. A nine-thousand-kilogram truck with
the same momentum needs only four meters per second.

```figure
(define t (seconds))
(math 160 40 "v = p / m" 26)
(if (>= (said) 1) (text 160 84 "280 / 70 = 4.0 m/s" 'centre 'body))
(if (>= (said) 2)
  (begin
    (wv-surface 10 310 160 #f)
    (wv-surface 10 310 222 #f)
    (wv-cart (+ 10 (* 120 (mc-mod t 2))) 160 50 'grey "car")
    (wv-block (+ 10 (* 20 (mc-mod t 10))) 186 80 36 'grey "truck")
    (text 310 124 "36,000 / 1,500 = 24 m/s" 'right 'tiny)
    (text 310 238 "36,000 / 9,000 = 4 m/s" 'right 'tiny)))
```

---

## Why it matters

To stop a moving object, you must take away its momentum. The more it
has, the harder you must push, or the longer.

That is why catching a heavy medicine ball feels so different from
catching a tennis ball thrown at the same speed.

And soon you will see momentum's great trick. When objects collide, and
nothing from outside pushes on them, their total momentum stays the
same.

```figure
(define t (seconds))
(define k (mc-mod t 4.5))
(define t1 (/ 80 60))
(define ax (if (< k t1) (+ 30 (* 60 k)) (+ 110 (* 30 (- k t1)))))
(define bx (if (< k t1) 160 (+ ax 50)))
(if (< (said) 2)
  (begin
    (circle 80 110 22 'grey)
    (ring 80 110 22 'ink 1)
    (text 80 150 "medicine ball" 'centre 'small)
    (arrow 104 110 184 110 'warm 3)
    (circle 240 110 7 'cool)
    (ring 240 110 7 'ink 1)
    (text 240 150 "tennis ball" 'centre 'small)
    (arrow 249 110 263 110 'warm 3)
    (text 160 60 "the same speed" 'centre 'small)
    (if (>= (said) 1) (text 160 190 "more momentum: harder to stop" 'centre 'body 'bold))))
(if (>= (said) 2)
  (begin
    (wv-surface 10 310 190 #f)
    (wv-cart ax 190 50 'grey "A")
    (wv-cart bx 190 50 'grey "B")
    (arrow 130 100 190 100 'warm 3)
    (text 160 86 "total momentum" 'centre 'small)
    (text 160 130 "the same before and after" 'centre 'small 'bold)))
```

---

## In short

Momentum is mass times velocity, in kilogram meters per second.

It points the way the object moves, so it can be negative along a line.

And it grows in step with the speed, not with its square. Now practice.

```figure
(math 160 50 "p = m v" 30)
(if (>= (said) 1)
  (begin
    (wv-surface 40 280 150 #f)
    (wv-cart 130 150 60 'grey #f)
    (arrow 130 100 70 100 'warm 3)
    (text 160 180 "moving left: p < 0" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "2 x speed: 2 x momentum" 'centre 'body 'bold))
```
