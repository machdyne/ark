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
