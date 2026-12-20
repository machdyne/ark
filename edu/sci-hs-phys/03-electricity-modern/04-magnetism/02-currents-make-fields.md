# Currents make magnetic fields

```lesson
(objective "Show that an electric current makes a magnetic field, and find its direction with the right-hand rule.")
(standards "HS-PS2-5")
(minutes 20)
(keywords "right-hand rule")
```

You can show that a current makes a magnetic field, and find which way
that field points.

In 1820 Hans Christian Ørsted noticed that a compass needle near a wire
swung round when a current flowed in the wire. An electric current
makes a magnetic field. Electricity and magnetism are linked.

The figure looks straight down a wire that comes out of the screen
toward you. Compasses stand around it. Turn the current on.

```figure
(define on (toggle 'i "Current on" #f))
(still
  (circle 160 110 7 'paper) (ring 160 110 7 'ink 1.5))
(if on (dot 160 110))
(for-range 0 8
  (lambda (k)
    (let* ((a (* k (/ pi 4))) (x (+ 160 (* 70 (cos a)))) (y (- 110 (* 70 (sin a))))
           (ux (if on (- (sin a)) 0)) (uy (if on (- (cos a)) -1)))
      (ring x y 12 'ink 1)
      (poly (list (+ x (* 10 ux)) (+ y (* 10 uy)) (+ x (* -3 uy)) (+ y (* 3 ux)) (+ x (* 3 uy)) (- y (* 3 ux))) 'ink)
      (line x y (- x (* 10 ux)) (- y (* 10 uy)) 'ink 1.5))))
(caption (if on "Current out of the screen: the needles circle the wire." "No current: every needle points north (up)."))
```

```sources
(source "H. C. Ørsted, Experimenta circa effectum conflictus electrici in acum magneticam (Copenhagen, 1820)")
(source "OpenStax, Physics (2020), chapter 20, Magnetism")
```

```check
(choice
  (ask "With the current on, how do the compass needles line up?")
  (right "In a circle around the wire")
  (wrong "All pointing toward the wire"
    "Look at the figure: each needle lies across the line to the wire, not along it. The field goes around the wire in circles.")
  (wrong "All pointing north, as before"
    "The current's field is much stronger than Earth's this close to the wire, so the needles turn to follow it.")
  (hint "Look at the needles when the current is on."))
```

---

## The right-hand rule

The magnetic field of a straight wire is made of circles around the
wire. To find their direction, use the **right-hand rule**: point the
thumb of your right hand along the conventional current, and your
fingers curl the way the field goes.

Choose the direction of the current.

```figure
(define k (choice 'dir '("Out of screen" "Into screen") "Current"))
(define s (if (= k 0) 1 -1))
(circle 160 110 8 'paper) (ring 160 110 8 'ink 1.5)
(if (= k 0) (dot 160 110)
    (begin (line 154 104 166 116 'ink 1.5) (line 154 116 166 104 'ink 1.5)))
(for-each
  (lambda (r)
    (ring 160 110 r 'ink 1)
    (arrow (+ 160 r) (+ 110 (* s 4)) (+ 160 r) (- 110 (* s 4)) 'ink 2)
    (arrow (- 160 r) (- 110 (* s 4)) (- 160 r) (+ 110 (* s 4)) 'ink 2))
  '(22 44 88))
(caption (if (= k 0) "Dot: current toward you. Field: counterclockwise." "Cross: current away from you. Field: clockwise."))
```

```check
(choice
  (ask "A current flows into the screen, away from you. Which way do the field lines circle, as you see them?")
  (right "Clockwise")
  (wrong "Counterclockwise"
    "Point your right thumb into the screen, away from you. Your fingers curl clockwise as you look at them from behind your hand.")
  (wrong "They point straight out from the wire"
    "The field of a straight wire goes around it, in circles, never straight out.")
  (hint "Point your right thumb away from you, along the current. Which way do your fingers curl?"))
```

---

## How strong

The field is stronger when the current is bigger, and weaker farther
from the wire: twice the current, twice the field; twice as far away,
half the field. That is why the circles in the figure are drawn
farther apart as they go out.

```check
(choice
  (ask "The current in a wire is doubled, and you measure the field at the same place. What happens?")
  (right "The field doubles")
  (wrong "The field is 4 times as strong"
    "The field of a straight wire grows in proportion to the current, not its square: twice the current, twice the field.")
  (wrong "The field reverses"
    "Reversing the current would reverse the field. Doubling it in the same direction makes the field twice as strong.")
  (hint "The field is proportional to the current."))
```

```check
(choice
  (ask "A compass is moved from 2 cm to 4 cm from a wire with a steady current. How does the wire's field there change?")
  (right "It is half as strong")
  (wrong "It is a quarter as strong"
    "The field of a long straight wire falls as 1 / r, not 1 / r^2: twice as far, half the field.")
  (wrong "It is the same"
    "The field weakens with distance from the wire. Twice as far, it is half as strong.")
  (hint "Twice as far from a long wire: what fraction of the field?"))
```

---

## Practice

```check
(choice
  (ask "A wire runs from left to right across a page, with the current to the right. Above the wire, which way does its field point?")
  (right "Out of the page")
  (wrong "Into the page"
    "Point your right thumb to the right. Your fingers come up out of the page above the wire and go back into it below.")
  (wrong "To the right, along the current"
    "The field of a straight wire goes around it, never along it.")
  (hint "Thumb to the right. Where do your fingers point above the wire?"))
```

```check
(choice
  (ask "What did Ørsted's compass show?")
  (right "An electric current makes a magnetic field")
  (wrong "A magnet makes an electric current"
    "Ørsted's compass moved when a current flowed. That shows a current makes a magnetic field. Making a current with a magnet came later.")
  (wrong "Earth's field changes when current flows"
    "Earth's field did not change. The wire's own field, near the wire, turned the needle.")
  (hint "What changed, and what moved?"))
```

---

A current makes a magnetic field in circles around the wire, stronger
for more current and closer in, and the right-hand rule gives its
direction.

# Lecture

## A needle that moved

In 1820, the Danish physicist Hans Christian Ørsted had a compass near
a wire. When a current flowed in the wire, the compass needle swung
round.

Nothing magnetic was near it, only a wire carrying charge. So an
electric current makes a magnetic field.

It was the first sign that electricity and magnetism are linked. Much
of modern technology grew from that link.

```figure
(define on (and (>= (said) 0) (< (mc-mod (seconds) 4) 2)))
(define a (if on 1.2 0))
(still
  (line 60 100 290 100 'ink 2)
  (el-cell 60 100 180 "")
  (path '(60 180 290 180 290 100) 'ink 1.5))
(circle 160 140 18 'paper)
(ring 160 140 18 'ink 1)
(poly (list (+ 160 (* 15 (sin a))) (- 140 (* 15 (cos a))) (- 160 (* 4 (cos a))) (- 140 (* 4 (sin a)))
            (+ 160 (* 4 (cos a))) (+ 140 (* 4 (sin a)))) 'ink)
(line 160 140 (- 160 (* 15 (sin a))) (+ 140 (* 15 (cos a))) 'ink 1.5)
(text 160 210 (if on "current on: the needle turns" "current off") 'centre 'small 'bold)
(if (>= (said) 1) (text 160 40 "a current makes a magnetic field" 'centre 'small))
(if (>= (said) 2) (text 160 60 "Oersted, 1820" 'centre 'small))
```

```sources
(source "H. C. Ørsted, Experimenta circa effectum conflictus electrici (1820)")
```

---

## Circles round the wire

Look straight down a wire that comes out of the screen, toward you.
Stand compasses all around it.

With no current, they all point north, up the screen. Turn the current
on, and they line up in a circle around the wire.

So the field of a straight wire is made of circles, with the wire at
the center. It has no ends, and no poles.

```figure
(define on (>= (said) 1))
(still (circle 160 120 7 'paper) (ring 160 120 7 'ink 1.5))
(if on (dot 160 120))
(for-range 0 8
  (lambda (k)
    (let* ((a (* k (/ pi 4))) (x (+ 160 (* 70 (cos a)))) (y (- 120 (* 70 (sin a))))
           (ux (if on (- (sin a)) 0)) (uy (if on (- (cos a)) -1)))
      (ring x y 12 'ink 1)
      (poly (list (+ x (* 10 ux)) (+ y (* 10 uy)) (+ x (* -3 uy)) (+ y (* 3 ux)) (+ x (* 3 uy)) (- y (* 3 ux))) 'ink)
      (line x y (- x (* 10 ux)) (- y (* 10 uy)) 'ink 1.5))))
(if (>= (said) 2)
  (begin
    (ring 160 120 40 'grey 1)
    (ring 160 120 100 'grey 1)))
(text 300 40 (if on "current on" "no current") 'right 'small 'bold)
```

---

## Dots and crosses

To draw a current coming out of the screen, we use a dot. To draw one
going into the screen, a cross.

Think of an arrow. Coming at you, you see its point: a dot. Going away,
you see its feathers: a cross.

```figure
(still
  (circle 90 110 14 'paper) (ring 90 110 14 'ink 1.5)
  (circle 230 110 14 'paper) (ring 230 110 14 'ink 1.5))
(dot 90 110)
(line 221 101 239 119 'ink 1.5)
(line 221 119 239 101 'ink 1.5)
(text 90 150 "out, toward you" 'centre 'small)
(text 230 150 "in, away from you" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 90 180 "the point" 'centre 'small 'bold)
    (text 230 180 "the feathers" 'centre 'small 'bold)))
```

---

## The right-hand rule

Which way do the circles go? Use the right-hand rule.

Point the thumb of your right hand along the conventional current. Your
fingers curl the way the field goes.

For a current out of the screen, toward you, the field circles
counterclockwise. For a current into the screen, it circles clockwise.

And reverse the current, and the field reverses too.

```figure
(define s (if (and (>= (said) 2) (>= (mc-mod (seconds) 6) 3)) -1 1))
(define a (* s (seconds)))
(still (circle 160 110 8 'paper) (ring 160 110 8 'ink 1.5))
(if (> s 0)
  (dot 160 110)
  (begin (line 154 104 166 116 'ink 1.5) (line 154 116 166 104 'ink 1.5)))
(for-each
  (lambda (r)
    (ring 160 110 r 'ink 1)
    (if (>= (said) 1)
      (let ((p (+ a (/ r 20))))
        (circle (+ 160 (* r (cos p))) (- 110 (* r (sin p))) 4 'warm))))
  '(25 50 75))
(text 300 214 (if (> s 0) "out: counterclockwise" "in: clockwise") 'right 'small 'bold)
(if (>= (said) 1) (text 24 40 "thumb: current" 'small))
(if (>= (said) 1) (text 24 56 "fingers: field" 'small))
```

---

## How strong

The field is stronger when the current is bigger. Twice the current,
twice the field.

It is weaker farther from the wire. Twice as far away, half the field.

That is one over r, not one over r squared as for gravity. The field
fades more gently than gravity's.

A few amperes, a centimeter from the wire, give a field about as
strong as the Earth's. That is why Ørsted's needle swung.

```figure
(still
  (graph 70 50 210 130 0 4 0 4)
  (graph-axes 1 1 "r" "B"))
(plot (lambda (r) (if (> r 0.25) (/ 1 r) 99)) 'ink 2)
(if (= (said) 0) (plot (lambda (r) (if (> r 0.5) (/ 2 r) 99)) 'warm 2))
(if (>= (said) 1)
  (begin
    (plot-point 1 1 'warm)
    (plot-point 2 0.5 'warm)
    (text 300 40 "2 r: 1/2 B" 'right 'small 'bold)))
(if (>= (said) 2) (plot (lambda (r) (if (> r 0.5) (/ 1 (* r r)) 99)) 'grey 1))
(if (= (said) 0) (text 300 40 "2 I: 2 B" 'right 'small 'bold))
```

---

## A wire on the page, slowly

Here is one slowly. A wire runs up the page, with the current going up.
Which way is the field to the right of the wire?

Point your right thumb up the page. Curl your fingers. To the right of
the wire, they go down into the page.

To the left of the wire, they come back up, out of the page.

So we draw crosses on the right and dots on the left. A common mistake
is to draw the field along the wire, or straight out from it. It always
goes around.

```figure
(still
  (line 160 40 160 210 'ink 2)
  (arrow 160 150 160 100 'ink 3)
  (text 172 104 "I" 'small 'bold))
(define (cross x y) (line (- x 5) (- y 5) (+ x 5) (+ y 5) 'ink 1.5) (line (- x 5) (+ y 5) (+ x 5) (- y 5) 'ink 1.5))
(if (>= (said) 1)
  (begin
    (for-range 0 3 (lambda (i) (for-range 0 2 (lambda (j) (cross (+ 200 (* 30 j)) (+ 70 (* 50 i)))))))
    (text 300 214 "right: into page" 'right 'small)))
(if (>= (said) 2)
  (begin
    (for-range 0 3 (lambda (i) (for-range 0 2 (lambda (j) (dot (+ 90 (* 30 j)) (+ 70 (* 50 i)))))))
    (text 24 214 "left: out" 'small)))
(if (>= (said) 3) (text 160 34 "around, never along" 'centre 'small 'bold))
```

---

## Coils and electromagnets

Bend the wire into a loop, and the circles from every part of it point
the same way through the middle. Wind many loops into a coil, and the
fields add up.

A coil carrying a current has a field much like a bar magnet's, with an
N end and an S end. Put an iron core inside, and it grows much
stronger. That is an electromagnet.

Unlike a bar magnet, it can be switched off. Cranes in scrapyards lift
steel with electromagnets, and let go by switching off the current.

```figure
(still (el-coil 100 120 120 50 8))
(if (>= (said) 1)
  (begin
    (el-maglines 160 120 120 2 #f)
    (text 82 124 "N" 'centre 'body 'bold)
    (text 238 124 "S" 'centre 'body 'bold)
    (rect 100 116 120 8 'grey)))
(if (>= (said) 2) (text 160 220 "switch off: no magnet" 'centre 'small 'bold))
```

---

## In short

An electric current makes a magnetic field: circles around the wire.

Point your right thumb along the current. Your fingers curl the way
the field goes.

Twice the current, twice the field. Twice as far, half. Now you
practice.

```figure
(still (circle 160 110 8 'paper) (ring 160 110 8 'ink 1.5) (dot 160 110))
(define a (seconds))
(for-each
  (lambda (r)
    (ring 160 110 r 'ink 1)
    (circle (+ 160 (* r (cos (+ a (/ r 20))))) (- 110 (* r (sin (+ a (/ r 20))))) 4 'warm))
  '(30 60))
(if (>= (said) 1) (text 300 40 "right-hand rule" 'right 'small 'bold))
(if (>= (said) 2) (text 160 214 "2 I: 2 B     2 r: 1/2 B" 'centre 'small))
```
