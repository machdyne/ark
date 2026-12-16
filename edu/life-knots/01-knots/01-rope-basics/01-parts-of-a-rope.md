# Parts of a rope

```lesson
(objective "Name the working end, the standing part, a bight and a loop on a rope.")
(minutes 15)
(keywords "working end" "standing part" "bight" "loop (of rope)")
```

Knot instructions use a few names for the parts of a rope. Learn them
first, and every knot is easier to follow.

Find a piece of rope or string about 3 feet (1 meter) long. Tie each
knot in this course as you read.

The end you tie the knot with is the **working end**. It moves.

The rest of the rope, which you do not move, is the **standing part**.

```figure
(define r '(20 150 110 135 200 160 300 130))
(kn-rope r 4)
(label 70 120 "standing part")
(label 262 180 "working end")
(arrow 262 168 292 140 'ink 1)
(caption "Most of a rope is the standing part.")
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the names of the parts of a rope")
```

```check
(choice
  (ask "You tie a knot in the end of a long rope. Which part do you move to make the knot?")
  (right "The working end")
  (wrong "The standing part"
    "The standing part stays still. It is often tied to something or held. You make the knot with the end.")
  (wrong "Both parts the same"
    "Only one part does the moving. The long part stays still while the end goes over, under and round.")
  (hint "One part of the rope stays still. Which one moves?"))
```

---

## A bight

Fold the rope back on itself in a U, so the two sides do not cross.
A U like that is called a **bight** (say "bite").

Many knots start from a bight. You can also push a bight through a
knot, instead of the end.

```figure
(define r '(20 90 230 90 290 125 230 160 120 160))
(kn-rope r 5)
(label 120 72 "standing part")
(label 262 125 "bight" 'right)
(label 110 188 "working end")
(caption "A bight: a U, with no crossing.")
```

```check
(choice
  (ask "Which of these is a bight?")
  (right "A U-shaped fold where the sides do not cross")
  (wrong "Any knot in the middle of a rope"
    "A bight is not a knot. It is only a fold in the rope, with nothing tied.")
  (wrong "The very tip of the working end"
    "The tip is just the end. A bight is a fold, and it can be anywhere along the rope.")
  (hint "Think of the shape of the letter U."))
```

---

## A loop

Now bring the end round so the rope **crosses itself**. That closed
shape is a **loop**.

A bight has no crossing. A loop has one crossing. That one crossing is
the whole difference.

```figure
(define r '(20 170 150 170 220 150 220 80 165 50 115 80 120 220))
(kn-rope r 7)
(label 165 110 "loop")
(text 140 205 "crossing" 'left)
(arrow 138 201 124 176 'ink 1)
(caption "A loop: the rope crosses itself once.")
```

```check
(text
  (ask "You fold a rope into a U. The two sides do not cross. What is that U called?")
  (accept "bight") (accept "a bight")
  (wrong-if "loop" "A loop has a crossing. In this U the sides do not cross, so it is a bight.")
  (hint "It is the shape with no crossing.")
  (hint "The word starts with b."))
```

---

## Practice

```figure
(define r '(20 120 120 120 200 110 200 50 150 30 105 55 110 160 150 200 300 200))
(kn-rope r 9)
(label 60 105 "A")
(label 155 75 "B")
(label 290 185 "C")
```

```check
(choice
  (ask "In the figure, the rope at A is held still. What is the part marked C?")
  (right "The working end")
  (wrong "The standing part"
    "Follow the rope from C. It is the end that came round last, so it is the working end.")
  (wrong "A bight"
    "A bight is a U-shaped fold. C is a straight end of the rope.")
  (hint "Follow the rope from A to C. Which end did the moving?"))
```

```check
(choice
  (ask "In the figure, the rope at B crosses itself. Is B a loop or a bight?")
  (right "A loop")
  (wrong "A bight"
    "A bight has no crossing. At B the rope goes over itself, so it is a loop.")
  (hint "Look for a crossing."))
```

---

```check
(choice
  (ask "A friend holds one end of a rope. You tie a knot near the other end. What is the part your friend holds?")
  (right "Part of the standing part")
  (wrong "The working end"
    "The working end is the end you tie with. Your friend's end does not move in the knot.")
  (wrong "A loop"
    "A loop is a place where the rope crosses itself. Your friend just holds a straight part.")
  (hint "Which part of the rope stays still while you tie?"))
```

So: you tie with the working end, the standing part stays still, a
bight is a U, and a loop crosses itself.

# Lecture

## Words for rope

Before you tie a knot, you need a few words. Knot books say things like
"take the working end over the standing part." Learn the words, and you
can follow any knot.

You will meet four of them now: the working end, the standing part, the
bight and the loop.

Get your piece of rope ready. Try each one with your hands as you
listen.

```figure
(still
  (text 160 50 "Parts of a rope" 'centre 'big 'bold)
  (kn-rope '(20 120 110 105 200 130 300 100) 4))
(if (>= (said) 1)
  (begin
    (text 90 180 "working end" 'centre 'small)
    (text 230 180 "standing part" 'centre 'small)
    (text 90 206 "bight" 'centre 'small)
    (text 230 206 "loop" 'centre 'small)))
```

---

## The working end

Look at the rope in the picture. The end on the right is the working
end. It is the end you tie the knot with.

The working end is the part that moves. It goes over, under and round.
It pokes through loops.

In knot pictures, an arrow often shows where the working end goes next.
Follow the arrow with your own rope.

```figure
(still
  (text 235 205 "working end" 'centre 'small)
  (arrow 250 192 280 158 'ink 1))
(define e (* 14 (sin (* 2.5 (seconds)))))
(kn-rope (list 20 150 110 135 200 160 290 (+ 130 e)) 4)
(if (>= (said) 1) (text 80 205 "it moves" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (arrow 282 108 236 70 'ink 1.2)
    (text 170 62 "where it goes next" 'centre 'tiny)))
```

---

## The standing part

The rest of the rope is the standing part. It stays still while you
tie.

Often you hold the standing part in your other hand. Or it is tied to
something, a long way off.

Most of a rope is standing part. Only a short piece near the end does
the work.

```figure
(still
  (kn-rope '(20 150 110 135 200 160 300 130) 4)
  (text 110 115 "standing part" 'centre 'small))
(if (>= (said) 1)
  (begin
    (circle 34 150 13 'grey)
    (ring 34 150 13 'ink 1.5)
    (text 34 128 "held" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (line 22 185 228 185 'ink 1)
    (line 22 179 22 191 'ink 1)
    (line 228 179 228 191 'ink 1)
    (line 238 185 298 185 'ink 1)
    (line 238 179 238 191 'ink 1)
    (line 298 179 298 191 'ink 1)
    (text 125 205 "standing part" 'centre 'small)
    (text 268 205 "end" 'centre 'small)))
```

---

## A bight

Now fold the rope back on itself, like the letter U. That U is called a
bight. You say it like "bite".

Look closely. The two sides of the U do not cross. They lie side by
side.

A bight can be anywhere on the rope, not only at the end. Many knots
start with one. In some knots, you push a bight through, in place of
the end.

```figure
(still
  (kn-rope '(20 90 230 90 290 125 230 160 120 160) 5)
  (text 120 72 "standing part" 'centre 'small)
  (text 110 190 "working end" 'centre 'small)
  (text 262 130 "bight" 'right 'small 'bold))
(if (>= (said) 1) (text 225 214 "no crossing" 'centre 'small))
```

---

## A loop

Now bring the end round, so the rope crosses itself. That closed shape
is a loop.

Find the place where the rope goes across itself. That place is called
the crossing.

How can you tell which part is on top? In a knot picture, the part
drawn unbroken is on top. The part that looks cut is underneath.

```figure
(still
  (kn-rope '(20 170 150 170 220 150 220 80 165 50 115 80 120 220) 7)
  (text 168 112 "loop" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 150 210 "crossing" 'left 'small)
    (arrow 148 205 126 178 'ink 1)))
(if (>= (said) 2)
  (begin
    (text 96 125 "on top" 'right 'small)
    (arrow 98 128 110 150 'ink 1)
    (text 60 205 "underneath" 'centre 'small)
    (arrow 70 194 84 177 'ink 1)))
```

---

## Bight or loop?

Here they are side by side. The bight is a U with no crossing. The loop
has one crossing.

That one crossing is the whole difference. People often call any curve
in a rope a loop. Look for the crossing first. No crossing, and it is a
bight.

Try it now. Make a U with your rope. Then push the end across, so it
lies over the other side. You just turned a bight into a loop.

```figure
(still
  (kn-rope '(30 90 120 90 150 115 120 140 40 140) 5)
  (kn-rope '(175 154 247 154 285 143 285 104 255 88 227 104 230 181) 7)
  (text 90 60 "bight" 'centre 'body 'bold)
  (text 250 60 "loop" 'centre 'body 'bold)
  (text 85 205 "no crossing" 'centre 'small)
  (text 240 205 "one crossing" 'centre 'small))
(if (>= (said) 1) (ring 229 154 13 'warm 2))
```

---

## Reading a rope

Let us read a whole rope, slowly. Someone holds it still at A.

The part that is held still is the standing part. So A is on the
standing part.

Follow the rope to the right, then up. At B it goes round and crosses
itself. So B is a loop.

Keep going, down and along, to C. C is the end that came round last. It
did the moving, so C is the working end.

```figure
(still
  (kn-rope '(20 120 120 120 200 110 200 50 150 30 105 55 110 160 150 200 300 200) 9)
  (text 40 108 "A" 'centre 'body 'bold)
  (text 155 78 "B" 'centre 'body 'bold)
  (text 288 185 "C" 'centre 'body 'bold))
(if (>= (said) 1) (text 60 145 "standing part" 'centre 'tiny))
(if (>= (said) 2) (text 155 94 "loop" 'centre 'tiny))
(if (>= (said) 3) (text 225 185 "working end" 'centre 'tiny))
```

---

## Words you will use

Every knot in this course uses these words. "Make a bight." "Take the
end over the standing part." "Up through the loop."

Sailors, campers and people who tie parcels all use the same words. So
knot books will make sense to you.

So: you tie with the working end. The standing part stays still. A
bight is a U. A loop crosses itself.

```figure
(still
  (text 160 44 "Knot words" 'centre 'big 'bold)
  (text 40 84 "working end: it moves" 'left 'body)
  (text 40 116 "standing part: stays still" 'left 'body)
  (text 40 148 "bight: a U, no crossing" 'left 'body)
  (text 40 180 "loop: crosses itself" 'left 'body))
```
