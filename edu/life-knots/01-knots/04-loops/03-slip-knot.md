# The slip knot

```lesson
(objective "Tie a slip knot and finish a tied parcel with half hitches.")
(minutes 20)
(keywords "slip knot")
```

A **slip knot** makes a loop that gets **smaller** when you pull the
standing part. A loop knot's loop stays the same size; a slip knot's
loop slides.

1. Make a loop near the end: the standing part side crosses **over**
   the end side.
2. Push a **bight** of the standing part **up through the loop** from
   behind.
3. Hold the bight and pull the end to firm the knot.

```figure
(define s (slider 'step 1 2 1 "Step" 1))
(define r '(20 160 120 160 185 160 232 148 232 78 178 40 118 78 118 195 170 208 172 100 176 12 198 12 198 100 200 205 300 215))
(if (= s 1)
    (begin
      (kn-rope '(20 160 120 160 185 160 232 148 232 78 178 40 118 78 118 195 170 208 300 215) 10)
      (arrow 200 222 186 30 'ink 1.2))
    (begin (kn-rope r 15) (kn-over r 2) (text 210 24 "loop" 'left 'tiny)))
(text 12 150 "end" 'left 'tiny)
(text 300 200 "standing part" 'right 'tiny)
(caption (list-ref '("1: a loop; a bight of the standing part goes up through it" "2: the slip knot: pull the standing part to close the loop") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the slip knot and the noose")
```

```check
(choice
  (ask "You pull the standing part of a slip knot. What happens to its loop?")
  (right "It gets smaller")
  (wrong "It stays the same size"
    "A loop that stays the same size is what a loop knot gives. A slip knot's loop slides, so it closes up.")
  (wrong "It gets bigger"
    "Pulling the standing part pulls rope out of the loop, through the knot. So the loop closes up.")
  (hint "Follow the standing part in step 2 into the loop."))
```

---

```warn
(warn "Never round a neck"
  "A slip knot pulls tight and does not let go by itself. Never put one round a person's or an animal's neck or body, not even in a game.")
```

## Tying a parcel

A slip knot is handy for tying round a parcel or a bundle:

1. Tie a slip knot and put its loop round the parcel.
2. Pull the standing part: the loop closes tight round the parcel.
3. Lock it with **two half hitches** round the standing part, so it
   cannot slide back.

```check
(choice
  (ask "You have pulled the cord tight round a parcel with a slip knot. Why add two half hitches?")
  (right "To stop the slip knot sliding back and the cord going loose")
  (wrong "To make the loop slide more easily"
    "The loop slides easily already. The half hitches are there to stop it sliding.")
  (wrong "To join a second cord"
    "Joining cords is the job of a bend. The half hitches here only lock the slip knot.")
  (hint "What can a slip knot do that you do not want once the cord is tight?"))
```

---

## Practice

```check
(choice
  (ask "Which of these is a slip knot good for?")
  (right "Pulling a cord tight round a bundle of sticks")
  (wrong "A loop that must not change size, to hang a bag on"
    "A slip knot's loop closes when the rope is pulled. For a loop that keeps its size, use a loop knot.")
  (wrong "Joining two ropes"
    "A slip knot is tied in one rope. Joining two ropes takes a bend.")
  (hint "What does a slip knot's loop do when you pull?"))
```

```check
(choice
  (ask "In step 2, the bight goes up through the loop. Does it pass under the loop's lower edge or over it?")
  (right "Under it")
  (wrong "Over it"
    "Look at the lower edge of the loop in step 2. It is drawn unbroken where the bight crosses it, so the bight is under it.")
  (hint "At a crossing, the rope drawn unbroken is on top."))
```

---

So: a slip knot's loop closes when you pull the standing part; lock it
with two half hitches when the cord is tight.

# Lecture

## A loop that slides

Most loops in this course keep their size. The slip knot is different.
Its loop slides.

Pull the standing part, and the loop gets smaller and smaller.

That makes it handy for pulling a cord tight round something, like a
parcel or a bundle of sticks.

```figure
(define tm (modulo (seconds) 4))
(define g (if (< tm 3) (/ tm 3) 1))
(define rr (cond ((>= (said) 2) (- 50 (* 18 g))) ((>= (said) 1) (- 50 (* 30 g))) (else 50)))
(if (>= (said) 2)
  (for-each (lambda (p) (circle (car p) (cadr p) 9 'grey) (ring (car p) (cadr p) 9 'ink 1))
    '((106 110) (126 106) (134 124) (114 132))))
(ring 120 120 rr 'ink 5)
(kn-rope (list (+ 120 rr) 120 290 120) 2)
(circle (+ 120 rr) 120 11 'ink) (circle (+ 120 rr) 120 7 'grey)
(if (>= (said) 1)
  (begin (arrow 250 100 290 100 'ink 1.2) (text 250 90 "pull" 'centre 'tiny)))
(text 160 210 (if (< (said) 1) "a slip knot's loop slides" "pull: the loop gets smaller") 'centre 'small)
(if (>= (said) 2) (text 120 45 "a bundle of sticks" 'centre 'tiny))
```

---

## Make a loop

Let us tie one. Make a loop near the end of the rope.

Check the crossing. The standing part side crosses over the end side.

Now look at the arrow. A bight of the standing part will go up through
the loop, from behind.

```figure
(still
  (kn-rope '(20 160 120 160 185 160 232 148 232 78 178 40 118 78 118 195 170 208 300 215) 10)
  (text 22 148 "end" 'left 'tiny)
  (text 296 196 "standing part" 'right 'tiny))
(if (>= (said) 1)
  (begin
    (ring 118 160 14 'warm 2)
    (text 230 30 "standing part side on top" 'centre 'tiny 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 200 222 188 56 'ink 1.2)
    (text 100 40 "a bight goes up" 'centre 'tiny)))
```

---

## Push a bight through

Take a bight of the standing part. Push it up through the loop, from
behind.

Hold the bight in one hand. Pull the end with the other, to firm up the
knot.

The bight you pushed through is the new loop. That is a slip knot.

```figure
(define r '(20 160 120 160 185 160 232 148 232 78 178 40 118 78 118 195 170 208 172 100 176 12 198 12 198 100 200 205 300 215))
(still
  (kn-rope r 15) (kn-over r 2)
  (text 22 148 "end" 'left 'tiny)
  (text 296 196 "standing part" 'right 'tiny))
(if (= (said) 1)
  (begin
    (text 250 40 "hold the bight" 'centre 'tiny)
    (arrow 50 178 22 178 'ink 1.2)
    (text 70 194 "pull the end" 'centre 'tiny)))
(if (>= (said) 2) (text 215 45 "the loop" 'left 'tiny 'bold))
```

---

## Why the loop closes

Follow the standing part with your finger, from the right. It runs into
the knot, and on up round the loop.

So when you pull the standing part, you pull rope out of the loop,
through the knot. The loop closes up.

A loop knot, like the bowline, is built so that its loop cannot slide.
A slip knot is built so that it can.

```figure
(define r '(20 160 120 160 185 160 232 148 232 78 178 40 118 78 118 195 170 208 172 100 176 12 198 12 198 100 200 205 300 215))
(define u0 (/ (modulo (seconds) 3) 3))
(define u (if (>= (said) 1) (- 1 u0) u0))
(define (mark x0 y0 x1 y1 v)
  (circle (+ x0 (* v (- x1 x0))) (+ y0 (* v (- y1 y0))) 5 'warm))
(still
  (kn-rope r 15) (kn-over r 2)
  (text 296 196 "standing part" 'right 'tiny))
(cond ((< u 0.333) (mark 300 215 200 205 (* 3 u)))
      ((< u 0.667) (mark 200 205 198 100 (- (* 3 u) 1)))
      (else (mark 198 100 198 20 (- (* 3 u) 2))))
(if (>= (said) 1) (text 95 40 "rope comes out of the loop" 'centre 'tiny 'bold))
(if (>= (said) 2) (text 22 214 "slip knot: slides" 'left 'tiny))
```

---

## Under, not over

Here is the mistake people make. Look at where the bight goes up
through the loop. It crosses the lower edge of the loop.

The bight goes under that edge. In the picture, the edge is drawn
unbroken there, on top.

If the bight goes over the edge instead, there is no knot. Pull, and
the rope comes straight.

```figure
(define r '(20 160 120 160 185 160 232 148 232 78 178 40 118 78 118 195 170 208 172 100 176 12 198 12 198 100 200 205 300 215))
(still (text 22 148 "end" 'left 'tiny))
(kn-rope r 15)
(if (< (said) 2) (kn-over r 2))
(ring 171 160 14 'warm 2)
(if (= (said) 1) (text 22 60 "right: under" 'left 'tiny 'bold))
(if (>= (said) 2) (text 22 60 "wrong: no knot" 'left 'tiny 'bold))
```

---

## Never round a neck

Now an important safety rule. A slip knot pulls tight, and it does not
let go by itself.

Never put one round a person's or an animal's neck or body. Not even in
a game.

Use slip knots on things: parcels, bundles, sticks and bags.

```figure
(still
  (frame 30 30 260 180 'ink 1.5)
  (text 160 70 "A slip knot pulls tight." 'centre 'small)
  (text 160 88 "It does not let go by itself." 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 128 "Never round a neck or body:" 'centre 'small 'bold)
    (text 160 146 "a person's or an animal's," 'centre 'small 'bold)
    (text 160 164 "not even in a game" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 196 "for things: parcels, bundles" 'centre 'small))
```

---

## Tying a parcel

Here is a job a slip knot is good at: tying up a parcel. Tie a slip
knot, and put its loop round the parcel.

Pull the standing part. The loop closes tight round the parcel.

Now lock it, so it cannot slide back. Tie two half hitches round the
standing part, the same way, and push them snug.

Without the half hitches, the slip knot can slide back, and the cord
goes loose.

```figure
(define tm (modulo (seconds) 4))
(define m (cond ((>= (said) 2) 2)
                ((>= (said) 1) (- 14 (* 12 (if (< tm 2) (/ tm 2) 1))))
                (else 14)))
(still
  (rect 70 100 140 80 'grey) (frame 70 100 140 80 'ink 1.5)
  (text 125 66 "slip knot" 'right 'tiny))
(frame (- 70 m) (- 100 m) (+ 140 (* 2 m)) (+ 80 (* 2 m)) 'ink 3)
(line 140 (- 100 m) 290 50 'ink 3)
(circle 140 (- 100 m) 8 'ink) (circle 140 (- 100 m) 5 'grey)
(if (>= (said) 1) (text 258 150 "pull: tight" 'centre 'tiny))
(if (>= (said) 2)
  (begin
    (circle 170 88 7 'ink) (circle 170 88 4 'grey)
    (circle 188 83 7 'ink) (circle 188 83 4 'grey)
    (text 258 125 "two half hitches" 'centre 'tiny 'bold)))
(if (>= (said) 3) (text 160 214 "no half hitches: it slides back" 'centre 'tiny))
```

---

## The end of the course

So: a slip knot's loop closes when you pull the standing part. A loop
knot's loop stays the same size.

Tie it with a bight pushed up through a loop, from behind. Lock it with
two half hitches when the cord is tight.

That is the last knot in this course. You know stoppers, bends, hitches
and loop knots now. Keep a rope nearby, and practise them until your
hands know them.

```figure
(define (lump x y) (circle x y 10 'ink) (circle x y 6 'grey))
(define (cell k x y)
  (cond
    ((= k 0)
     (rect (+ x 60) (+ y 22) 10 44 'earth) (frame (+ x 60) (+ y 22) 10 44 'ink 1.5)
     (kn-rope (list (+ x 8) (+ y 44) (+ x 122) (+ y 44)) 2)
     (lump (+ x 84) (+ y 44))
     (text (+ x 65) (+ y 92) "stoppers" 'centre 'small 'bold))
    ((= k 1)
     (kn-rope (list (+ x 8) (+ y 40) (+ x 62) (+ y 44)) 2)
     (kn-rope (list (+ x 122) (+ y 48) (+ x 68) (+ y 44)) 2)
     (lump (+ x 65) (+ y 44))
     (text (+ x 65) (+ y 92) "bends" 'centre 'small 'bold))
    ((= k 2)
     (rect (+ x 92) (+ y 14) 18 60 'earth) (frame (+ x 92) (+ y 14) 18 60 'ink 1.5)
     (kn-rope (list (+ x 8) (+ y 44) (+ x 88) (+ y 44)) 2)
     (lump (+ x 93) (+ y 44))
     (text (+ x 65) (+ y 92) "hitches" 'centre 'small 'bold))
    (else
     (kn-rope (list (+ x 8) (+ y 44) (+ x 48) (+ y 44)) 2)
     (kn-rope (list (+ x 56) (+ y 40) (+ x 80) (+ y 20) (+ x 112) (+ y 26) (+ x 120) (+ y 44)
                    (+ x 112) (+ y 62) (+ x 80) (+ y 68) (+ x 56) (+ y 48)) 7)
     (lump (+ x 54) (+ y 44))
     (text (+ x 65) (+ y 92) "loop knots" 'centre 'small 'bold))))
(still (cell 0 25 28) (cell 1 165 28) (cell 2 25 118) (cell 3 165 118))
```
