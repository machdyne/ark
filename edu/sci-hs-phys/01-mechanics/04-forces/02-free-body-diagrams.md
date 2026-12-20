# Free-body diagrams

```lesson
(objective "Draw a free-body diagram showing every force on one object.")
(standards "HS-PS2-1")
(minutes 25)
(keywords "free-body diagram")
```

You can draw every force acting on one object, so you can find the net force on it.

A **free-body diagram** shows one object, drawn as a box or a dot, and every force that acts on it, as arrows starting from it. Each arrow is labeled with what exerts the force, and its length is drawn to scale.

Choose an object to see its diagram.

```figure
(define c (choice 'c '("book" "box" "lamp" "ball") "Object"))
(define k 2.4)
(cond
  ((= c 0) (mc-fbd 160 120 k '((270 30 "Earth: 30 N") (90 30 "table: 30 N"))))
  ((= c 1) (mc-fbd 130 120 k '((270 40 "Earth: 40 N") (90 40 "floor: 40 N") (0 25 "rope: 25 N"))))
  ((= c 2) (mc-fbd 160 120 k '((270 20 "Earth: 20 N") (90 20 "cord: 20 N"))))
  (else (mc-fbd 160 80 k '((270 15 "Earth: 15 N")))))
(caption (list-ref '("A book resting on a table" "A box pulled along a smooth floor"
                     "A lamp hanging from a cord" "A thrown ball in flight, no air") c))
```

```check
(number
  (ask "Choose the box. How many forces act on it?")
  (answer 3) (from "3")
  (wrong-if 2 "Count again: Earth pulls it down, the floor pushes it up, and the rope pulls it along.")
  (wrong-if 4 "The box does not push on anything in its own diagram. Only forces on the box count: Earth, floor and rope.")
  (hint "Count the arrows starting from the box."))
```

---

## Only forces on the object

A free-body diagram has only the forces that act **on** the chosen object, never the forces it exerts on other things. The book pushes down on the table, but that force acts on the table, so it belongs in the table's diagram, not the book's.

```check
(choice
  (ask "Which force belongs in the free-body diagram of a book resting on a table?")
  (right "The table pushing up on the book")
  (wrong "The book pushing down on the table"
    "That force acts on the table. In the book's diagram, draw only the forces acting on the book.")
  (wrong "The table pushing down on the floor"
    "That force acts on the floor, not the book.")
  (hint "Ask: is this force acting on the book?"))
```

---

## No force of the throw

Choose the ball. Once a thrown ball leaves the hand, the hand no longer touches it, so the hand exerts no force on it. Ignoring the air, the only force is gravity, pulling down, even while the ball moves up or sideways.

A force needs another object to exert it, by touching or, like gravity, from a distance. Motion itself is not a force.

```check
(choice
  (ask "A ball has been thrown and is rising. Ignoring the air, which forces act on it?")
  (right "Only gravity, downward")
  (wrong "Gravity downward and the force of the throw upward"
    "The hand stopped pushing when the ball left it. The ball keeps rising because it is already moving, not because a force carries it.")
  (wrong "No forces at all"
    "Earth's gravity pulls on the ball the whole time. That is why it slows on the way up.")
  (hint "What is touching the ball, or pulling it from a distance?"))
```

---

## Drawing to scale

Arrows to the same scale let you see the net force. The book's two arrows are equal and opposite, so the net force is 0. The box's up and down arrows cancel, leaving the rope's 25 N.

```check
(number
  (ask "In the box's diagram, what is the net force on the box?")
  (answer 25) (unit "N") (from "25 + 40 - 40")
  (wrong-if 105 "That adds all the arrows' sizes. The up and down forces cancel, leaving only the rope's pull.")
  (wrong-if 0 "The vertical forces cancel, but the rope's 25 N pull is not balanced by anything.")
  (hint "Up and down cancel. What is left?"))
```

---

## A worked example

```example
(example
  (problem "Draw the free-body diagram of a sled pulled by a rope across smooth, level ice.")
  (step "Choose the object: the sled.")
  (step "Things that touch it: the ice (pushes up) and the rope (pulls along).")
  (step "Forces from a distance: Earth's gravity (pulls down).")
  (step "Draw three arrows from the sled, to scale, each labeled.")
  (answer "Three forces: gravity down, the ice up, the rope along"))
```

Now you finish one.

```check
(number
  (ask "A picture hangs from two wires, one at each top corner. How many forces act on the picture?")
  (answer 3) (from "1 + 2")
  (wrong-if 2 "Each wire pulls on the picture, and Earth pulls too: 3 forces.")
  (wrong-if 1 "Gravity is one, but each wire also pulls up on the picture.")
  (hint "Count what touches it, then add gravity."))
```

---

## Practice

```check
(choice
  (ask "A skydiver, before the parachute opens, falls with her body flat. This time, count the air too. Which forces act on her?")
  (right "Gravity down and the air pushing up")
  (wrong "Gravity down and the force of falling"
    "Falling is motion, not a force. The forces come from Earth (gravity) and from the air she pushes through.")
  (wrong "Only the air pushing up"
    "Earth's gravity still pulls her down. That is why she falls.")
  (hint "Which objects act on her: by touch, and from a distance?"))
```

```check
(choice
  (ask "A cat sits on a shelf. Which pair of forces appears in the cat's free-body diagram?")
  (right "Earth pulling the cat down; the shelf pushing the cat up")
  (wrong "The cat pushing the shelf down; the shelf pushing the cat up"
    "The cat pushing the shelf acts on the shelf. Only forces on the cat belong in its diagram.")
  (wrong "Earth pulling the cat down; the cat pulling Earth up"
    "The cat's pull acts on Earth, not on the cat.")
  (hint "Every force in the diagram must act on the cat."))
```

```check
(number
  (ask "A crate on a smooth floor is pushed right with 60 N and left with 45 N. Earth pulls it down with 200 N and the floor pushes up with 200 N. What is the net force, right as +?")
  (answer 15) (unit "N") (from "60 - 45 + 200 - 200")
  (wrong-if 505 "Adding every size ignores the directions. Up and down cancel; then 60 N right and 45 N left.")
  (hint "Up and down cancel. Then 60 + (-45)."))
```

---

So a free-body diagram shows one object and every force on it, to scale, so you can add them into the net force.

# Lecture

## One object at a time

A book lies on a table, and the table stands on the floor. Lots of
things push on lots of other things here.

A free-body diagram untangles it. You choose one object, here the
book, and draw it alone, as a box.

Free means freed from everything around it. You show only the arrows
of the forces that act on that one object.

```figure
(if (< (said) 2)
  (begin
    (line 20 200 300 200 'ink 2)
    (rect 60 120 200 8 'grey)
    (rect 72 128 8 72 'grey)
    (rect 240 128 8 72 'grey)
    (rect 130 104 60 16 'paper)
    (frame 130 104 60 16 'ink 1.5)
    (text 160 60 "book, table, floor" 'centre 'body)))
(if (= (said) 1) (frame 124 98 72 28 'warm 2))
(if (>= (said) 2)
  (begin
    (mc-fbd 160 120 2.4 '((270 30 "Earth: 30 N") (90 30 "table: 30 N")))
    (text 300 124 "the book, alone" 'right 'small)))
```

---

## Finding every force

Then find every force on it. Start with gravity. Earth pulls everything
near it downward, without touching it.

Next, go round the edge of the object. Everything that touches it can
push or pull on it: a table, a floor, a rope, a hand.

And nothing else. If nothing touches it, and it is not gravity, there
is no force to draw.

```figure
(define s (mc-mod (* 50 (seconds)) 160))
(define p (el-loop-pt 140 100 40 40 s))
(still
  (rect 144 104 32 32 'paper)
  (frame 144 104 32 32 'ink 2))
(mc-vec 160 120 60 270 'ink "Earth")
(if (>= (said) 1)
  (begin
    (frame 140 100 40 40 'grey 1)
    (circle (car p) (cadr p) 4 'warm)
    (text 24 48 "touching:" 'small 'bold)
    (text 24 66 "table, floor," 'small)
    (text 24 82 "rope, hand" 'small)))
(if (>= (said) 2) (text 300 210 "nothing else" 'right 'body 'bold))
```

---

## The book

For the book: Earth pulls it down with 30 newtons. The table touches
it, and pushes it up.

The book stays at rest, so the net force on it is zero. The table's
push must be 30 newtons too.

Drawn to the same scale, the two arrows are the same length, and point
opposite ways.

```figure
(if (= (said) 0)
  (mc-fbd 160 120 2.4 '((270 30 "Earth: 30 N"))))
(if (= (said) 0) (text 220 60 "table: ?" 'small))
(if (>= (said) 1)
  (mc-fbd 160 120 2.4 '((270 30 "Earth: 30 N") (90 30 "table: 30 N"))))
(if (>= (said) 1) (text 24 124 "net: 0" 'body 'bold))
(if (>= (said) 2) (text 300 124 "same length" 'right 'small))
```

---

## On, not by

The book pushes down on the table, too. Does that force go in the
book's diagram? No.

That push acts on the table. It belongs in the table's diagram.

Say the table weighs 100 newtons. Its diagram has three forces: Earth
pulls it down with 100, the book pushes down with 30, and the floor
pushes up with 130.

So ask of every arrow: is this force acting on my object? If not,
leave it out.

```figure
(mc-fbd 80 130 1.6 '((270 30 "Earth: 30 N") (90 30 "table: 30 N")))
(if (>= (said) 1)
  (begin
    (rect 214 114 32 32 'paper)
    (frame 214 114 32 32 'ink 2)
    (arrow 220 96 220 114 'warm 2.5)
    (text 210 104 "book: 30 N" 'right 'small)))
(if (>= (said) 2)
  (begin
    (mc-vec 230 130 55 270 'ink "Earth: 100 N")
    (mc-vec 236 130 71.5 90 'ink "floor: 130 N")
    (circle 230 130 2.5 'ink)))
(if (>= (said) 3) (text 160 34 "acting ON my object?" 'centre 'small 'bold))
```

---

## No force of the throw

Now a ball, thrown straight up. Once it leaves the hand, what forces
act on it?

Many people draw an upward force: the force of the throw. But the hand
is not touching the ball anymore. Nothing touches it, except the air,
which we ignore here.

So there is only gravity, pulling down the whole time: going up, at
the top, and coming down.

The ball keeps rising because it is already moving. Gravity slows it,
stops it, and brings it back.

```figure
(define t (mc-mod (seconds) 3.4))
(define tt (min t 3))
(define h (- (* 14.7 tt) (* 4.9 tt tt)))
(define v (- 14.7 (* 9.8 tt)))
(define y (- 180 (* 11 h)))
(still (line 60 190 140 190 'ink 2))
(circle 100 y 7 'warm)
(ring 100 y 7 'ink 1)
(if (= (said) 1)
  (begin
    (arrow 100 (- y 10) 100 (- y 30) 'grey 2)
    (line 90 (- y 27) 110 (- y 13) 'bad 2)
    (line 90 (- y 13) 110 (- y 27) 'bad 2)
    (text 160 80 "no hand: no push" 'small)))
(if (>= (said) 2)
  (begin
    (arrow 100 (+ y 9) 100 (+ y 39) 'ink 2.5)
    (text 160 80 "only gravity, down" 'small 'bold)
    (text 160 104 (if (> v 1) "going up" (if (> v -1) "at the top" "coming down")) 'small)))
(if (and (>= (said) 3) (> (abs v) 1))
  (begin
    (arrow 120 y 120 (- y (* 2.5 v)) 'cool 1.5)
    (text 160 128 "velocity: changes" 'small)))
```

---

## A diagram checks itself

Arrows drawn to scale let you check your diagram.

If the object sits still, or moves at a steady velocity, the arrows
must balance. A book with only a gravity arrow would have to be
speeding up downward. It isn't, so a force is missing: the table's
push.

If the arrows don't balance, the object is speeding up, slowing down
or turning, toward the net force.

```figure
(mc-fbd 120 120 2.4 '((270 30 "Earth: 30 N")))
(if (>= (said) 1)
  (begin
    (text 300 92 "at rest, but" 'right 'small)
    (text 300 108 "net 30 N?" 'right 'small)
    (arrow 120 104 120 48 'warm 2.5)
    (text 128 46 "missing: table" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 300 150 "balanced: steady" 'right 'small)
    (text 300 170 "unbalanced: changing" 'right 'small 'bold)))
```

---

## An example, slowly

A box is pushed across a rough floor. Earth pulls it down with 100
newtons. Draw its diagram.

Gravity first: 100 newtons, down. Then what touches it: the floor, and
the hand.

The floor does two things. It pushes up, 100 newtons. And it rubs
against the motion. That is friction, say 20 newtons, backward.

The hand pushes forward with 50 newtons. That makes four forces. Up and
down cancel, so the net force is 50 minus 20: 30 newtons forward.

```figure
(still
  (rect 134 104 32 32 'paper)
  (frame 134 104 32 32 'ink 2)
  (circle 150 120 2.5 'ink))
(mc-vec 150 136 60 270 'ink "Earth: 100 N")
(if (>= (said) 1) (text 300 160 "touching: floor, hand" 'right 'small))
(if (>= (said) 2)
  (begin
    (mc-vec 150 104 60 90 'ink "floor: 100 N")
    (mc-vec 134 120 12 180 'ink "friction 20 N")))
(if (>= (said) 3)
  (begin
    (mc-vec 166 120 30 0 'ink "hand: 50 N")
    (text 300 70 "net: 30 N forward" 'right 'small 'bold)))
```

---

## In short

Choose one object and draw it alone, as a box or a dot.

Draw gravity, then a force for each thing that touches it. Only forces
acting on the object, and never a force of motion.

Drawn to scale, the arrows add into the net force. Now you practice.

```figure
(mc-fbd 160 120 2.4 '((270 30 "Earth") (90 30 "table")))
(if (>= (said) 1) (text 24 40 "gravity + what touches" 'small 'bold))
(if (>= (said) 2) (text 300 124 "add: net force" 'right 'small 'bold))
```
