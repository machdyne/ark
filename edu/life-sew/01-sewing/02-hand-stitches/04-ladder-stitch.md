# Ladder stitch and slip stitch

```lesson
(objective "Close a gap between two folded edges with a ladder stitch that hides the thread, and know the slip stitch.")
(minutes 25)
(keywords "ladder stitch" "slip stitch")
```

Sometimes a gap must be closed from the outside, and the stitches must
not show: the opening left in a cushion cover to turn it right side
out, or a stuffed toy. The edges of the gap are folded in.

The **ladder stitch** closes such a gap with the thread hidden inside
the folds:

1. Come out through one fold, from inside it.
2. Go straight across the gap, and into the other fold exactly opposite.
3. Slide the needle along inside that fold, about 1/8 inch (3 mm), and
   come out.
4. Go straight across again, and repeat.

Before you pull it tight, the crossings look like the rungs of a ladder.

```figure
(define p '(40 80 40 120 64 120 64 80 88 80 88 120 112 120 112 80 136 80 136 120 160 120 160 80 184 80 184 120))
(define s (slider 'step 1 14 7 "Holes" 1))
(define tight (toggle 'tight "Pulled tight" #f))
(if tight
    (begin
      (sw-cloth 20 40 280 60 'right)
      (sw-cloth 20 100 280 60 'right)
      (line 20 100 300 100 'ink 2.5)
      (sw-tag 300 36 "right side" 'right)
      (sw-tag 160 182 "the folds meet: the thread is inside" 'centre))
    (begin
      (sw-cloth 20 30 280 50 'right)
      (sw-cloth 20 120 280 50 'right)
      (line 20 80 300 80 'ink 2.5)
      (line 20 120 300 120 'ink 2.5)
      (sw-seq p s #f)
      (sw-tag 300 26 "right side" 'right)
      (sw-tag 300 104 "the gap" 'right)
      (sw-tag 300 186 "grey dots: thread inside a fold" 'right)))
(caption (cond (tight "Pulled tight") ((= s 14) "Now pull the thread") ((odd? s) "Next: straight across, into the other fold") (else "Next: along inside the fold, then out")))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hand stitches")
```

```check
(choice
  (ask "After crossing the gap, where does the needle go into the other fold?")
  (right "Exactly opposite where the thread came out")
  (wrong "A little further along, so the stitch slants"
    "A slanted crossing does not vanish when pulled tight: it shows as a little slanted stitch on the outside. Cross straight, like the rungs of a ladder.")
  (wrong "Anywhere, as long as it is in the fold"
    "Where it goes in matters. Only straight crossings disappear when the folds are pulled together.")
  (hint "Think of the rungs of a ladder: which way do they go?"))
```

---

## Pull it tight

After a few crossings, pull the thread gently. The two folds come
together, and the crossings are pulled inside, so the thread no longer
shows. Turn on "Pulled tight" in the figure.

Do not pull so hard that the cloth puckers. When the gap is closed, tie
off and hide the end inside the cushion or toy: push the needle in
beside the knot and out an inch away, then cut the thread.

```check
(choice
  (ask "You pull a ladder stitch tight. Why does the thread disappear?")
  (right "The folds meet, and the crossings are pulled inside them")
  (wrong "The thread is so thin that nobody can see it"
    "You could see the rungs clearly before pulling. They vanish because the folds close over them.")
  (wrong "The thread is the same color as the cloth"
    "A matching thread helps, but the main reason is that the folds come together and hide the crossings.")
  (hint "Where are the rungs once the two folds touch?"))
```

---

## The slip stitch

A **slip stitch** hides the thread in the same way, but joins a fold to
flat cloth: for example, to sew the folded-up bottom edge of a pair of
trousers to the inside of the leg.

1. Slide the needle inside the fold, about 1/4 inch (6 mm).
2. Come out, and catch just 1 or 2 threads of the flat cloth beside it.
3. Go back into the fold, and repeat.

On the outside, only those tiny catches show, as small dots.

Books do not all use the same names: some call the ladder stitch a slip
stitch too.

```check
(choice
  (ask "With a slip stitch, why do you catch only 1 or 2 threads of the flat cloth?")
  (right "So the stitch barely shows on the other side")
  (wrong "So the stitch is stronger"
    "A tiny catch is not stronger. It is small so that almost nothing shows on the outside.")
  (wrong "To save thread"
    "The thread used is about the same. The catches are tiny so that they hardly show.")
  (hint "Where would a big catch show?"))
```

---

## Practice

```check
(choice
  (ask "You have sewn a cushion cover inside out, turned it right side out through a gap, and filled it. How do you close the gap?")
  (right "Ladder stitch between the two folded edges")
  (wrong "Backstitch along the outside"
    "A backstitch on the outside would show as a line of stitches. A ladder stitch between the folds hides the thread.")
  (wrong "Running stitch through one fold only"
    "A stitch in one fold does not join anything. The stitch has to go into both folds in turn.")
  (hint "Which stitch hides the thread inside two folds?"))
```

```check
(choice
  (ask "Which job suits a slip stitch better than a ladder stitch?")
  (right "Sewing a folded edge down to the flat cloth beneath it")
  (wrong "Closing the gap between two folded edges"
    "That is the ladder stitch's job: from fold to fold. A slip stitch joins a fold to flat cloth.")
  (wrong "Joining two raw edges of felt"
    "Two raw edges of felt are joined by wrapping over them, with a whipstitch. A slip stitch needs a fold.")
  (hint "A slip stitch goes from a fold to ... what?"))
```

---

So: a ladder stitch crosses straight from fold to fold and vanishes when
pulled tight; a slip stitch hides the thread between a fold and flat
cloth.

# Lecture

## A gap that must not show

Sometimes a gap must be closed from the outside, and the stitches must
not show.

A cushion cover is sewn inside out, with an opening left in one seam.
You turn it right side out through the opening, and fill it. A stuffed
toy is made the same way.

Now the opening is on the outside, and its edges are folded in. The
ladder stitch closes it, with the thread hidden inside the folds.

```figure
(still
  (text 160 40 "a cushion cover" 'small 'centre)
  (rect 60 50 200 120 'cool) (frame 60 50 200 120 'ink 1.5)
  (rect 130 166 60 8 'paper))
(if (>= (said) 2)
  (begin
    (line 130 160 130 170 'ink 2.5)
    (line 190 160 190 170 'ink 2.5)))
(text 160 200
  (cond ((= (said) 0) "closed from outside, unseen")
        ((= (said) 1) "the opening, for turning")
        (else "its edges are folded in"))
  'small 'centre)
```

---

## Fold to fold

Come out through one fold, from inside it. The knot stays hidden inside
the fold.

Go straight across the gap, and into the other fold, exactly opposite.

Slide the needle along inside that fold, about an eighth of an inch,
and come out.

Then go straight across again, and repeat. The grey dots are thread
inside a fold.

```figure
(define p '(40 80 40 120 64 120 64 80 88 80 88 120 112 120 112 80 136 80 136 120 160 120 160 80 184 80 184 120))
(define n (cond ((= (said) 0) 1) ((= (said) 1) 2) ((= (said) 2) 3)
                (else (+ 1 (modulo (floor (* 1.2 (seconds))) 14)))))
(still
  (sw-cloth 20 36 280 44 'right)
  (sw-cloth 20 120 280 50 'right)
  (line 20 80 300 80 'ink 2.5)
  (line 20 120 300 120 'ink 2.5)
  (text 280 104 "the gap" 'small 'right)
  (text 160 196 "grey dots: inside a fold" 'small 'centre))
(sw-seq p n #f)
```

---

## A ladder

Before you pull it tight, the crossings look like the rungs of a
ladder. That is where the stitch gets its name.

Every rung goes straight across. If a crossing slants, it will not
vanish later: it shows as a little slanted stitch on the outside.

```figure
(define p '(40 80 40 120 64 120 64 80 88 80 88 120 112 120 112 80 136 80 136 120 160 120 160 80 184 80 184 120))
(still
  (sw-cloth 20 36 280 44 'right)
  (sw-cloth 20 120 280 50 'right)
  (line 20 80 300 80 'ink 2.5)
  (line 20 120 300 120 'ink 2.5)
  (sw-seq p 14 #f)
  (text 100 196 "straight: rungs" 'small 'centre))
(if (>= (said) 1)
  (begin
    (sw-top 220 80 250 120)
    (sw-hole 220 80) (sw-hole 250 120)
    (text 230 196 "slanted: shows" 'small 'centre 'bold)))
```

---

## Pull it tight

After a few crossings, pull the thread gently.

The two folds come together, and the rungs are pulled inside them. The
thread no longer shows.

Do not pull so hard that the cloth puckers: just until the folds meet.

```figure
(define t (seconds))
(define g (cond ((= (said) 0) 40)
                ((= (said) 1) (* 40 (- 1 (clamp (/ (modulo t 4) 2) 0 1))))
                (else 0)))
(define h (/ g 2))
(sw-cloth 20 40 280 (- 60 h) 'right)
(sw-cloth 20 (+ 100 h) 280 (- 60 h) 'right)
(line 20 (- 100 h) 300 (- 100 h) 'ink 2.5)
(line 20 (+ 100 h) 300 (+ 100 h) 'ink 2.5)
(if (> g 1)
  (for-range 0 7 (lambda (i)
    (sw-top (+ 40 (* 24 i)) (- 100 h) (+ 40 (* 24 i)) (+ 100 h)))))
(text 160 196
  (cond ((= (said) 0) "pull gently")
        ((= (said) 1) "the folds meet: thread inside")
        (else "until they meet, no more"))
  'small 'centre)
```

---

## Hide the end

When the gap is closed, tie off. Then hide the end of the thread inside
the cushion or toy.

Push the needle in right beside the knot, and bring it out about an inch
away.

Pull the thread a little, and cut it close to the cloth. The end slips
back inside, out of sight.

```figure
(still
  (text 160 40 "the gap, closed" 'small 'centre)
  (sw-cloth 20 50 280 110 'right)
  (line 20 105 300 105 'ink 2)
  (sw-knot 160 105))
(cond ((= (said) 0)
       (sw-top 162 103 176 90)
       (text 160 190 "tie off" 'small 'centre))
      ((= (said) 1)
       (sw-under 164 108 230 140)
       (sw-needle-thread 270 150 -15 230 140)
       (text 160 190 "in by the knot, out 1 in away" 'small 'centre))
      (else
       (sw-under 164 108 220 135)
       (text 160 190 "cut: the end is inside" 'small 'centre 'bold)))
```

---

## The slip stitch

A slip stitch hides the thread in the same way, but it joins a fold to
flat cloth.

For example, the folded-up bottom edge of a pair of trousers can be
sewn to the inside of the leg this way.

```figure
(still
  (text 160 60 "cut through" 'small 'centre)
  (sw-layer 20 150 270 'wrong)
  (sw-layer 140 130 150 'right)
  (path '(290 130 300 144 290 158) 'ink 1.5)
  (text 24 182 "flat cloth" 'small 'left)
  (text 214 120 "the fold" 'small 'centre)
  (sw-thread '(156 134 142 134 136 148)))
(if (>= (said) 1) (text 160 84 "a trouser hem, inside the leg" 'small 'centre))
(text 90 110 "slip stitch" 'small 'centre 'bold)
(line 110 114 136 140 'ink 1)
```

---

## Slide, catch, slide

Slide the needle inside the fold, about a quarter of an inch, or 6
millimeters.

Come out, and catch just one or two threads of the flat cloth beside
it.

Go back into the fold, and repeat.

```figure
(still
  (sw-cloth 20 40 280 80 'wrong)
  (sw-cloth 20 120 280 50 'right)
  (line 20 120 300 120 'ink 2.5)
  (text 160 190 "grey: inside the fold" 'small 'centre))
(cond ((= (said) 0)
       (sw-under 40 128 70 128)
       (sw-needle 92 128 0)
       (text 160 210 "slide inside the fold: 1/4 in" 'small 'centre))
      ((= (said) 1)
       (sw-under 40 128 70 128)
       (sw-top 70 120 74 112)
       (sw-hole 74 112)
       (text 160 210 "catch 1 or 2 threads" 'small 'centre 'bold))
      (else
       (for-range 0 6 (lambda (k)
         (let ((x (+ 40 (* 40 k))))
           (sw-under x 128 (+ x 30) 128)
           (sw-under (+ x 34) 120 (+ x 40) 128)
           (sw-top (+ x 30) 120 (+ x 34) 112))))
       (text 160 210 "back into the fold; repeat" 'small 'centre)))
```

---

## Only tiny dots

From the outside, only those tiny catches show, as a row of small dots.

One more thing: books do not all use the same names. Some call the
ladder stitch a slip stitch too.

```figure
(still
  (text 160 40 "the outside of the leg" 'small 'centre)
  (sw-cloth 20 50 280 110 'right)
  (line 20 160 300 160 'ink 3)
  (for-range 0 6 (lambda (k)
    (circle (+ 72 (* 40 k)) 130 3.5 'paper)
    (circle (+ 72 (* 40 k)) 130 1.8 'ink)))
  (text 160 186 "only tiny dots show" 'small 'centre))
(if (>= (said) 1) (text 160 210 "names vary from book to book" 'small 'centre 'bold))
```

---

## In short

A ladder stitch goes fold to fold, and vanishes when pulled tight.

A slip stitch hides the thread between a fold and flat cloth.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 100 "ladder: fold to fold, then tight" 'small 'centre)
(if (>= (said) 1) (text 160 140 "slip: a fold to flat cloth" 'small 'centre 'bold))
```
