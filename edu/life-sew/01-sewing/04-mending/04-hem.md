# A hem

```lesson
(objective "Turn up and sew a hem by hand so the stitches barely show on the right side.")
(minutes 25)
(keywords "hem" "double-fold hem")
```

A **hem** is an edge of cloth folded over and sewn down: the bottom of
trousers, a skirt or a sleeve, or the edge of a curtain. The fold hides
the raw edge, so it cannot fray, and sets the length.

Hems come down when their stitches break, or need moving when clothes
are too long. Both are mended the same way.

```check
(choice
  (ask "Why is the bottom edge of trousers folded up and sewn, not just cut?")
  (right "A cut edge would fray; the fold hides it and keeps it neat")
  (wrong "To make the trousers heavier at the bottom"
    "A little weight helps them hang, but the main reason is the raw edge: folded in, it cannot fray.")
  (wrong "Cloth cannot be cut straight"
    "Cloth can be cut straight. A straight raw edge still frays, so it is folded in.")
  (hint "What happens to a raw edge?"))
```

---

## The double-fold hem

In a **double-fold hem** the edge is folded up twice: first a small fold,
about 1/4 inch (6 mm), then again by the depth of the hem. The raw edge
ends up inside the second fold, out of sight.

The figure shows a double-fold hem cut through, with its layers drawn a
little apart.

```figure
(define (ply x y w up)
  (rect x y w 6 (sw-fill up))
  (rect x (+ y 6) w 6 (sw-fill (if (eq? up 'wrong) 'right 'wrong)))
  (frame x y w 12 'ink 1))
(ply 20 150 240 'wrong)
(ply 140 120 120 'right)
(ply 140 135 30 'wrong)
(path '(260 120 271 125 276 141 271 157 260 162) 'ink 1.5)
(path '(260 132 266 141 260 150) 'ink 1)
(path '(140 120 132 133 140 147) 'ink 1.5)
(line 132 84 132 114 'ink 1) (line 276 84 276 114 'ink 1)
(arrow 204 96 132 96 'ink 1) (arrow 204 96 276 96 'ink 1)
(sw-tag 204 86 "hem depth" 'centre)
(sw-tag 110 112 "raw edge, folded in" 'right)
(line 112 112 166 140 'ink 1)
(sw-tag 24 144 "wrong side up" 'left)
(sw-tag 24 180 "right side faces down" 'left)
(sw-tag 300 200 "the new edge: a fold" 'right)
(line 276 190 276 166 'ink 1)
(sw-thread '(152 141 138 141 134 151 142 153 148 150))
(sw-tag 150 210 "slip stitch here" 'centre)
(line 150 200 140 156 'ink 1)
(caption "A double-fold hem, cut through")
```

```check
(choice
  (ask "In a double-fold hem, where does the raw edge end up?")
  (right "Inside the second fold, hidden")
  (wrong "At the very bottom of the garment"
    "The bottom of the garment is a fold, not an edge. The raw edge is turned under inside the hem.")
  (wrong "On the right side, where you can trim it"
    "A raw edge on the right side would show and fray. Folding twice puts it inside.")
  (hint "Find the raw edge in the figure."))
```

---

## Measuring

Mark the new length all round with pins. It is easiest with a helper
while you wear the garment, or by matching another one that fits. Fold
the hem up along the pins, press the fold with an iron, fold the raw
edge under, and pin.

```example
(example
  (problem "New trousers have not been hemmed. You want a hem 1 1/2 inches deep, with 1/4 inch turned under. How much cloth must you leave below the new bottom line?")
  (step "The hem depth folds up: 1 1/2 inches.")
  (step "The small fold needs 1/4 inch more.")
  (step (number (ask "How many inches below the line?") (answer 1.75) (within 0.01) (unit "in") (from "1.5+0.25")
    (wrong-if 1.5 "That leaves nothing for the small fold that hides the raw edge. Add 1/4 inch.")
    (wrong-if 1.25 "That takes the 1/4 inch away. The small fold needs extra cloth, so add it.")))
  (answer "1 3/4 inches; cut off the rest"))
```

```check
(number
  (ask "A skirt gets a double-fold hem 1 inch deep, with 1/4 inch turned under. How many inches of cloth do you leave below the new bottom line?")
  (answer 1.25) (within 0.01) (unit "in")
  (from "1+1/4")
  (wrong-if 1 "That is only the hem depth. The small fold that hides the raw edge needs 1/4 inch more.")
  (wrong-if 0.75 "The 1/4 inch is added, not taken away: the fold needs extra cloth.")
  (hint "Hem depth plus the small fold.")
  (hint "1 + 1/4 = ?"))
```

---

## Sewing it

Sew the hem with a slip stitch: slide the needle inside the top fold
about 1/4 inch, come out, and catch just 1 or 2 threads of the garment
beside it. Go back into the fold, and repeat all round.

On the right side, each catch shows only as a tiny dot. Do not pull the
thread tight, or the right side will pucker along the hem.

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hems")
```

```check
(choice
  (ask "After hemming, you see a line of small dimples along the right side of the trousers. What is the likely cause?")
  (right "The stitches were pulled too tight")
  (wrong "The hem is too deep"
    "Depth does not dimple the cloth. Pulling the thread tight draws each tiny catch in and makes a dimple.")
  (wrong "The slip stitch was the wrong stitch to use"
    "A slip stitch is the usual hand stitch for a hem. Keep the thread a little loose so it does not dimple.")
  (hint "What does a tight thread do to cloth?"))
```

---

## Practice

```check
(choice
  (ask "How many threads of the garment does each slip stitch catch?")
  (right "Just 1 or 2")
  (wrong "As many as you can, for strength"
    "A big catch shows as a stitch on the right side. Just 1 or 2 threads is enough, and almost invisible.")
  (wrong "None: it goes through the hem only"
    "Then the hem would not be held to the garment. It catches 1 or 2 threads.")
  (hint "The stitches should barely show on the right side."))
```

```check
(choice
  (ask "Which stitch would show as a line on the right side, so it is not used for an invisible hem?")
  (right "Backstitch through all the layers")
  (wrong "Slip stitch"
    "The slip stitch hides in the fold and catches only 1 or 2 threads, so it barely shows. A backstitch through all layers shows as a line.")
  (hint "Which stitch makes an unbroken line on top?"))
```

---

So: a double-fold hem folds the raw edge inside, and a loose slip stitch
holds it with stitches that barely show.
