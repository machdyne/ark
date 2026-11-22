# The bowline

```lesson
(objective "Tie a bowline and say its strengths and its weakness.")
(minutes 20)
(keywords "bowline")
```

The **bowline** (say "BOH-lin") makes a loop in the end of a rope. The
loop does not slip and does not get smaller when you pull.

A story helps you tie it. The standing part is a tree. A small loop is
a rabbit's hole. The end is the rabbit.

1. Make a small loop. The part going to the end lies **on top**.
2. The rabbit comes **up the hole**, from behind,
3. goes **round the tree**, behind it,
4. and goes **back down the hole**.

```figure
(define r '(149 7 149 46 149 87 149 110 173 136 223 128 233 91 199 80 113 91 82 127 87 181 149 210 226 186 209 150 202 107 185 64 137 35 101 53 118 94 175 112 180 152 175 186))
(define s (slider 'step 1 3 1 "Step" 1))
(kn-tie r '(14 18 22) '((1 16) (5 14) (4 19)) s)
(text 160 12 "standing part" 'left 'tiny)
(text 160 22 "(the tree)" 'left 'tiny)
(text 244 104 "small loop" 'left 'tiny)
(text 244 114 "(the hole)" 'left 'tiny)
(if (= s 3) (text 188 180 "end" 'left 'tiny))
(caption (list-ref '("1: a small loop, the end side on top" "2: up the hole, round behind the tree" "3: and back down the hole") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the bowline")
```

```check
(choice
  (ask "The rabbit has come up the hole. Where does it go next?")
  (right "Round behind the tree: behind the standing part")
  (wrong "Straight back down the hole"
    "Going straight back makes no knot. The end must first go round the standing part.")
  (wrong "Round the big loop"
    "The big loop is not the tree. The tree is the standing part, above the small loop.")
  (hint "Move the slider to step 2."))
```

---

## Pull it tight

Hold the end against the side of the big loop. Then pull the standing
part. The small loop closes round the end and holds it.

The end sits **inside** the big loop when the bowline is tied right.

```check
(choice
  (ask "You have tied a bowline. Where should the short end be?")
  (right "Inside the big loop")
  (wrong "Outside the big loop"
    "Look at step 3: the end comes back down the hole and lies inside the big loop.")
  (wrong "Tied round the standing part"
    "The end goes round the standing part, then back down the hole. It ends inside the big loop.")
  (hint "Look at step 3 of the figure."))
```

---

## Spot the mistake

The small loop must be made the right way. Press A and B under the
picture.

```figure
(define r '(149 7 149 46 149 87 149 110 173 136 223 128 233 91 199 80 113 91 82 127 87 181 149 210 226 186 209 150 202 107 185 64 137 35 101 53 118 94 175 112 180 152 175 186))
(define w (choice 'way '("A" "B")))
(kn-rope r 14)
(if (= w 1) (kn-over r 2))
(text 160 12 "standing part" 'left 'tiny)
(text 244 104 "small loop" 'left 'tiny)
```

```check
(choice
  (ask "In which picture, A or B, is the small loop made the right way, with the end side on top?")
  (right "A")
  (wrong "B"
    "In B the standing part is drawn unbroken where the 2 parts cross, so it is on top. Made that way, the same steps do not give a bowline.")
  (hint "Find where the rope crosses itself to make the small loop.")
  (hint "At a crossing, the rope drawn unbroken is on top."))
```

---

## Its strengths

- The loop keeps its size: it does not slip or close up.
- After a heavy pull you can still untie it, once the load is off.
  Bend back the part that goes round the standing part, and the knot
  loosens.

```check
(choice
  (ask "You hang a heavy bag from a hook by a bowline loop. Later you take the bag off and want the rope back. What happens when you try to untie it?")
  (right "You can loosen it with your fingers")
  (wrong "It has jammed and must be cut"
    "Jamming is the trouble with knots like the overhand knot. A bowline stays easy to untie, even after a heavy pull.")
  (wrong "It came undone by itself while the bag hung"
    "While the bag pulls on it, a bowline holds well. Its loop does not slip.")
  (hint "Is the bowline known for jamming?"))
```

---

## Its weakness

A bowline can **shake loose** when nothing pulls on the loop and the
rope is jiggled about. Check it before you use it.

You also need slack rope to tie or untie it. While a load pulls on the
rope, a bowline is hard to tie and hard to untie.

Knots for climbing, or for holding a person, are not in this course:
learn those from a qualified instructor.

```check
(choice
  (ask "When is a bowline most likely to come loose?")
  (right "When nothing pulls on the loop and the rope is shaken")
  (wrong "When a heavy load pulls on the loop"
    "A steady pull keeps a bowline tight. It is when the loop is slack and shaken that it can work loose.")
  (wrong "When it is tied in thick rope"
    "Thickness is not the trouble. A slack loop that gets shaken about is.")
  (hint "When is a knot tighter: with a pull on it, or without?"))
```

---

## Practice

```check
(choice
  (ask "In the rabbit story, which part of the rope is the tree?")
  (right "The standing part")
  (wrong "The end"
    "The end is the rabbit: it does the moving. The tree is the part it goes round, the standing part.")
  (wrong "The big loop"
    "The rabbit goes round the tree above the small loop. That part is the standing part.")
  (hint "The tree stays still, like the part of the rope you do not move."))
```

```check
(choice
  (ask "You need a loop in the end of a rope to drop over a post. It must keep its size. Which knot do you tie?")
  (right "A bowline")
  (wrong "An overhand knot"
    "An overhand knot is a stopper. It makes a lump, not a loop.")
  (wrong "A clove hitch"
    "A clove hitch ties the rope round the post itself. It makes no loop, and it can slip.")
  (hint "Which knot in this lesson makes a loop?"))
```

---

```check
(text
  (ask "What kind of knot is the bowline: a stopper, a bend, a hitch or a loop knot? (2 words)")
  (accept "loop knot") (accept "a loop knot") (accept "loop")
  (wrong-if "hitch" "A hitch ties a rope round a thing. A bowline makes a loop in the rope itself, so it is a loop knot.")
  (hint "It makes a loop that keeps its size.")
  (hint "... knot"))
```

So: the bowline's rabbit comes up the hole, round the tree and back
down; its loop holds and unties easily, but check it when it is slack.
