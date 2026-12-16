# The clove hitch

```lesson
(objective "Tie a clove hitch round a post and say when it slips.")
(minutes 20)
(keywords "clove hitch")
```

The **clove hitch** ties a rope to a post or a rail quickly, and it is
quick to untie. Here it is tied round a rail, seen from the front.

1. Take the end up **in front of** the rail, over the top and down
   behind it.
2. Bring it out under the rail, then up **across the front**, over the
   standing part, and over the top again.
3. Bring it out under the rail again and tuck it up **under the
   crossing** you just made.

Move the slider to tie it.

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(if (>= s 2) (kn-rope r2 4))
(if (>= s 3) (kn-rope r3 5))
(rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
(kn-rope '(150 226 150 104) 2)
(if (>= s 3) (begin (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)))
(if (>= s 2) (begin (kn-over r2 2) (kn-over r2 3)))
(if (= s 1) (begin (arrow 156 92 196 150 'ink 1) (arrow 196 150 176 146 'ink 1.2)))
(if (= s 2) (begin (arrow 108 92 116 150 'ink 1) (arrow 116 150 126 128 'ink 1.2)))
(text 300 92 "rail" 'right 'tiny)
(text 160 200 "standing part" 'left 'tiny)
(caption (list-ref '("1: up in front, over the top, round behind" "2: out under, across the front, over the top" "3: out under again, tucked under the crossing") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the clove hitch")
```

```check
(choice
  (ask "In step 2, the end goes across the front of the rail. Does it go over the standing part or under it?")
  (right "Over it")
  (wrong "Under it"
    "Look at step 2: the crossing piece is drawn unbroken, on top. It goes over the standing part. Only the last tuck goes under.")
  (hint "At a crossing, the rope drawn unbroken is on top."))
```

---

## The finished hitch

Look at step 3. The two ends come out from **under the same crossing**,
and they point in opposite directions: one up, one down.

That is how you check a clove hitch. If an end comes out on top of the
crossing, the hitch is tied wrong.

```check
(choice
  (ask "You check a clove hitch. Where should the end come out?")
  (right "From under the crossing, pointing the other way from the standing part")
  (wrong "From on top of the crossing"
    "An end lying on top of the crossing is not held by anything. In a clove hitch both ends come out from under it.")
  (wrong "Beside the standing part, pointing the same way"
    "In a clove hitch the two ends point in opposite directions. Look at step 3: one goes up, one goes down.")
  (hint "Look at step 3 of the figure."))
```

---

## When it slips

A clove hitch is quick, but it is not very secure.

- It can **slip** along the post when the pull comes from the side.
- If the post can turn, the turning can **work it loose**.
- If the pull keeps coming and going, it can loosen bit by bit.

So use it where it is easy to watch, or choose a more secure hitch,
like the ones in the next 2 lessons.

```check
(choice
  (ask "You tie a boat to a post that can turn, with a clove hitch. What could go wrong?")
  (right "The post turns and the hitch works loose")
  (wrong "The hitch jams and cannot be untied"
    "A clove hitch is easy to untie. Its trouble is the other way: it can work loose.")
  (wrong "Nothing: a clove hitch never slips"
    "A clove hitch can slip, above all when the post turns or the pull keeps changing.")
  (hint "Is a clove hitch known for being secure, or for being quick?"))
```

---

## Practice

```check
(choice
  (ask "What kind of knot is a clove hitch?")
  (right "A hitch: it ties a rope to a post or a rail")
  (wrong "A bend: it joins two ropes"
    "A clove hitch has only one rope in it, tied round a post. A knot that joins two ropes is a bend.")
  (wrong "A stopper: it makes a lump in the end"
    "A clove hitch holds on to a post or a rail. A stopper holds nothing.")
  (hint "Its name has the answer in it."))
```

```check
(choice
  (ask "After going round the rail the second time, where does the end go?")
  (right "Up under the crossing")
  (wrong "Over the crossing"
    "Over the crossing, nothing holds the end. It must be tucked under it.")
  (wrong "Round the rail a third time"
    "Two times round is enough. Then the end is tucked under the crossing.")
  (hint "Look at step 3."))
```

---

So: a clove hitch is two turns round a post with the end tucked under
the crossing; it is quick, but it can slip.

# Lecture

## A quick hitch

A hitch ties a rope to a thing. The clove hitch ties a rope to a post or
a rail, and it is quick.

It is quick to untie, too. That makes it handy for short jobs.

Here the rail is seen from the front. The standing part hangs down. The
end will go round the rail two times.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(define (hitch s)
  (if (>= s 2) (kn-rope r2 4))
  (if (>= s 3) (kn-rope r3 5))
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 226 150 104) 2)
  (if (>= s 3) (begin (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)))
  (if (>= s 2) (begin (kn-over r2 2) (kn-over r2 3))))
(still
  (hitch 1)
  (text 296 92 "rail" 'right 'small)
  (text 158 185 "standing part" 'left 'small))
(if (>= (said) 1) (text 160 50 "quick to tie, quick to untie" 'centre 'small))
(if (>= (said) 2) (text 160 72 "seen from the front" 'centre 'tiny))
```

---

## Tie it

First, take the end up in front of the rail, over the top, and down
behind it.

Bring it out under the rail. Then take it up across the front, over the
standing part, and over the top again.

Bring it out under the rail once more. Now tuck it up under the
crossing you just made.

Pull the end and the standing part, and the turns hug the rail. That is
a clove hitch.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(define (hitch s)
  (if (>= s 2) (kn-rope r2 4))
  (if (>= s 3) (kn-rope r3 5))
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 226 150 104) 2)
  (if (>= s 3) (begin (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)))
  (if (>= s 2) (begin (kn-over r2 2) (kn-over r2 3))))
(define s (cond ((< (said) 1) 1) ((< (said) 2) 2) (else 3)))
(still
  (text 296 92 "rail" 'right 'small)
  (text 158 185 "standing part" 'left 'small))
(hitch s)
(if (= s 1) (begin (arrow 156 92 196 150 'ink 1) (arrow 196 150 176 146 'ink 1.2)))
(if (= s 2) (begin (arrow 108 92 116 150 'ink 1) (arrow 116 150 126 128 'ink 1.2)))
(text 22 215 (list-ref '("Step 1: over, behind" "Step 2: across, over" "Step 3: tuck under") (- s 1)) 'left 'tiny)
```

---

## Check the ends

Now look at the finished hitch. Find the crossing on the front of the
rail.

Both ends come out from under that same crossing. And they point
opposite ways: one goes up, and one goes down.

That is how you check a clove hitch. If an end comes out on top of the
crossing, the hitch is tied wrong. Untie it and try again.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(still
  (kn-rope r2 4) (kn-rope r3 5)
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 226 150 104) 2)
  (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)
  (kn-over r2 2) (kn-over r2 3)
  (text 296 92 "rail" 'right 'small))
(ring 145 122 26 'warm 2)
(if (>= (said) 1)
  (begin
    (text 140 50 "end: up" 'left 'small)
    (text 158 185 "standing part: down" 'left 'tiny)))
(if (>= (said) 2) (text 230 215 "end on top? tied wrong" 'centre 'tiny 'bold))
```

---

## Over, then under

Here is where people slip up. In step two, the end goes across the
front of the rail. Does it go over the standing part, or under it?

Over. The crossing piece lies on top, drawn unbroken.

Only the last tuck goes under. Over first, then under. If you mix them
up, the end is not held.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(define (hitch s)
  (if (>= s 2) (kn-rope r2 4))
  (if (>= s 3) (kn-rope r3 5))
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 226 150 104) 2)
  (if (>= s 3) (begin (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)))
  (if (>= s 2) (begin (kn-over r2 2) (kn-over r2 3))))
(hitch (if (>= (said) 2) 3 2))
(if (>= (said) 1)
  (begin
    (ring 150 127 14 'warm 2)
    (text 220 60 "1: over the standing part" 'centre 'tiny 'bold)))
(if (>= (said) 2)
  (begin
    (ring 128 112 12 'warm 2)
    (text 220 76 "2: then under the crossing" 'centre 'tiny 'bold)))
```

---

## Why it holds

Why does it hold at all? The standing part pulls down on the turns.
They squeeze tight round the rail.

The crossing lies on top of the end and presses it against the rail.
So the end is pinched, and cannot slide out.

The steadier the pull, the better it grips. That is also a clue to its
weakness.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(still
  (kn-rope r2 4) (kn-rope r3 5)
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 226 150 104) 2)
  (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)
  (kn-over r2 2) (kn-over r2 3))
(arrow 172 170 172 215 'ink 1.2)
(text 182 200 "pull" 'left 'small)
(if (>= (said) 1)
  (begin
    (ring 145 122 26 'warm 2)
    (text 230 60 "the crossing presses" 'centre 'tiny)
    (text 230 72 "the end on the rail" 'centre 'tiny)))
(if (>= (said) 2) (text 230 84 "a steady pull grips best" 'centre 'tiny 'bold))
```

---

## When it slips

A clove hitch is quick, but it is not very secure. It can slip along
the post when the pull comes from the side.

If the post or rail can turn, the turning can work it loose.

And if the pull keeps coming and going, it can loosen, bit by bit.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(still
  (kn-rope r2 4) (kn-rope r3 5)
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 226 150 104) 2)
  (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)
  (kn-over r2 2) (kn-over r2 3))
(text 235 175 "side pull: it slips" 'centre 'tiny)
(if (>= (said) 1) (text 235 60 "rail turns: works loose" 'centre 'tiny))
(if (>= (said) 2) (text 235 205 "on, off, on: it loosens" 'centre 'tiny))
```

---

## Where to use it

So use a clove hitch for quick jobs, where you can watch it. Tie a rope
to a rail while you work, then untie it in a moment.

Many lashings start with a clove hitch. A lashing ties two poles
together with rope.

When a hitch must hold for a long time, choose a more secure one. You
meet two in the next lessons.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(if (< (said) 1)
  (begin
    (kn-rope r2 4) (kn-rope r3 5)
    (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
    (kn-rope '(150 226 150 104) 2)
    (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)
    (kn-over r2 2) (kn-over r2 3)
    (text 225 60 "quick jobs," 'centre 'tiny)
    (text 225 74 "where you can watch it" 'centre 'tiny))
  (begin
    (rect 150 30 22 165 'earth) (frame 150 30 22 165 'ink 1.5)
    (rect 40 110 240 22 'earth) (frame 40 110 240 22 'ink 1.5)
    (line 136 98 186 144 'ink 4)
    (line 136 144 186 98 'ink 4)
    (text 235 60 "two poles, lashed" 'centre 'tiny)
    (text 182 166 "it starts with" 'left 'tiny)
    (text 182 178 "a clove hitch" 'left 'tiny)))
(if (>= (said) 2) (text 160 216 "for a long hold: the next lessons" 'centre 'tiny 'bold))
```

---

## The clove hitch

So: the clove hitch is two turns round a post or rail. The end goes
across the front, over the standing part, then tucks under the
crossing.

Both ends come out from under the same crossing, pointing opposite
ways.

It is quick to tie and quick to untie. But it can slip, so keep an eye
on it.

```figure
(define r2 '(198 118 198 152 176 148 112 100))
(define r3 '(116 118 114 152 126 148 128 100 128 20))
(still
  (kn-rope r2 4) (kn-rope r3 5)
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 226 150 104) 2)
  (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)
  (kn-over r2 2) (kn-over r2 3)
  (text 230 60 "clove hitch" 'centre 'body 'bold))
(if (>= (said) 1) (ring 145 122 26 'warm 2))
(if (>= (said) 2) (text 235 205 "quick, but it can slip" 'centre 'tiny))
```

```sources
(source "Scouts BSA Handbook, Boy Scouts of America: lashings, begun with a clove hitch")
```
