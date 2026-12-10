# Forces

```lesson
(objective "Describe a force as a push or pull with a magnitude and a direction, measured in newtons, and find the net force.")
(standards "HS-PS2-1")
(minutes 25)
(keywords "force" "newton (unit)" "net force")
```

You can describe the pushes and pulls on an object and add them into one.

A **force** is a push or a pull on an object by another object. A hand pushes a door; a rope pulls a sled; Earth's gravity pulls a falling ball. A force has a magnitude and a direction, so it is a vector, drawn as an arrow.

```check
(choice
  (ask "Which of these is a force?")
  (right "A magnet pulling a paper clip")
  (wrong "The speed of a moving car"
    "Speed describes how an object moves. A force is a push or pull by one object on another.")
  (wrong "The mass of a rock"
    "Mass is how much matter the rock has. It is a scalar, not a push or pull.")
  (hint "Look for one object pushing or pulling on another."))
```

---

## The newton

The SI unit of force is the **newton** (N), named after Isaac Newton. One newton is the force that gives a 1 kg mass an acceleration of 1 m/s², so

$$ 1 N = 1 kg m/s^2 $$

A newton is about the pull of gravity on a 100 g apple. In US customary units forces are measured in pounds: 1 lb is about 4.45 N.

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), table 4: the newton, kg m s^-2")
(source "NIST Special Publication 811 (2008), Appendix B: pound-force = 4.448222 N")
```

```check
(number
  (ask "A push of 20 lb is about how many newtons? Use 1 lb = 4.45 N.")
  (answer 89) (unit "N") (from "20 * 4.45")
  (wrong-if 4.49 "That divides 20 by 4.45. A newton is smaller than a pound, so there are more newtons than pounds.")
  (hint "Each pound is 4.45 N."))
```

---

## Net force

Usually several forces act on an object at once. The **net force** is their vector sum: all the forces on the object added tip to tail. It is the net force that changes the object's motion.

Two people push a box along a line. Move the sliders. Right is +.

```figure
(define a (slider 'a 0 60 40 "Right push (N)" 5))
(define b (slider 'b 0 60 25 "Left push (N)" 5))
(rect 140 70 40 40 'paper)
(frame 140 70 40 40 'ink 2)
(line 20 110 300 110 'ink 1.5)
(if (> a 0) (arrow (- 140 (* 2 a)) 90 140 90 'ink 2.5))
(if (> b 0) (arrow (+ 180 (* 2 b)) 90 180 90 'ink 2.5))
(text 70 66 (string-append (fmt a 0) " N") 'centre 'small)
(text 250 66 (string-append (fmt b 0) " N") 'centre 'small)
(define n (- a b))
(text 160 150 (string-append "net force: " (if (> n 0) "+" "") (fmt n 0) " N") 'centre 'body 'bold)
(if (not (= n 0)) (mc-vec 160 175 (* 2 (abs n)) (if (> n 0) 0 180) 'ink))
(caption "Arrows to scale: 1 unit = 0.5 N")
```

```check
(number
  (ask "One person pushes a box right with 40 N, the other left with 25 N. What is the net force, with right as +?")
  (answer 15) (unit "N") (from "40 - 25")
  (wrong-if 65 "The pushes are in opposite directions, so one counts as negative: 40 + (-25).")
  (wrong-if -15 "The larger push is to the right, so the net force points right: +15 N.")
  (hint "Left is negative."))
```

---

## Balanced and unbalanced

When the forces on an object add to zero, they are **balanced**, and the net force is 0. When they do not, they are unbalanced, and the net force changes the object's velocity.

A tug of war with 300 N on each side has a net force of 0: the rope does not speed up either way.

```check
(choice
  (ask "Set both pushes to 30 N. What is true?")
  (right "The net force is 0: the forces are balanced")
  (wrong "The net force is 60 N"
    "The pushes point in opposite directions, so they cancel: 30 + (-30) = 0.")
  (wrong "The box must be at rest"
    "A net force of 0 means the velocity does not change. A box already sliding would keep sliding.")
  (hint "Add them with signs."))
```

---

## Forces at right angles

Forces at right angles add like any vectors: tip to tail, with the Pythagorean theorem for the size.

```example
(example
  (problem "A sled is pulled 30 N east by one rope and 40 N north by another. What is the net force?")
  (step "The forces are at a right angle, so draw them tip to tail.")
  (step "F = sqrt(30^2 + 40^2) = sqrt(900 + 1,600) = sqrt(2,500).")
  (step "F = 50 N, pointing between east and north.")
  (answer "50 N, north of east"))
```

Now you finish one.

```check
(number
  (ask "A boat is pushed 12 N north by the wind and 5 N east by the water. What is the size of the net force?")
  (answer 13) (unit "N") (from "sqrt(12^2 + 5^2)")
  (wrong-if 17 "The forces are at a right angle, so they do not simply add. Use the Pythagorean theorem.")
  (wrong-if 7 "Subtracting is only for opposite directions. North and east are at a right angle.")
  (hint "sqrt(144 + 25)."))
```

---

## Practice

```check
(number
  (ask "Three forces act on a cart along a line: +50 N, -20 N and -30 N. What is the net force?")
  (answer 0) (unit "N") (from "50 - 20 - 30")
  (wrong-if 100 "Forces in opposite directions take away from each other. Add them with their signs.")
  (hint "50 + (-20) + (-30)."))
```

```check
(number
  (ask "A force of 900 N is about how many pounds? Use 1 lb = 4.45 N, and round to the nearest pound.")
  (answer 202) (within 0.6) (unit "lb") (from "900 / 4.45")
  (wrong-if 4005 "That multiplies. A pound is bigger than a newton, so there are fewer pounds than newtons.")
  (hint "Divide by 4.45."))
```

```check
(choice
  (ask "A force is a vector. What does that mean for adding two forces of 10 N each?")
  (right "Their sum can be anything from 0 N to 20 N, depending on their directions")
  (wrong "Their sum is always 20 N"
    "Only forces in the same direction add to 20 N. Opposite forces cancel, and forces at an angle give something between.")
  (hint "Think of a tug of war."))
```

---

So a force is a push or pull measured in newtons, and the net force is the vector sum of all the forces on an object.

# Lecture

## Pushes and pulls

A force is a push or a pull on one object by another object.

A hand pushes a door. A rope pulls a sled. And the Earth pulls on a
falling ball, without even touching it.

Each of these forces has a size and a direction. So a force is a
vector, and we draw it as an arrow.

```figure
(define t (seconds))
(define m (mc-mod t 1.5))
(text 160 30 "a push or a pull, by another object" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (frame 30 70 34 90 'ink 2)
    (dot 56 115)
    (arrow 110 115 66 115 'ink 2.5)
    (text 88 106 "hand" 'centre 'tiny)
    (text 47 180 "door" 'centre 'small)
    (path '(120 150 170 150 176 142) 'ink 2)
    (rect 124 136 44 10 'grey)
    (line 170 140 200 140 'ink 1)
    (arrow 200 140 232 140 'ink 2.5)
    (text 150 180 "sled" 'centre 'small)
    (circle 280 (+ 50 (* 30 m m)) 7 'warm)
    (arrow 280 (+ 60 (* 30 m m)) 280 (+ 90 (* 30 m m)) 'ink 2)
    (text 280 180 "ball" 'centre 'small)
    (text 280 196 "Earth pulls" 'centre 'tiny)))
(if (>= (said) 2) (text 160 224 "each has a size and a direction: a vector" 'centre 'small 'bold))
```

---

## The newton

Forces are measured in newtons, named after Isaac Newton.

One newton is the force that gives one kilogram an acceleration of one
meter per second, every second. So $1 N = 1 kg m/s^2$.

```say
(say "One newton is the force that gives one kilogram an acceleration of one meter per second, every second. So one newton is one kilogram meter per second squared.")
```

That is not much. It is about the pull of gravity on a small apple, one
of a hundred grams.

In the United States, forces are often given in pounds. One pound is
about four point four five newtons.

```figure
(text 160 40 "the newton, N" 'centre 'big 'bold)
(if (>= (said) 1) (math 160 80 "1 N = 1 kg m/s^2" 22))
(if (>= (said) 2)
  (begin
    (line 100 110 100 140 'ink 1)
    (circle 100 152 12 'warm)
    (ring 100 152 12 'ink 1)
    (arrow 100 166 100 206 'ink 2.5)
    (text 110 196 "about 1 N" 'small)
    (text 100 226 "a 100 g apple" 'centre 'small)))
(if (>= (said) 3) (text 240 160 "1 lb = 4.45 N" 'centre 'body 'bold))
```

---

## Many forces at once

Usually, several forces act on an object at once. Here, two people push
the same box, from opposite sides.

What decides how the box moves is the net force: all the forces on it,
added as vectors.

Along a line, adding vectors is adding numbers with signs. To the right
is plus. To the left is minus.

```figure
(still (line 20 110 300 110 'ink 1.5))
(rect 140 70 40 40 'paper)
(frame 140 70 40 40 'ink 2)
(arrow 60 90 140 90 'ink 2.5)
(arrow 230 90 180 90 'ink 2.5)
(text 100 80 "40 N" 'centre 'small)
(text 205 80 "25 N" 'centre 'small)
(if (>= (said) 1) (text 160 160 "net force: all the forces, added" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 300 140 "+ right" 'right 'small)
    (text 20 140 "- left" 'small)))
```

---

## Adding with signs

One person pushes right with forty newtons. The other pushes left with
twenty-five.

With signs, that is plus forty, plus minus twenty-five. The sum is plus
fifteen newtons.

So the net force is fifteen newtons, to the right. If these are the only
forces along the floor, say on smooth ice, a box at rest starts to move
to the right, faster and faster.

A common slip is to add the sizes and say sixty-five. But these pushes
fight each other. The left push cancels twenty-five newtons of the right
one.

```figure
(still (line 20 130 300 130 'ink 1.5))
(define t (seconds))
(define dx (if (>= (said) 2) (* 3 (mc-mod t 4) (mc-mod t 4)) 0))
(define bx (+ 120 dx))
(rect bx 90 40 40 'paper)
(frame bx 90 40 40 'ink 2)
(arrow (- bx 80) 110 bx 110 'ink 2.5)
(arrow (+ bx 90) 110 (+ bx 40) 110 'ink 2.5)
(text (- bx 40) 100 "40 N" 'centre 'small)
(text (+ bx 65) 100 "25 N" 'centre 'small)
(if (>= (said) 1) (text 160 36 "+40 + (-25) = +15 N" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 100 174 "net" 'right 'small)
    (mc-vec 110 170 30 0 'ink "15 N")))
(if (>= (said) 3) (text 160 220 "not 40 + 25 = 65" 'centre 'small))
```

---

## Balanced

Now hold the right push at thirty newtons, and let the left push grow.

While the left push is smaller, the net force points right. Once it is
bigger, the net force points left.

Just when both are thirty, the net force is zero. The forces are
balanced.

A tug of war with three hundred newtons on each side is balanced too.
The rope does not speed up either way.

```figure
(define b (- 30 (* 30 (cos (/ (* 2 pi (seconds)) 10)))))
(define n (- 30 b))
(still (line 20 110 300 110 'ink 1.5))
(rect 140 70 40 40 'paper)
(frame 140 70 40 40 'ink 2)
(arrow 80 90 140 90 'ink 2.5)
(text 110 80 "30 N" 'centre 'small)
(if (> b 0.5) (arrow (+ 180 (* 2 b)) 90 180 90 'ink 2.5))
(text 250 80 (string-append (fmt b 0) " N") 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 150 (string-append "net: " (if (> n 0.5) "+" "") (fmt n 0) " N") 'centre 'body 'bold)
    (if (> (abs n) 0.5) (mc-vec 160 175 (* 2 (abs n)) (if (> n 0) 0 180) 'ink))))
(if (and (>= (said) 2) (< (abs n) 2)) (text 160 205 "balanced" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 228 "tug of war, 300 N each side: net 0" 'centre 'small))
```

---

## Balanced is not the same as still

Here is the mistake people make most. Balanced forces do not mean the
object is standing still.

A net force of zero means the velocity does not change. A box at rest
stays at rest.

But a box already sliding keeps sliding. Push it across the floor with
a force that just matches friction, and it slides along at a steady
speed.

Only an unbalanced force changes the motion: it speeds an object up,
slows it down, or turns it.

```figure
(still
  (line 20 90 300 90 'ink 1.5)
  (line 20 190 300 190 'ink 1.5))
(define bx (+ 40 (* 40 (mc-mod (seconds) 6))))
(rect 140 60 30 30 'paper)
(frame 140 60 30 30 'ink 2)
(arrow 100 75 140 75 'ink 2)
(arrow 210 75 170 75 'ink 2)
(text 155 40 (if (>= (said) 1) "at rest: stays at rest" "balanced") 'centre 'small)
(if (>= (said) 2)
  (begin
    (rect bx 160 30 30 'paper)
    (frame bx 160 30 30 'ink 2)
    (arrow (- bx 40) 175 bx 175 'ink 2)
    (text (- bx 20) 168 "push" 'centre 'tiny)
    (arrow (+ bx 15) 198 (- bx 25) 198 'ink 2)
    (text (- bx 5) 212 "friction" 'centre 'tiny)
    (text 160 140 "sliding: a steady speed" 'centre 'small)))
(if (>= (said) 3) (text 160 232 "only a net force changes motion" 'centre 'small 'bold))
```

---

## Forces at a right angle

Forces at an angle add the same way, tip to tail. A sled is pulled
thirty newtons east by one rope, and forty newtons north by another.

Slide the second arrow so that its tail sits at the tip of the first.
The net force runs from the first tail to the last tip.

These two meet at a right angle, so the Pythagorean theorem gives the
size: $F = sqrt(30^2 + 40^2) = 50 N$.

```say
(say "These two meet at a right angle, so the Pythagorean theorem gives the size: F equals the square root of thirty squared plus forty squared, which is fifty newtons.")
```

Fifty newtons, pointing between east and north. Not seventy: the ropes
do not pull the same way.

```figure
(define t (seconds))
(define g (if (>= (said) 2) 1 (if (= (said) 1) (clamp (/ (mc-mod t 4) 2) 0 1) 0)))
(circle 100 190 6 'grey)
(mc-vec 100 190 60 0 'ink "30 N")
(mc-vec (+ 100 (* 60 g)) 190 80 90 'ink "40 N")
(if (>= (said) 2)
  (begin
    (mc-vec 100 190 100 53.13 'warm)
    (text 122 150 "50 N" 'right 'body 'bold)
    (math 230 40 "F = sqrt(30^2 + 40^2)" 18)
    (text 230 80 "= 50 N" 'centre 'body 'bold)))
(if (>= (said) 3) (text 240 200 "not 30 + 40 = 70" 'centre 'small))
(caption "1 unit = 0.5 N")
```

---

## Anything from zero to twenty

So two forces of ten newtons each can add up to many things.

Pointing the same way, they make twenty newtons. Pointing opposite
ways, they make zero.

Anywhere in between, the sum is between zero and twenty. Watch it as
the angle between them opens and closes.

```figure
(define th
  (if (>= (said) 2)
    (- 90 (* 90 (cos (/ (* 2 pi (seconds)) 10))))
    (if (= (said) 1) (if (< (mc-mod (seconds) 6) 3) 0 180) 60)))
(define R (* 20 (cos (deg->rad (/ th 2)))))
(circle 160 170 3 'ink)
(mc-vec 160 170 60 0 'ink)
(mc-vec 220 170 60 th 'grey)
(mc-vec 160 170 (* 6 R) (/ th 2) 'warm)
(text 160 30 (string-append "sum = " (fmt R 0) " N") 'centre 'big 'bold)
(text 160 52 (string-append "angle between: " (fmt th 0) "°") 'centre 'small)
(caption "two forces of 10 N, tip to tail")
```

---

## In short

A force is a push or a pull, by one object on another, measured in
newtons.

The net force is all the forces on an object, added as vectors. It is
the net force that changes the object's motion.

Now practice finding net forces yourself.

```figure
(text 160 36 "a force: a push or a pull, in N" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (mc-fbd 160 130 1.5 '((0 40 "40 N") (180 25 "25 N")))
    (text 160 196 "net force: +15 N" 'centre 'body 'bold)
    (mc-vec 160 214 22 0 'ink)))
```

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019), table 4: the newton, kg m s^-2")
(source "NIST Special Publication 811 (2008), Appendix B: pound-force = 4.448222 N")
```
